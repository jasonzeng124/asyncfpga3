#!/bin/bash
# lanes_L.sh -- after L_base_gs86 + L_fill_gs86: two lanes of one core each on the landed tree (wt3 = HEAD + cache; wtb3 = HEAD)
WD=$SHARED/helpers/rcache; W3=/tmp/bot/tmp/rcache/wt3; WB=/tmp/bot/tmp/rcache/wtb3; export RCACHE_DIR=$WD/cache_land
until [ -s $WD/runs/L_fill_gs86/time.txt ] && [ -s $WD/runs/L_base_gs86/time.txt ]; do sleep 20; done
NPA=$SHARED/research_tc/npnr_a18
neg_bq() {  # MODE SPEC TAG
  local W=/tmp/bot/tmp/rcache/$3; rm -rf "$W"; mkdir -p "$W" "/tmp/bot/tmp/rcache/tmp_$3"; git -C /tmp/bot/repo worktree prune
  ( cd $W3 && TMPDIR=/tmp/bot/tmp/rcache/tmp_$3 TC=$NPA BQ_FASM_REPORT=1 JOBS=1 research/tools/rcache/test_board_rebuild_negctl.sh "$1" "$2" "$W" ) > $WD/runs/$3.txt 2>&1 < /dev/null
}
neg_dg() {  # MODE TAG
  local W=/tmp/bot/tmp/rcache/$2; rm -rf "$W"; mkdir -p "$W" "/tmp/bot/tmp/rcache/tmp_$2"
  ( cd $W3 && TMPDIR=/tmp/bot/tmp/rcache/tmp_$2 DG_J=1 JOBS=1 research/tools/rcache/test_dg_negctl.sh "$1" a 136 "$W" ) > $WD/runs/$2.txt 2>&1 < /dev/null
}
lane1() {
  echo "$(date -u +%TZ) lane1 L_hit_gs86"; RJOBS=1 $WD/scripts/runreq.sh $W3 research/cluster/requests/gensuite_a.sh 86 L_hit_gs86 > /dev/null 2>&1 < /dev/null
  echo "$(date -u +%TZ) lane1 neg sdf dot2"; neg_bq sdf research/data/tripfuse/board_cutall/dot2_s4.spec L_neg_sdf
  echo "$(date -u +%TZ) lane1 neg flip dot2"; neg_bq flip research/data/tripfuse/board_cutall/dot2_s4.spec L_neg_flip
  echo "$(date -u +%TZ) lane1 done"
}
lane2() {
  echo "$(date -u +%TZ) lane2 L_base_dg136"; RJOBS=1 $WD/scripts/runtask.sh $WB research/cluster/requests/gendyn_a2.sh 136 L_base_dg136 > /dev/null 2>&1 < /dev/null
  echo "$(date -u +%TZ) lane2 L_fill_dg136"; RJOBS=1 $WD/scripts/runreq.sh $W3 research/cluster/requests/gendyn_a2.sh 136 L_fill_dg136 > /dev/null 2>&1 < /dev/null
  echo "$(date -u +%TZ) lane2 L_hit_dg136"; RJOBS=1 $WD/scripts/runreq.sh $W3 research/cluster/requests/gendyn_a2.sh 136 L_hit_dg136 > /dev/null 2>&1 < /dev/null
  echo "$(date -u +%TZ) lane2 negdg route"; neg_dg route L_negdg_route
  echo "$(date -u +%TZ) lane2 negdg flip"; neg_dg flip L_negdg_flip
  echo "$(date -u +%TZ) lane2 fill if_convert s1 (board_rebuild)"; BQ_FASM_REPORT=1 RJOBS=1 $WD/scripts/runbq.sh $W3/research/data/tripfuse/board_cutall/if_convert_s1.spec L_fill_ifc > /dev/null 2>&1 < /dev/null
  echo "$(date -u +%TZ) lane2 neg fasm if_convert"; neg_bq fasm research/data/tripfuse/board_cutall/if_convert_s1.spec L_neg_fasm
  echo "$(date -u +%TZ) lane2 done"
}
lane1 > $WD/runs/lanes_L_1.log 2>&1 &
lane2 > $WD/runs/lanes_L_2.log 2>&1 &
wait
echo "$(date -u +%TZ) all lanes done" >> $WD/runs/lanes_L_1.log
