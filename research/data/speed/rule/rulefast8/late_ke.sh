#!/bin/bash
# late_ke.sh -- after keq (PID 1620289, knife-edge horner r4, v3 then v3+c) ends: copy its rows to keep/rows_ke_final.tsv
# and the horner row with times to keep/ke_horner_late.txt (written after REPORT.md's 04:30 deadline, if at all).
while kill -0 1620289 2>/dev/null; do sleep 20; done
cp /tmp/bot/rule_c/runs/rows_ke.tsv /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_c/keep/rows_ke_final.tsv
{ echo "knife-edge horner r4 (ke_cmp.sh, v3 then v3+c, CA_JOBS=2), finished $(date -u +%FT%TZ):"; grep "^horner" /tmp/bot/rule_c/runs/rows_ke.tsv || echo "no horner row (see /tmp/bot/rule_c/runs/ke_horner_r4)"; cat /tmp/bot/rule_c/runs/ke_horner_r4/ke_base.time /tmp/bot/rule_c/runs/ke_horner_r4/ke_new.time; } > /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_c/keep/ke_horner_late.txt 2>&1
