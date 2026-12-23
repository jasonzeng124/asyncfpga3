#!/usr/bin/env bash
# e2e_mul.sh: ca_fast_e2e.sh (CA_FAST vs not, full sizing rule, band 0.20) on mul_s1, patched tree, 3 workers per side
export TMPDIR=/tmp/bot/tmp/icap_tmp PYTHONDONTWRITEBYTECODE=1 CA_JOBS=3
echo "$(date -u +%FT%TZ) start mul_s1 (CA_JOBS=3, sequential)"
rm -rf /tmp/bot/runs/icap/e2e/mul_s1
taskset -c 16-18 bash /tmp/bot/tmp/wt_icap/research/tools/auto/ca_fast_e2e.sh /tmp/bot/runs/icap/routes/mul_s1 /tmp/bot/runs/icap/e2e/mul_s1 0.20
echo "$(date -u +%FT%TZ) done mul_s1 rc $?"; cat /tmp/bot/runs/icap/e2e/mul_s1/summary.txt
