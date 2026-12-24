#!/usr/bin/env bash
# the two v2 routes (lfsr_s1, mul_s1) from board_rebuild's routed-file cache (md5-checked), as phase 2's prep
. /tmp/bot/tmp/s3/env.sh
export BQ_RUNS=/tmp/bot/tmp/s3/bq BQ_LANE=s3q
R=/tmp/bot/tmp/wt_sov3
for x in "lfsr_s1 research/data/tripfuse/board_cutall/lfsrfind_s1.spec lfsrfind" "mul_s1 research/data/tripfuse/board_cutall/mul_example_s1.spec mul_example"; do
  set -- $x; n=$1; spec=$2; K=$3
  "$R/research/tools/suite/board_rebuild.sh" "$R/$spec" > /tmp/bot/tmp/s3/bq_$n.log 2>&1; echo "$n board_rebuild rc $?: $(tail -2 /tmp/bot/tmp/s3/bq_$n.log | tr '\n' ' ')"
  RD=/tmp/bot/tmp/s3/routes/$n/seed1/pnr; mkdir -p $RD
  H=$BQ_RUNS/hw/bq_${K}_1; X=$BQ_RUNS/r/bq_${K}_1
  ln -sfn $H/${K}_bench_gen_routed.json $RD/soak_routed.json; cp $X/xray.sdf $RD/soak_xray.sdf
  echo "$n sdf $(md5sum < $H/${K}_bench_gen.sdf | cut -c1-8) routed $(md5sum < $RD/soak_routed.json | cut -c1-8) xray $(md5sum < $RD/soak_xray.sdf | cut -c1-8) FAST_MAX $(grep -c FAST_MAX $RD/soak_xray.sdf)"
done
