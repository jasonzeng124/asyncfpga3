#!/usr/bin/env bash
# audit T201: event GLS (research's simulator: cells/gls gen.py + prims.v, GLS_MODEL=fid, transport) of one group of
# toggle_ro_top on the netlist decoded from the committed bits, with the audit's own testbench (tb_toggle_grp.v).
#   gls_grp.sh RESEARCH_WT FIDDIR WORK GRP FIELD [X Y]
set -euo pipefail
RW=$1; FID=$(cd "$2" && pwd); WORK=$3; GRP=$4; FIELD=$5; X=${6:-}; Y=${7:-}
HERE=$(cd "$(dirname "$0")" && pwd); GLS=$RW/cells/gls
mkdir -p "$WORK"; WORK=$(cd "$WORK" && pwd)
cp "$FID/fasm_routed.json" "$WORK/routed.json"; cp "$FID/fasm.sdf" "$WORK/routed.sdf"
unset GLS_SDF_BAND GLS_SDF_BAND_CELL GLS_SDF_BAND_INST GLS_SCATTER GLS_SCATTER_REGION GLS_DELAY_SCALE
export GLS_WORK=$WORK GLS_MODEL=fid GLS_SDF_FIELD=$FIELD
[ "$FIELD" = band ] && export GLS_SDF_BAND=$X GLS_SDF_BAND_CELL="RAMB18E1_RAMB18E1=$Y,SLICE_FFX=$Y"
cd "$WORK"
python3 "$GLS/gen.py" > gen.log 2>&1 || { tail -20 gen.log; exit 1; }
python3 -I - "$GRP" <<'PY'
import sys
g = int(sys.argv[1]); m = {}
for ln in open("nets.map"):
    if not ln.startswith("#"):
        w, _, n = ln.strip().partition(" ")
        m.setdefault(n, w)
with open("grp_signals.vh", "w") as f:
    for k in (6, 7, 8, 9):
        f.write("`define HOLD%d dut.%s\n" % (k, m["hold[%d]" % k]))
    for b in range(8):
        f.write("`define FB%d dut.%s\n" % (b, m["ring_fb[%d]" % (g * 8 + b)]))
    f.write("`define GRP %d\n" % g)
PY
iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I"$GLS" -I. -o grp.vvp "$HERE/tb_toggle_grp.v" netlist_baked.v "$GLS/prims.v" 2>&1 | grep -v 'procedural continuous' || true
vvp -n grp.vvp +TEND=${TEND:-3000} +WARM=${WARM:-300} > vvp.log 2>&1 || true
grep -E "^RING" vvp.log | sed "s/^/$FIELD $X $Y g$GRP /"
