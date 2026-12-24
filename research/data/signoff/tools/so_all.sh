#!/usr/bin/env bash
# the sign-off on the 6 sample routes, one route at a time, 3 audit runs at a time
cd /tmp/bot/tmp/signoff
for n in ${ROUTES:-horner_s2 brl_s4 lfsr_s1 mul_s1 gather_s4 lfsr_s2}; do
  scripts/run_so.sh $n runs/so/$n --jobs 3 > runs/so/$n.log 2>&1; echo "$n $(tail -1 runs/so/$n.log) $(date -u +%T)"
done; echo "so_all done $(date -u +%T)"
