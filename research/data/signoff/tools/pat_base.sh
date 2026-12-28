#!/usr/bin/env bash
# the patched corner_audit --no-size on the 6 sample routes at both bands, 3 at a time
cd /tmp/bot/tmp/signoff
for n in ${ROUTES:-brl_s4 lfsr_s1 mul_s1 gather_s4 lfsr_s2 horner_s2}; do for c in 0.20 0.31; do
  scripts/run_ca.sh /tmp/bot/tmp/signoff/wt routes/$n $c runs/${PAT:-pat}/${n}_$c --no-size &
  while [ "$(jobs -rp | wc -l)" -ge 3 ]; do sleep 2; done
done; done; wait; echo "pat_base done $(date -u +%H:%M:%S)"
