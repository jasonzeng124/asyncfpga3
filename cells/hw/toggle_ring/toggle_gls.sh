#!/usr/bin/env bash
# Full-stack GLS of toggle_ro_top's groups at one point of the delay band.
#
#   [TOGGLE_GROUPS="0 1 ... 7"] cells/hw/toggle_ring/toggle_gls.sh FIDDIR WORK FIELD [X Y]
#
# FIDDIR: fasm2net.py --bit <bit> --names <routed.json> --sdf <xray.sdf> output
#   (fasm_routed.json = the netlist decoded from the bits, fasm.sdf = prjxray
#   delays re-keyed onto it).
# FIELD: min (FAST_MIN), max (SLOW_MAX) or band; with band, X = GLS_SDF_BAND
#   (LUT + wire + site pips) and Y = GLS_SDF_BAND_CELL RAMB18E1_RAMB18E1=Y,SLICE_FFX=Y.
# GLS_MODEL=fid (transport per-pin arcs, cells/gls/fid_core.vh).  The netlist
# is compiled once; each group in TOGGLE_GROUPS (default all eight; until 2026-11-29
# only group 0 ran -- claude/audit T201) is one vvp run that selects it.  Prints
# RING <group> <slot> <period_ps|DEAD> <edges> for the eight rings of each group.
set -euo pipefail
HERE=$(cd "$(dirname "$0")" && pwd)
GLS=$(cd "$HERE/../../gls" && pwd)
FID=$(cd "$1" && pwd); WORK=$2; FIELD=$3; X=${4:-}; Y=${5:-}
mkdir -p "$WORK"; WORK=$(cd "$WORK" && pwd)
cp "$FID/fasm_routed.json" "$WORK/routed.json"
cp "$FID/fasm.sdf" "$WORK/routed.sdf"
unset GLS_SDF_BAND GLS_SDF_BAND_CELL GLS_SDF_BAND_INST GLS_SCATTER GLS_SCATTER_REGION GLS_DELAY_SCALE
export GLS_WORK=$WORK GLS_MODEL=fid GLS_SDF_FIELD=$FIELD
if [ "$FIELD" = band ]; then
    export GLS_SDF_BAND=$X GLS_SDF_BAND_CELL="RAMB18E1_RAMB18E1=$Y,SLICE_FFX=$Y"
fi
cd "$WORK"
python3 "$GLS/gen.py" > gen.log 2>&1 || { tail -20 gen.log; exit 1; }
python3 - <<'PY'
m = {}
for ln in open("nets.map"):
    if not ln.startswith("#"):
        w, _, n = ln.strip().partition(" ")
        m.setdefault(n, w)
want = {"HOLD%d" % i: "hold[%d]" % i for i in (6, 7, 8, 9)}
want.update({"FB%d" % r: "ring_fb[%d]" % r for r in range(64)})
with open("toggle_signals.vh", "w") as f:
    for k, n in want.items():
        f.write("`define %s dut.%s\n" % (k, m[n]))
PY
iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I"$GLS" -I. -o toggle.vvp \
    "$HERE/tb_toggle.v" netlist_baked.v "$GLS/prims.v" 2>&1 | grep -v 'procedural continuous' || true
: > vvp.log
for g in ${TOGGLE_GROUPS:-0 1 2 3 4 5 6 7}; do
    vvp -n toggle.vvp +GROUP=$g +TEND=${TEND:-3000} +WARM=${WARM:-300} >> vvp.log
done
grep -E "^RING|ERROR|rror" vvp.log || true
[ "$(grep -c '^RING' vvp.log)" = "$((8 * $(echo ${TOGGLE_GROUPS:-0 1 2 3 4 5 6 7} | wc -w)))" ]
