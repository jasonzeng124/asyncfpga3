#!/bin/bash
# mk_static.sh [OUTDIR] -- the static tables (research/tools/static/static_table.py) from every Dynamatic re-time row in
# research/data/static/dyn_cols*.tsv and local/cols_local.tsv: the headline 37 (ours_u8m / dyn_u8ms, the same input),
# the validation set (ours_val / dyn_vals), and the SLOW_MAX column on the last flow with ship-at-SLOW_MAX GLS (v25).
# OURS_COL / OURS_LABEL: our per-call column (default lat_ship, bench-inclusive; kwin's kernel window once it lands).
# KW=helper kwin's ours_kw.tsv: ours = its kernel window at the ship (kwin_meas_ns; set h for the 37, v for validation)
#   instead of lat_ship, and a fifth table, table37_smax_cur: the CURRENT routes at SLOW_MAX (kwin_smax_ns vs Dynamatic's
#   re-timed sta_smax x 1.03; routes not re-timed left out).
# FACTOR: the fallback matched-margin factor for routes not re-timed (default: the median of sta_rule x 1.03 / sta_meas
# over every re-timed route).
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd); S=$R/research/data/static; O=${1:-$S}; mkdir -p "$O"
T=$R/research/tools/static/static_table.py
COLS=(); for f in "$S"/dyn_cols*.tsv "$S"/local/cols_local*.tsv; do [ -s "$f" ] && COLS+=(--cols "$f"); done
F=${FACTOR:-$(cat "$S"/dyn_cols*.tsv "$S"/local/cols_local*.tsv 2>/dev/null | awk -F'\t' '$4 ~ /^[0-9.]+$/ && $6 ~ /^[0-9.]+$/ {print $6 * 1.03 / $4}' | sort -n | awk '{a[NR]=$1} END {print (NR % 2) ? a[(NR+1)/2] : (a[NR/2] + a[NR/2+1]) / 2}')}
N=$(cat "$S"/dyn_cols*.tsv "$S"/local/cols_local*.tsv 2>/dev/null | awk -F'\t' '$4 ~ /^[0-9.]+$/' | sort -u | wc -l)
DK=digitdiv,digitsum,dot2,edn_fir,expint,fir,gather,horner,if_convert,iir,ipow,isprime,iterative_sqrt,matrix,memsum,mul_example,nested_loop,prime,share_test_1,share_test_2,single_loop,sumi3_mem,test_memory_18,vector_rescale,video_filter,while_loop_3
OC=${OURS_COL:-lat_ship}; OL=${OURS_LABEL:-"ours ship, WITH the bench's handshake (lat_ship: latmin x 12 ns per call; bench-inclusive until kwin's kernel window lands)"}
H=$R/research/data/headline38; V=$R/research/data/validation/table
KH=(); KV=(); KW=${KW:-}
if [ -n "$KW" ]; then KH=(--kw "$KW" --kw-set h); KV=(--kw "$KW" --kw-set v)
  OL=${OURS_LABEL:-"ours ship, KERNEL ONLY (helper kwin's GLS kernel window at the shipped route, kwin_meas_ns: $KW)"}; fi
python3 "$T" --ours "$H/ours_u8m.tsv" --dyn "$H/dyn_u8ms.tsv" "${COLS[@]}" --factor "$F" --factor-note " (median over $N re-timed routes)" \
  --dsp-kernels $DK --ours-col "$OC" --ours-label "$OL" "${KH[@]}" --tsv "$O/table37.tsv" \
  --title "STATIC HEADLINE, the 37 (ours_u8m.tsv / dyn_u8ms.tsv: table_u8ms's rows, the same input), $(date -u +%FT%TZ)" > "$O/table37.txt"
