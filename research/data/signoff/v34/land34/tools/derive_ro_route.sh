#!/usr/bin/env bash
# derive_ro_route.sh BEFORE_TREE AFTER_TREE -- sosize v4's route tests for part 7 (derive_ro) on land34's trees:
# test_derive_ro_route.sh on lfsr_s1's round-2 route (v4/routes/lfsr_s1_r2) before / after / NEG(after), then the joindip
# before/after (so_jd.sh) on the table's shipped lfsr_s1 and mul_s1 (board_rebuild cache: sdf 8043dca9 / c0c21080).
set -uo pipefail
B=$1 A=$2; V=/tmp/bot/tmp/l34/v4; T=$V/tools; R2=$V/r2/r2route; O=$V/out; mkdir -p $O
for x in "before:$B:" "after:$A:" "neg:$A:--neg"; do IFS=: read n t g <<<"$x"; rm -rf $O/r2_$n
  bash $T/test_derive_ro_route.sh $t $R2 $O/r2_$n $g > $O/r2_$n.txt 2>&1; echo "r2 $n rc $?: $(tail -1 $O/r2_$n.txt)"; done
for r in lfsr_s1 mul_s1; do P=/tmp/bot/tmp/l34/so/routes/$r/seed1/pnr
  for x in "before:$B" "after:$A"; do IFS=: read n t <<<"$x"; rm -rf $O/jd_${r}_$n
    bash $T/so_jd.sh $t $(readlink -f $P/soak_routed.json) $P/soak_xray.sdf $O/jd_${r}_$n > $O/jd_${r}_$n.txt 2>&1
    echo "$r $n: $(grep -m1 '^signoff_joindip' $O/jd_${r}_$n/joindip.log | cut -c1-200)"; done
  for f in joindip.tsv slow/slow.tsv fast/fast.tsv; do cmp -s $O/jd_${r}_before/$f $O/jd_${r}_after/$f && echo "$r $f: byte-identical ($(md5sum < $O/jd_${r}_after/$f | cut -c1-8))" || echo "$r $f: DIFFERS"; done
  echo "$r dips > 0 (after): $(awk -F'\t' 'NR>1' $O/jd_${r}_after/joindip.tsv | head -0; grep -c . $O/jd_${r}_after/joindip.tsv) lines in joindip.tsv"
done
echo "derive_ro_route done $(date -u +%T)"
