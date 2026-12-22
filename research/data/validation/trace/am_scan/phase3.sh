#!/bin/bash
# phase3.sh -- the branchloop s3 rebuild (relaunched with TMPDIR on local /tmp) and the rule reruns on its final round.
cd /orcd/scratch/orcd/012/zjason/afpga/shared/helpers/amscan; export WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/amscan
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
echo PHASE3DONE $(date -u +%T)
