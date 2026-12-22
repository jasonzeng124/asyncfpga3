#!/bin/bash
# queue3.sh -- horner x8 r5, base run only, CPU cold (empty CA_INC_DIR) vs warm (the file queue2's r4 run left), 1 core.
# Starts when the horner measurement has written r4 (then stops that chain: $1 = its bash PID) and queue2's r4 run is done.
K=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_inc/keep
until grep -q "horner r4" /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_inc/runs/chain_horner_031.log; do sleep 10; done
kill $1 2>/dev/null
until grep -q "horner selfcheck r3->r4" /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_inc/runs/queue2.log; do sleep 10; done
I=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_inc/runs/sc/horner_031; C=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_inc/runs/sc/horner_031_cold; rm -rf $C; mkdir -p $C
CA_INC_STOP=1 $K/inc_run.sh /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_inc/wt2 /tmp/bot/speed/rule/rounds/horner/r5 0.31 /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_inc/runs/sc/horner_r5_warm $I
echo "horner r5 warm: $(cat /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_inc/runs/sc/horner_r5_warm/time_0.31.txt) | $(tail -1 $I/*.stats.txt)"
CA_INC_STOP=1 $K/inc_run.sh /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_inc/wt2 /tmp/bot/speed/rule/rounds/horner/r5 0.31 /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_inc/runs/sc/horner_r5_cold $C
echo "horner r5 cold: $(cat /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_inc/runs/sc/horner_r5_cold/time_0.31.txt) | $(tail -1 $C/*.stats.txt)"
echo QUEUE3 DONE $(date -u +%H:%M)
