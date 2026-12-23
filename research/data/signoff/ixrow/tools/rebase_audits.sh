#!/bin/bash
# the patch REBASED on origin/claude/research 2e3b7f3877 (icap_v2 + a113v2 + xray_fastmax landed): unpatched vs patched
T=/tmp/bot/tmp/ixrow_tools/run_ca.sh; O=/tmp/bot/tmp/ixrow_tmp/rb
for r in ${ONLY:-it1route:sqrtsub route_usqrt:usqrt route_ipow:ipow}; do
  RD=/tmp/bot/tmp/ixrow_tmp/${r%%:*}; k=${r##*:}
  for b in 0.31 0.20; do
    bash $T /tmp/bot/tmp/ixrow_head2 $RD $b $O/${k}_head_$b --no-size &
    bash $T /tmp/bot/tmp/wt_ixrow $RD $b $O/${k}_pat_$b --no-size &
    wait
    echo "== $k $b HEAD': $(grep -h verdict: $O/${k}_head_$b.txt | sed 's/^ *//' | cut -c1-120)"
    echo "== $k $b PATCHED': $(grep -h verdict: $O/${k}_pat_$b.txt | sed 's/^ *//' | cut -c1-120)"
    python3 /tmp/bot/tmp/ixrow_tools/ixcmp.py $O/${k}_head_$b/verdict.tsv $O/${k}_pat_$b/verdict.tsv | grep -E "GATE|-> -|lower|NON-IX|_folink"
  done
done
echo "done $(date -u +%FT%TZ)"
