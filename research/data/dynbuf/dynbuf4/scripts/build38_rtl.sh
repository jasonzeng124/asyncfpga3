#!/usr/bin/env bash
# build38.sh FRONT_K_DIR KERNEL OUT [SEED] -- research/tools/dynsil/build.sh for any kernel of the v16 38, starting from
# research/tools/dyn38/front.sh's staged export (FRONT_K_DIR: v/, export.mlir, est.txt, vsim.txt, vec.hex, vec.src;
# made with dynamatic-opt and checked there: hw.mlir md5 = the headline's record, dyn_vsim.py clean), so it needs no
# Dynamatic. Steps:
#   0. cells/verify/toolchain.sh must pass; nextpnr's sha256 -> OUT/toolchain.txt;
#   1. exp38.py: the call set's argument words, the C's results / arrays, the estimator's cycles, HANG bounds;
#   2. wrap38.py (dynsil_wrap.py + RAMB18 memories), host38.py (gen_host.py + memory backdoor, per-call HANG bound,
#      abort on a HANG), memmap38.py (RTL paths);
#   3. zero-delay RTL run of wrapper + export + host, judged by judge38.py: must PASS (the harness itself);
#   4. yosys synth_xilinx -flatten -nosrl -nolutram -nobram -noclkbuf, nextpnr-xilinx --ignore-loops --freq 250
#      --timing-allow-fail --seed SEED (dyn_route.sh's flags, as build.sh), --sdf / --fasm, fasm_audit.py, bitstream.
#      DYN38_ABC9=1 (opt-in; unset or 0 = the command above, byte for byte): synth_xilinx -abc9 (23:16 item 3h's sample).
# Writes OUT/{v -> FRONT, dynsil_top.v, host/, vec.hex, vec.exp, nwords, tcall.hex, memgeo, mem/, est.txt, rtl/,
# route/}. The last line of OUT/route/route.txt is build.sh's (edge38.sh reads it).
set -euo pipefail
FK=$(cd "$1" && pwd); K=$2; mkdir -p "$3"; W=$(cd "$3" && pwd); SEED=${4:-1}
R=$(cd "$(dirname "$0")/../../.." && pwd); D=$R/research/tools/dyn38
TC=${TC:-$HOME/dev2/lib/fpgatoolchain}
NEXTPNR=${NEXTPNR:-$TC/openxc7/bin/nextpnr-xilinx}
ABC9_FLAG=""; [ "${DYN38_ABC9:-0}" = 1 ] && ABC9_FLAG=" -abc9"   # only "1" turns it on (0/unset: byte-identical)
PRJXRAY_DB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7; PRJXRAY_SRC=$TC/openxc7-src/prjxray; PART=xc7z010clg400-1
"$R/cells/verify/toolchain.sh" "$NEXTPNR" > "$W/toolchain.check" 2>&1 || { echo "$K: toolchain.sh FAILED"; tail -3 "$W/toolchain.check"; exit 1; }
{ printf 'nextpnr %s  %s\n' "$(sha256sum "$NEXTPNR" | cut -c1-16)" "$NEXTPNR"; cat "$W/toolchain.check"; } > "$W/toolchain.txt"
rm -rf "$W/v"; cp -r "$FK/v" "$W/v"
for f in export.mlir est.txt vsim.txt vec.src; do cp "$FK/$f" "$W/$f"; done
cp "$FK/vec.hex" "$W/vec_suite.hex"
chmod -R u+w "$W/v" "$W/export.mlir" "$W/est.txt" "$W/vsim.txt" "$W/vec.src" "$W/vec_suite.hex"   # the staged export may be read-only
python3 "$D/exp38.py" "$FK" "$K" "$W" > "$W/exp.log" 2>&1 || { echo "$K: exp38 FAILED: $(tail -1 "$W/exp.log")"; exit 1; }
GEO=$(cat "$W/memgeo")
python3 "$D/wrap38.py" "$W/v/$K.v" "$K" $GEO > "$W/dynsil_top.v" 2> "$W/wrap.log" || { echo "$K: wrap38 FAILED: $(tail -1 "$W/wrap.log")"; exit 1; }
NW=$(cat "$W/nwords")
python3 "$D/host38.py" "$W/host"
python3 "$D/memmap38.py" "$GEO" "$W/host/dyn38_mem_rtl.v"
TCMAX=$(python3 -c "print(max(int(x, 16) for x in open('$W/tcall.hex').read().split()))")
# zero-delay RTL check of the wrapper (the harness itself), at a nominal 10 ns
# iverilog runs an `always @(*)` block only when an input changes, never at time 0: with this wrapper's inputs set by
# declaration initializers (no time-0 event) the control merges' / merges' / muxes' outputs of digitdiv, digitsum and
# iterative_sqrt stay x until a token reaches them and the first call hangs (dyn_vsim.py's testbench makes x -> 0
# events at time 0 and does not see it). The RTL check therefore compiles a COPY of the export (rtl/v/) with those
# blocks as always_comb (run once at time 0); synthesis reads the export unchanged.
mkdir -p "$W/rtl/memout"; echo 'module tb; dynsil_top top_i (); endmodule' > "$W/rtl/tb.v"
rm -rf "$W/rtl/v"; cp -r "$W/v" "$W/rtl/v"; sed -i -E 's/always @\((\*|ins_valid)\)\s*begin/always_comb begin/' "$W"/rtl/v/*.v
iverilog -g2012 -DDYN38_TOP=tb.top_i -o "$W/rtl/sim" -s tb -s dyn38_mem "$W/rtl/tb.v" "$W/dynsil_top.v" "$W"/rtl/v/*.v \
    "$W/host/dynsil_ps7_rtl.v" "$W/host/dynsil_ps7.v" "$W/host/dyn38_mem_rtl.v" > "$W/rtl/compile.log" 2>&1 \
    || { echo "$K: RTL compile FAILED"; tail -5 "$W/rtl/compile.log"; exit 1; }
vvp -n "$W/rtl/sim" +FCLK_PS=10000 +NWORDS="$NW" +VECFILE="$W/vec.hex" +TCFILE="$W/tcall.hex" +TCALL="$TCMAX" \
    +MEMDIR="$W/mem" +MEMOUT="$W/rtl/memout" > "$W/rtl/rtl.log" 2>&1 || true
python3 "$D/judge38.py" "$W/rtl/rtl.log" "$W" "$W/est.txt" --memout "$W/rtl/memout" > "$W/rtl/judge.txt" \
    || { echo "$K: RTL check FAILED"; head -5 "$W/rtl/judge.txt"; exit 1; }
echo "rtl: $(head -1 "$W/rtl/judge.txt")"
