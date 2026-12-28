#!/usr/bin/env bash
# e2e_run.sh: ca_fast_e2e.sh (CA_FAST vs not, full sizing rule, band 0.20) on gather_s4 and mul_s1 with the patched tree
export TMPDIR=/tmp/bot/tmp/icap_tmp PYTHONDONTWRITEBYTECODE=1 E2E_PAR=1 CA_JOBS=1
for r in gather_s4 mul_s1; do
  echo "$(date -u +%FT%TZ) start $r"
  taskset -c 16-18 bash /tmp/bot/tmp/wt_icap/research/tools/auto/ca_fast_e2e.sh /tmp/bot/runs/icap/routes/$r /tmp/bot/runs/icap/e2e/$r 0.20
  echo "$(date -u +%FT%TZ) done $r rc $?"; cat /tmp/bot/runs/icap/e2e/$r/summary.txt
done
