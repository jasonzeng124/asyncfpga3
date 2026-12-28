#!/usr/bin/env bash
. /tmp/bot/tmp/ss/tools/so_env.sh
T=/tmp/bot/tmp/wt_sosize/research/data/signoff/sosize/tests/test_target.sh
HW=/tmp/bot/tmp/ss/bq/hw/bq_lfsrfind_1; ST=/tmp/bot/tmp/wt_sosize/research/data/tripfuse/board_cutall/lfsrfind_s1_start.vh
RD=/tmp/bot/tmp/ss/before/lfsr_s1/seed1; KEY="A'm bridge_i.udut.umux1"
for arm in patched neg head; do
  ck=/tmp/bot/tmp/wt_sosize; [ $arm = head ] && ck=/tmp/bot/tmp/ss/bq/wt/ss
  rm -rf /tmp/bot/tmp/ss/t1/$arm
  /usr/bin/time -f "$arm %e s wall %U+%S cpu" bash $T $arm $ck $HW lfsrfind $ST $RD "$KEY" /tmp/bot/tmp/ss/t1/$arm
done
