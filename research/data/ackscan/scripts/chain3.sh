#!/bin/bash
# chain3.sh DIVPID -- (chain2 stopped after starting prime s2's div 0.31 run = DIVPID). At most 3 cores at once:
#  if_loop_3 s3 post_rebuild (2) || [wait DIVPID; prime s2 div 0.20] (1); then if_loop_3 s3 div 0.31 + 0.20 (2);
#  then prime s3 rebuild + post unless after 12:15 UTC.  "div" = wtdiv: 25ad32b2cc + divack.patch + force_cut.py
#  (no aj_cut.diff: rule A'j's walk_floor is not cut).
WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/ackscan; T=/tmp/bot/tmp/ackscan
$WD/scripts/post_rebuild.sh if_loop_3 3 $T/farm/results/val_build_s3/51/auto > $WD/post_if_loop_3_s3.txt 2>&1 & pp=$!
( while kill -0 $1 2>/dev/null; do sleep 15; done
  $WD/scripts/run_rule.sh $T/p2r4/ca $WD/wtdiv 0.20 div $WD/specs/prime_s2_cajobs1.spec CA_ACKCUT_FORCE=1 ) & pd=$!
wait $pp
echo "il3 post done $(date -u +%T)"
for band in 0.31 0.20; do
  $WD/scripts/run_rule.sh $T/if_loop_3_s3_final/ca $WD/wtdiv $band div $WD/specs/if_loop_3_s3_cajobs1.spec CA_ACKCUT_FORCE=1 &
done
wait
for d in $T/p2r4/ca $T/if_loop_3_s3_final/ca; do for band in 0.31 0.20; do
  echo "== $d $band ctl vs div"; diff $d/rule_${band}_ctl/lines.tsv $d/rule_${band}_div/lines.tsv | cut -c1-300
done; done
echo "div arms done $(date -u +%T)"
now=$(date -u +%H%M)
[ "$now" -lt 1215 ] || { echo "too late for prime s3: not started"; exit 0; }
$WD/scripts/rebuild.sh prime 3 > $WD/rebuild_prime_s3.driver.txt 2>&1 &
$WD/scripts/post_rebuild.sh prime 3 $T/farm/results/val_build_s3/36/auto > $WD/post_prime_s3.txt 2>&1
echo "chain done $(date -u +%T)"
