#!/usr/bin/env bash
# v2_extra.sh: (1) NEG of s_credit_check: the sign-off on gather_s4 with station_credit as icap.patch (a113) had it
# (bridge credit only) on the v2 tree: the check must FAIL; (2) ca_fast_e2e.sh on gather_s4 with the v2 patched tree
cd /tmp/bot/runs/icap; export TMPDIR=/tmp/bot/tmp/icap_tmp
echo "$(date -u +%FT%TZ) oldcred signoff start"
./run_so.sh /tmp/bot/tmp/icap_tmp/oldcred routes/gather_s4 final2/so_oldcred_gather_s4   # the first run lacked the route argument (a tool failure); re-run by hand with this line
python3 /tmp/bot/tmp/icap_tests/s_credit_check.py final2/so_oldcred_gather_s4 > final2/tests/creditneg_oldformula_gather_s4.out 2>&1; echo "credit check on the a113 formula rc $? (must be 1)"
echo "$(date -u +%FT%TZ) e2e v2 gather start"
rm -rf e2e_v2; mkdir -p e2e_v2
CA_JOBS=3 PYTHONDONTWRITEBYTECODE=1 taskset -c 16-18 bash /tmp/bot/tmp/wt_icap2/research/tools/auto/ca_fast_e2e.sh routes/gather_s4 /tmp/bot/runs/icap/e2e_v2/gather_s4 0.20
echo "$(date -u +%FT%TZ) e2e v2 done rc $?"; cat e2e_v2/gather_s4/summary.txt
