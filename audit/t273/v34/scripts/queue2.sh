#!/usr/bin/env bash
# queue2.sh: after drive_1 finishes (<= 4 procs at a time): harness NEGs (J, mul), a115_raw J diffs, then J+S on 4 more
# routes, then B mode on 2 routes.
V=/tmp/bot/t273/v34; cd $V
while pgrep -f "scripts/drive.sh J S mul_s1" > /dev/null; do sleep 20; done
MUL=research/data/tripfuse/board_cutall/mul_example_s1.spec
for a in ng1 ng2; do scripts/run_arm.sh mul_s1 $MUL $a J & done; wait
for a in ng1 ng2; do python3 scripts/cmp.py J mul_s1 post $a > out/diff/NEG_J_mul_s1_$a.txt 2>&1; tail -1 out/diff/NEG_J_mul_s1_$a.txt; done
# a115_raw: post vs qa (part 2 reversed), J mode, RAM routes
EDN=research/data/validation/specs/u4/edn_fir_s1.spec
scripts/run_arm.sh edn_s1 $EDN post J & scripts/run_arm.sh mul_s1 $MUL qa J & wait
for x in "tm12_s1:research/data/validation/specs/x2/test_memory_12_s1.spec" "sumi_s1:research/data/tripfuse/board_cutall/sumi3_mem_s1.spec" ; do
  scripts/run_arm.sh ${x%%:*} ${x#*:} qa J
done
scripts/run_arm.sh edn_s1 $EDN qa J
for r in mul_s1 tm12_s1 sumi_s1 edn_s1; do python3 scripts/cmp.py J $r post qa --show 40 > out/diff/A115_J_$r.txt 2>&1; tail -1 out/diff/A115_J_$r.txt; done
scripts/drive.sh "J S" "dd_s1:research/data/tripfuse/board_comprest/digitdiv_s1.spec" "xs_s1:research/data/tripfuse/board_cutall/xorshift_s1.spec" \
   "st2_s3:research/data/tripfuse/board_comp/share_test_2_s3.spec" "edn_s1:$EDN"
scripts/drive.sh "B" "mul_s1:$MUL" "prime_s1:research/data/validation/specs/x2/prime_s1.spec"
echo QUEUE2 DONE
