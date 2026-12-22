#!/bin/bash
# phase2.sh -- after the binary_search rerun (PID 1350111): the two small validation reruns, then the branchloop s3
# rebuild and the rule reruns on its final sizer round.  Sequential: 2 cores at most.
cd /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/amscan; export WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/amscan
while kill -0 1350111 2>/dev/null; do sleep 10; done
echo "binary_search done $(date -u +%T)"
keep/rerun_ca.sh test_memory_12_val_s1 /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/valslow/bq/test_memory_12_s1/sizer/bq_test_memory_12_1/r4 research/data/validation/specs/x2/test_memory_12_s1.spec
keep/rerun_ca.sh test_memory_18_val_s1 /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/valslow/bq/test_memory_18_s1/sizer/bq_test_memory_18_1/r3 research/data/validation/specs/x2/test_memory_18_s1.spec
echo "small reruns done $(date -u +%T)"
keep/rebuild_branchloop.sh > /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/amscan/bq/rebuild_driver.txt 2>&1
cat /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/amscan/bq/rebuild_driver.txt
S=$(md5sum < /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/amscan/bq/hw/bq_branchloop_3/branchloop_bench_gen.sdf 2>/dev/null | cut -c1-8)
if [ "$S" = f85c9d49 ]; then
  RD=$(ls -d /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/amscan/bq/sizer/bq_branchloop_3/r[0-9]* | sort -V | tail -1)
  echo "branchloop route MATCH (sdf $S); final round $RD $(date -u +%T)"
  keep/rerun_ca.sh branchloop_hl37_s3 $RD research/data/tripfuse/board_cutall/branchloop_s3.spec
else
  echo "branchloop sdf $S, not f85c9d49: NOT the shipped route, no rerun $(date -u +%T)"
fi
echo PHASE2DONE $(date -u +%T)
