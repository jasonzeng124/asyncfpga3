#!/usr/bin/env bash
# syn_stat.sh K [MLIR] -- what yosys builds of kernel K's bdc module as the bench emits it (flow v30's BDC_* knobs,
# BDC_AUTO=1: auto.py, then emit.py --no-top --host-mem), synthesised as cells/flow.sh does (synth_xilinx -flatten -nosrl
# -nolutram -nobram -noclkbuf; cells/rtl + optin).  Prints the RAMB18E1 / RAMB36E1 / LUT / FF counts of the kernel
# alone (the bench's PS wrapper adds no RAM) against the xc7z010's 120 RAMB18 / 60 RAMB36 / 17600 LUT, and the banked
# ports' names.  A resource count, not a timing or a behaviour result.
set -euo pipefail
K=$1; R=$(cd "$(dirname "$0")/../../.." && pwd)
MLIR=${2:-$R/build/frontend/$K/comp/handshake_transformed.mlir}
TC=${TC:-$SHARED/research_tc/npnr_a18}; Y=$TC/openxc7/bin/yosys
W=$(mktemp -d "${TMPDIR:-/tmp}/synstat.XXXXXX"); trap 'rm -rf "$W"' EXIT
export BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1 BDC_AUTO=1
python3 "$R/bdc/auto.py" "$MLIR" "$W/a.mlir" > "$W/emit.log" 2>&1 || { echo "SYNSTAT $K FAIL (auto.py: $(tail -1 "$W/emit.log"))"; exit 1; }
python3 "$R/bdc/emit.py" "$W/a.mlir" --no-top --host-mem -o "$W/k.v" >> "$W/emit.log" 2>&1 || { echo "SYNSTAT $K FAIL (bdc: $(tail -1 "$W/emit.log"))"; exit 1; }
echo "SYNSTAT $K mlir md5 $(md5sum < "$MLIR" | cut -c1-8); ports: $(grep -o '^module bdc_memport[^ (#]*' "$W/k.v" | awk '{print $2}' | paste -sd' ')"
"$Y" -q -p "read_verilog -lib -specify $TC/openxc7/share/yosys/xilinx/cells_sim.v; read_verilog $R/cells/rtl/*.v $R/cells/rtl/optin/*.v $W/k.v;
synth_xilinx -family xc7 -flatten -nosrl -nolutram -nobram -noclkbuf -top bdc_$K; tee -o $W/stat.txt stat" > "$W/syn.log" 2>&1 \
  || { echo "SYNSTAT $K FAIL (yosys: $(grep -m1 -i error "$W/syn.log"))"; exit 1; }
# the flattened top's cell counts (yosys stat: "<count> <cell>" or "<cell> <count>", by version)
cnt() { awk -v c="$1" '{for (i = 1; i <= NF; i++) if ($i == c) {n = (i > 1 && $(i-1) ~ /^[0-9]+$/) ? $(i-1) : $(i+1)}} END {print n + 0}' "$W/stat.txt"; }
L=0; for c in LUT1 LUT2 LUT3 LUT4 LUT5 LUT6; do L=$((L + $(cnt $c))); done
F=0; for c in FDCE FDPE FDRE FDSE LDCE LDPE; do F=$((F + $(cnt $c))); done
echo "SYNSTAT $K RAMB18E1=$(cnt RAMB18E1) RAMB36E1=$(cnt RAMB36E1) LUT=$L FF/latch=$F CARRY4=$(cnt CARRY4) DSP48E1=$(cnt DSP48E1) (xc7z010: 120 RAMB18 = 60 RAMB36, 17600 LUT, 80 DSP48E1)"
