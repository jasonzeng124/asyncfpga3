#!/bin/bash
# pair.sh SEED -- fold64 seed SEED built at the farm path (cpu 21) and the local runner's path (cpu 25), each then gls_at.sh
S=$1; WD=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/dynroute
( $WD/scripts/build_at.sh A_farmpath_s$S /tmp/task/runs/jd/runs/dyn38/fold64_s$S $S 21 > $WD/out/A$S.nohup 2>&1; \
  $WD/scripts/gls_at.sh A_farmpath_s$S /tmp/task/runs/jd/runs/dyn38/fold64_s$S 21 > $WD/out/A$S.gls.nohup 2>&1 ) &
( mkdir -p /tmp/bot/dyn/u4b_fold64_s$S; $WD/scripts/build_at.sh B_localpath_s$S /tmp/bot/dyn/u4b_fold64_s$S/runs/dyn38/fold64_s$S $S 25 > $WD/out/B$S.nohup 2>&1; \
  $WD/scripts/gls_at.sh B_localpath_s$S /tmp/bot/dyn/u4b_fold64_s$S/runs/dyn38/fold64_s$S 25 > $WD/out/B$S.gls.nohup 2>&1 ) &
wait
