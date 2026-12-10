#!/bin/bash
# ke_iter.sh SPEC BQHW XRAY_SDF START_TRIMS OUT -- the knife-edge proposal on one route, iterated as auto_size.sh's
# trim_route does (read-only reference; nothing of it is called): rule (ke_rule.sh: measured band, no guard, trim mode)
# -> every line its proposal moves is trimmed by LUT INIT (mkrung.sh, from the untrimmed route) -> the rule again on
# the trimmed route, until the proposal moves no line (or KE_MAX steps, default 6). As trim_route, a step that opens a
# short constraint the step before did not have, or whose total miss is larger, is reverted and the loop stops.
# Unlike the flow's step: every kernel line may move (no AUTO_TRIM_SCOPE=cycle allow-list), and race-checked lines
# (AUTO_RACE_KEEP / race_padded) may be shortened too -- the knife edge is the rule's own answer, nothing else.
# Writes OUT/trims_K.txt per step, OUT/ke_trims.txt (the state left applied), OUT/log.txt.
set -uo pipefail
SPEC=$(readlink -f "$1"); BQ=$(readlink -f "$2"); XS=$(readlink -f "$3"); T0=$(readlink -f "$4"); OUT=$5
R=$(cd "$(dirname "$0")/../../.." && pwd); T=$R/research/tools/ouredge
mkdir -p "$OUT"; OUT=$(cd "$OUT" && pwd)
Z=${OE_Z:-$R/$(sed -n 's/^SIZES=//p' "$SPEC" | head -1)}   # OE_Z: edge_task.sh's line lengths (an INPLACE route's sizer sizes)
cp "$T0" "$OUT/trims_0.txt"; : > "$OUT/log.txt"
negsum() { awk -F'\t' 'NR > 1 && NF >= 3 { if (!($3 in m) || $2 < m[$3]) m[$3] = $2 } END { s = 0; n = 0; for (k in m) { n++; s -= m[k] } print n, s }' "$1"; }
negkeys() { awk -F'\t' 'NR > 1 && NF >= 3 {print $3}' "$1" | sort -u; }
prev=""; pk=""; ptot=""
for k in $(seq 0 "${KE_MAX:-6}"); do
  S=$OUT/step_$k; mkdir -p "$S"
  "$T/mkrung.sh" "$SPEC" "$BQ" "$OUT/trims_$k.txt" "$S/hw" > "$S/mkrung.txt" 2>&1 || { echo "step $k: mkrung FAILED: $(tail -1 "$S/mkrung.txt")" >> "$OUT/log.txt"; break; }
  python3 "$T/trimset.py" sizes "$Z" "$OUT/trims_$k.txt" > "$S/sizes_cur.vh" || { echo "step $k: trimset FAILED" >> "$OUT/log.txt"; break; }
  "$T/ke_rule.sh" "$S/hw" "$XS" "$S/sizes_cur.vh" "$S/ca" > "$S/rule.txt" 2>&1 || { echo "step $k: RULE FAILED: $(tail -1 "$S/rule.txt")" >> "$OUT/log.txt"; break; }
  read -r n tot <<< "$(negsum "$S/ca/rule/negative_sized.tsv")"; keys=$(negkeys "$S/ca/rule/negative_sized.tsv")
  echo "step $k: trims $(grep -c . "$OUT/trims_$k.txt") fasm $(awk '{print $4}' "$S/hw/md5.txt") -- short $n constraint(s), total miss $tot ps; $(tail -1 "$S/rule.txt")" >> "$OUT/log.txt"
  if [ -n "$ptot" ]; then
    newk=$(comm -13 <(echo "$pk") <(echo "$keys") | grep .)
    if [ -n "$newk" ] || [ "$tot" -gt "$ptot" ]; then
      echo "step $k: REVERTED (opened $(echo "$newk" | grep -c .) constraint(s): $(echo $newk | cut -c1-200); miss $tot vs $ptot ps): the state left applied is step $prev" >> "$OUT/log.txt"
      cp "$OUT/trims_$prev.txt" "$OUT/ke_trims.txt"; echo "$prev" > "$OUT/ke_step.txt"; exit 0
    fi
  fi
  prev=$k; pk=$keys; ptot=$tot
  cp "$OUT/trims_$k.txt" "$OUT/ke_trims.txt"; echo "$k" > "$OUT/ke_step.txt"
  python3 "$T/trimset.py" merge "$Z" "$OUT/trims_$k.txt" "$S/ca/rule/sizes.vh" > "$OUT/trims_$((k + 1)).txt" || { echo "step $k: merge FAILED" >> "$OUT/log.txt"; break; }
  if cmp -s <(sort "$OUT/trims_$k.txt") <(sort "$OUT/trims_$((k + 1)).txt"); then
    echo "step $k: STABLE (the proposal moves no line)" >> "$OUT/log.txt"; rm -f "$OUT/trims_$((k + 1)).txt"; exit 0
  fi
  python3 "$T/trimset.py" diff "$Z" "$OUT/trims_$k.txt" "$OUT/trims_$((k + 1)).txt" | sed "s/^/  step $k moves: /" >> "$OUT/log.txt"
done
echo "stopped after step $prev (not stable within KE_MAX=${KE_MAX:-6})" >> "$OUT/log.txt"
