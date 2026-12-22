#!/usr/bin/env bash
# rom_netlist_check.sh K ARRAY [MLIR] -- is the ROM yosys BUILT the array the C declares?  (CLAUDE.md: iverilog cannot see
# yosys memory inference; a constant array is exactly what yosys likes to turn into a memory.)
#  1. bdc emits K as the bench builds it (flow v30's BDC_* knobs, BDC_AUTO=1: auto.py, then emit.py --no-top --host-mem).
#  2. yosys synthesises the kernel module exactly as cells/flow.sh does (synth_xilinx -flatten -nosrl -nolutram -nobram
#     -noclkbuf; cells/rtl + optin), and writes the netlist.  Every bdc_rom_* module survives as its own module
#     (keep_hierarchy); the netlist must hold no memory cell ($mem*, RAM*/ROM* primitives) inside one.
#  3. The expected words come from the C, not from the MLIR or a run: K.c compiled with a driver that prints ARRAY's
#     elements flattened (row-major), main renamed as oracle_mem.sh does.
#  4. Each SYNTHESISED ROM module is simulated over every address with yosys's own xilinx cells_sim.v and compared word
#     by word.  Prints "ROMNET K <module> words=N bad=B" per ROM and "ROMNET K PASS|FAIL".
set -euo pipefail
K=$1; ARR=$2; R=$(cd "$(dirname "$0")/../../.." && pwd)
MLIR=${3:-$R/build/frontend/$K/comp/handshake_transformed.mlir}
TC=${TC:-$SHARED/research_tc/npnr_a18}; Y=$TC/openxc7/bin/yosys; CS=$TC/openxc7/share/yosys/xilinx/cells_sim.v
W=$(mktemp -d "${TMPDIR:-/tmp}/romnet.XXXXXX"); trap 'rm -rf "$W"' EXIT
export BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1 BDC_AUTO=1
python3 "$R/bdc/auto.py" "$MLIR" "$W/a.mlir" > "$W/emit.log" 2>&1 || { echo "ROMNET $K FAIL (auto.py: $(tail -1 "$W/emit.log"))"; exit 1; }
python3 "$R/bdc/emit.py" "$W/a.mlir" --no-top --host-mem -o "$W/k.v" >> "$W/emit.log" 2>&1 || { echo "ROMNET $K FAIL (bdc: $(tail -1 "$W/emit.log"))"; exit 1; }
grep -q "^module bdc_rom_" "$W/k.v" || { echo "ROMNET $K FAIL (no bdc_rom_ module emitted)"; exit 1; }
"$Y" -q -p "read_verilog -lib -specify $CS; read_verilog $R/cells/rtl/*.v $R/cells/rtl/optin/*.v $W/k.v;
synth_xilinx -family xc7 -flatten -nosrl -nolutram -nobram -noclkbuf -top bdc_$K; write_verilog -noattr $W/syn.v; stat" > "$W/syn.log" 2>&1
# the C's array, flattened
SRC=$R/kernels/$K; [ -d "$SRC" ] || SRC=$R/research/data/suite/dynsrc/$K
mkdir -p "$W/dynamatic"; echo '#define CALL_KERNEL(f, ...) f(__VA_ARGS__)' > "$W/dynamatic/Integration.h"
sed -E 's/^int main[[:space:]]*\([[:space:]]*(void)?[[:space:]]*\)/int main_unused(void)/' "$SRC/$K.c" > "$W/k.c"
cat > "$W/d.c" <<C
#include <stdio.h>
#include "k.c"
int main(void) { const int *p = (const int *)&$ARR; unsigned n = sizeof($ARR) / sizeof(int);
  for (unsigned i = 0; i < n; i++) printf("%08x\n", (unsigned)p[i]); return 0; }
C
gcc -I"$W" -I"$SRC" -o "$W/d" "$W/d.c" 2> "$W/cc.log" || { echo "ROMNET $K FAIL (the driver for array $ARR did not compile: $(grep -m1 error "$W/cc.log"))"; exit 1; }
"$W/d" > "$W/words.txt"
N=$(wc -l < "$W/words.txt")
rc=0
for M in $(grep -o '^module [^ (]*bdc_rom_[^ (]*' "$W/syn.v" | awk '{print $2}'); do
  body=$(M="$M" awk '$1=="module" && $2==ENVIRON["M"] {p=1} p {print} p && $1=="endmodule" {exit}' "$W/syn.v")
  if echo "$body" | grep -qE '\$mem|RAM[0-9A-Z_]*|ROM[0-9]'; then echo "ROMNET $K $M has a memory cell"; rc=1; fi
  AW=$(echo "$body" | grep -oE 'input \[([0-9]+):0\] a_data' | grep -oE '[0-9]+' | head -1); AW=$((AW + 1))
  DW=$(echo "$body" | grep -oE 'output \[([0-9]+):0\] z_data' | grep -oE '[0-9]+' | head -1); DW=$((DW + 1))
  nl=$(echo "$body" | grep -cE '^\s*LUT[1-6] ' || true)
  { echo '`timescale 1ps/1ps'; echo "module tb; reg rst = 1, a_req = 0, z_ack = 0; reg [$((AW-1)):0] a; wire a_ack, z_req; wire [$((DW-1)):0] z;"
    echo "  reg [31:0] w [0:$((N-1))]; integer i, bad = 0;"
    echo "  $M uut (.rst(rst), .a_req(a_req), .a_ack(a_ack), .a_data(a), .z_req(z_req), .z_ack(z_ack), .z_data(z));"
    echo "  initial begin \$readmemh(\"$W/words.txt\", w);"
    echo "    for (i = 0; i < $N; i = i + 1) begin a = i; #5000; if (z !== w[i][$((DW-1)):0]) begin bad = bad + 1; \$display(\"BAD a=%0d z=%h c=%h\", i, z, w[i]); end end"
    echo "    \$display(\"ROMNET_SIM words=%0d bad=%0d\", $N, bad); \$finish; end"
    echo "endmodule"; } > "$W/tb.v"
  # the netlist's other modules are not needed: keep only this one (and nothing it instantiates but primitives)
  echo "$body" > "$W/rom.v"
  iverilog -g2012 -o "$W/t.vvp" "$CS" "$W/rom.v" "$W/tb.v" 2> "$W/iv.log" || { echo "ROMNET $K $M COMPILE FAILED: $(head -3 $W/iv.log)"; rc=1; continue; }
  out=$(vvp -n "$W/t.vvp" | grep ROMNET_SIM || true)
  b=$(echo "$out" | grep -oE 'bad=[0-9]+' | cut -d= -f2)
  echo "ROMNET $K $M words=$N aw=$AW dw=$DW luts=$nl ${out:-NO OUTPUT}"
  [ "${b:-1}" = 0 ] || rc=1
done
[ $rc = 0 ] && echo "ROMNET $K PASS" || echo "ROMNET $K FAIL"
exit $rc
