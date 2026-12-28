#!/bin/bash
# lane_fasm.sh -- one core: fill if_convert s1 (real FASM 49e5b04d) on the landed tree, then the fasm NEG on its entry
WD=$SHARED/helpers/rcache; W3=/tmp/bot/tmp/rcache/wt3; export RCACHE_DIR=$WD/cache_land
echo "$(date -u +%TZ) fill if_convert s1"; BQ_FASM_REPORT=1 RJOBS=1 $WD/scripts/runbq.sh $W3/research/data/tripfuse/board_cutall/if_convert_s1.spec L_fill_ifc > /dev/null 2>&1 < /dev/null
cat $WD/runs/L_fill_ifc/time.txt; tail -2 $WD/runs/L_fill_ifc/rebuild.txt
echo "$(date -u +%TZ) neg fasm"; W=/tmp/bot/tmp/rcache/L_neg_fasm; rm -rf "$W"; mkdir -p "$W" /tmp/bot/tmp/rcache/tmp_L_neg_fasm
( cd $W3 && TMPDIR=/tmp/bot/tmp/rcache/tmp_L_neg_fasm TC=$SHARED/research_tc/npnr_a18 BQ_FASM_REPORT=1 JOBS=1 research/tools/rcache/test_board_rebuild_negctl.sh fasm research/data/tripfuse/board_cutall/if_convert_s1.spec "$W" ) > $WD/runs/L_neg_fasm.txt 2>&1 < /dev/null
echo "$(date -u +%TZ) done"
