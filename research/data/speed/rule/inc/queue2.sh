#!/bin/bash
# queue2.sh -- rule_inc's local checks after the usqrt 0.31 chain (PID given) ends; 2 cores
K=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_inc/keep
while kill -0 $1 2>/dev/null; do sleep 5; done
$K/nc_chain.sh /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_inc/nc1tree usqrt 0.31 r1 r2 r3 r4 &
$K/nc_chain.sh /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_inc/nc2tree usqrt 0.31 r1 r2 r3 r4 &
wait
# horner x8: fill from r3's base run, then r4's base run with every carried table recomputed and compared
I=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_inc/runs/sc/horner_031; rm -rf $I; mkdir -p $I
CA_INC_STOP=1 $K/inc_run.sh /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_inc/wt2 /tmp/bot/speed/rule/rounds/horner/r3 0.31 /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_inc/runs/sc/horner_r3 $I
CA_INC_SELFCHECK=1 CA_INC_STOP=1 $K/inc_run.sh /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_inc/wt2 /tmp/bot/speed/rule/rounds/horner/r4 0.31 /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_inc/runs/sc/horner_r4 $I
echo "horner selfcheck r3->r4: rc $? $(tail -1 /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/rule_inc/runs/sc/horner_r4/stdout_0.31.txt | cut -c1-150) | $(cat $I/*.stats.txt | tr '\n' ';')"
$K/cmp_chain.sh usqrt 0.20 r1 r2 r3 r4
$K/ke_chain.sh usqrt r1 r2 r3 r4
wait
$K/cmp_chain.sh fibcall 0.31 +r1 r3
echo QUEUE2 DONE $(date -u +%H:%M)
