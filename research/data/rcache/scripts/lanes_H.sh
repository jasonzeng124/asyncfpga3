#!/bin/bash
# lanes_H.sh A|B -- checks on the newest HEAD (63b6bca298: kwin + boardtool's BITCFG landed) = /tmp/bot/tmp/rcache/wt4
WD=$SHARED/helpers/rcache; W4=/tmp/bot/tmp/rcache/wt4; export RCACHE_DIR=$WD/cache_land
neg_bq() {  # MODE SPEC TAG
  local W=/tmp/bot/tmp/rcache/$3; rm -rf "$W"; mkdir -p "$W" "/tmp/bot/tmp/rcache/tmp_$3"; git -C /tmp/bot/repo worktree prune
  ( cd $W4 && TMPDIR=/tmp/bot/tmp/rcache/tmp_$3 TC=$SHARED/research_tc/npnr_a18 BQ_FASM_REPORT=1 JOBS=1 research/tools/rcache/test_board_rebuild_negctl.sh "$1" "$2" "$W" ) > $WD/runs/$3.txt 2>&1 < /dev/null
}
case $1 in
  A) echo "$(date -u +%TZ) H_hit_gs86"; RJOBS=1 $WD/scripts/runreq.sh $W4 research/cluster/requests/gensuite_a.sh 86 H_hit_gs86 > /dev/null 2>&1 < /dev/null
     echo "$(date -u +%TZ) neg sdf dot2 s4"; neg_bq sdf research/data/tripfuse/board_cutall/dot2_s4.spec H_neg_sdf;;
  B) echo "$(date -u +%TZ) neg fasm dot2 s1"; neg_bq fasm research/data/tripfuse/board_cutall/dot2_s1.spec H_neg_fasm;;
esac
echo "$(date -u +%TZ) done"