python3 "$T" --ours "$H/ours_u8m.tsv" --dyn "$H/dyn_u8mbest.tsv" "${COLS[@]}" --factor "$F" --factor-note " (median over $N re-timed routes)" \
  --dsp-kernels $DK --ours-col "$OC" --ours-label "$OL" "${KH[@]}" --tsv "$O/table37best.tsv" \
  --title "STATIC, the 37, Dynamatic's faster form (dyn_u8mbest.tsv), $(date -u +%FT%TZ)" > "$O/table37best.txt"
python3 "$T" --ours "$V/ours_val.tsv" --dyn "$V/dyn_vals.tsv" "${COLS[@]}" --factor "$F" --factor-note " (median over $N re-timed routes)" \
  --dsp-kernels $DK --same "" --ours-col "$OC" --ours-label "$OL" "${KV[@]}" --tsv "$O/table_val.tsv" \
  --title "STATIC VALIDATION (ours_val.tsv / dyn_vals.tsv: table_vals's rows; 15 of the 21 have rows, 13 on both sides), $(date -u +%FT%TZ)" > "$O/table_val.txt"
python3 "$T" --ours "$H/ours_smax.tsv" --dyn "$H/dyn_smax.tsv" "${COLS[@]}" --corner smax --factor 1.03 --factor-note " (SLOW_MAX: rule A's guard only)" \
  --dsp-kernels $DK --ours-label "ours ship (lat_ship, WITH the bench's handshake)" --tsv "$O/table37_smax_v25.tsv" \
  --title "SLOW_MAX, FLOW v25's ROUTES (ours_smax / dyn_smax: the last flow with our ship GLS at SLOW_MAX), $(date -u +%FT%TZ)" > "$O/table37_smax_v25.txt"
# the FORMS MENU (23:16 item 3a): each side's best form per kernel (forms_table.py); Dynamatic's menu from the recorded
# tables (rolled dyn.tsv + dynedge38_st2, default dyn_v22, x4 dynedge38_u4b/u4s, p8 dyn_p8, x8 dyn_u8m), ours' from the
# forms its shipped seeds carry in ours_u8m.tsv (no rolled and no non-shipped form on our side yet: TABLE_PLAN O1)
FT=$R/research/tools/static/forms_table.py
FD=(--dyn rolled=$H/dyn.tsv --dyn rolled=$H/dynedge38_st2.tsv --dyn x2=$H/dyn_v22.tsv --dyn x4=$H/dynedge38_u4b.tsv
    --dyn x4=$H/dynedge38_u4s.tsv --dyn p8=$H/dyn_p8.tsv --dyn u8=$H/dyn_u8m.tsv)
for FF in 1 "$F"; do
  python3 "$FT" "${FD[@]}" "${COLS[@]}" --ours "$H/ours_u8m.tsv" --ours-col "$OC" --factor "$FF" \
    --title "FORMS MENU, the 37, Dynamatic x $FF (1 = no margin; else the matched-margin median), ours $OC, $(date -u +%FT%TZ)"
  echo
done > "$O/table_forms.txt"
T5=()
if [ -n "$KW" ]; then T5=("$O"/table37_smax_cur.txt)
  python3 "$T" --ours "$H/ours_u8m.tsv" --dyn "$H/dyn_u8ms.tsv" "${COLS[@]}" --corner smax --match meas --factor 1.03 \
    --factor-note " (SLOW_MAX: rule A's guard only)" --dsp-kernels $DK --kw "$KW" --kw-set h --kw-col kwin_smax_ns \
    --ours-label "ours ship, KERNEL ONLY at SLOW_MAX (kwin_smax_ns: $KW)" --tsv "$O/table37_smax_cur.tsv" \
    --title "SLOW_MAX, the CURRENT routes (ours_u8m / dyn_u8ms; Dynamatic routes not re-timed left out), $(date -u +%FT%TZ)" > "$O/table37_smax_cur.txt"
fi
grep -h "^geomean" "$O"/table37.txt "$O"/table37best.txt "$O"/table_val.txt "$O"/table37_smax_v25.txt "$O"/table_forms.txt "${T5[@]}"
