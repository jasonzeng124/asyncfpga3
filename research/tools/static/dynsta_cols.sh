#!/bin/bash
# dynsta_cols.sh BUILD OUT -- the static columns of one Dynamatic route (research/tools/suite/dyn_sta.py on BUILD/gls/xray.sdf):
#   sta_meas_old   --dsp off at the GLS band (edge38.sh's sta_ps: must equal the route's recorded sta_ps -- the route check)
#   sta_meas       the DSP fill (setup band) at the GLS band            -> the static period at the measured band
#   sta_meas_dmax  the same with --dsp-setup max                         (sensitivity)
#   sta_rule       at OUR sizing rule's data corner (research/data/static/MARGIN.md): LUT / wire 0.31, CARRY4 0.482,
#                  SELMUX2_1 0.431 (CA_CELL_BAND=m36 at 0.31), SLICE_FFX 1.0, RAMB18E1 1.0 (rule C's T_CO, SLOW_MAX),
#                  DSP48E1 0.31, +400 ps on every RAMB18E1 setup (rule B); the matched margin then multiplies by 1.03 (rule A's guard) -- see MARGIN.md
#   sta_smax_old / sta_smax   band 1 (every arc at SLOW_MAX), --dsp off / on
#   sta_so_slow    dyn_sta.py --signoff slow (owner 22:47: launch clock / data at SLOW_MAX, capture clock at SLOW_MIN,
#                  setups at max, no CRPR) with --uncertainty ${DYNSTA_U_PS:-0} ps (column so_u_ps)
# Writes OUT/cols.tsv (header + one row) and OUT/sta_{meas,rule,smax}.txt (critical paths).
set -uo pipefail
B=$1; O=$2; R=$(cd "$(dirname "$0")/../../.." && pwd); STA=$R/research/tools/suite/dyn_sta.py
X=$B/gls/xray.sdf; GC=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30
RC=CARRY4=0.482,SELMUX2_1=0.431,SLICE_FFX=1,RAMB18E1_RAMB18E1=1,DSP48E1_DSP48E1=0.31
K=$(grep -oP '^\w+(?= seed)' "$B/route/route.txt"); S=$(grep -oP 'seed \K\d+' "$B/route/route.txt")
p() { grep -oP '(?<=period_ps )\S+' "$1" | head -1; }
python3 "$STA" "$X" --band 0.2305 --cell $GC --dsp off --paths 0 > "$O/sta_meas_old.txt" || exit 1
python3 "$STA" "$X" --band 0.2305 --cell $GC --paths 1 --census > "$O/sta_meas.txt" || exit 1
python3 "$STA" "$X" --band 0.2305 --cell $GC --dsp-setup max --paths 0 > "$O/sta_meas_dmax.txt" || exit 1
python3 "$STA" "$X" --band 0.31 --cell $RC --setup-add RAMB18E1_RAMB18E1=400 --paths 1 > "$O/sta_rule.txt" || exit 1
python3 "$STA" "$X" --band 1 --dsp off --paths 0 > "$O/sta_smax_old.txt" || exit 1
python3 "$STA" "$X" --band 1 --paths 1 > "$O/sta_smax.txt" || exit 1
U=${DYNSTA_U_PS:-0}
python3 "$STA" "$X" --signoff slow --uncertainty "$U" --paths 1 > "$O/sta_so_slow.txt" || exit 1
unt=$(grep -oP '(?<=no arc after the fill\): ).*' "$O/sta_meas.txt" | tr ' ' ',')
{ printf 'kernel\tseed\tsta_meas_old\tsta_meas\tsta_meas_dmax\tsta_rule\tsta_smax_old\tsta_smax\tuntimed\tsta_so_slow\tso_u_ps\n'
  printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n' "$K" "$S" "$(p "$O/sta_meas_old.txt")" "$(p "$O/sta_meas.txt")" \
    "$(p "$O/sta_meas_dmax.txt")" "$(p "$O/sta_rule.txt")" "$(p "$O/sta_smax_old.txt")" "$(p "$O/sta_smax.txt")" "$unt" \
    "$(p "$O/sta_so_slow.txt")" "$U"
} > "$O/cols.tsv"
