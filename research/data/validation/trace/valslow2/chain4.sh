#!/bin/bash
# chain4.sh -- after the third try of the ffm crc32buf rebuild (keep/rebuild_ffm.sh; the first two hit the scratch file
# quota at checkout): trace its ship route on call 8, as the v30 ship rung was traced (gls/crc32buf_s1_ship).
WD=$SHARED/helpers/valslow2
lg() { echo "$(date -u +%FT%TZ) $*" >> $WD/chain.log; }
until [ "$(grep -c ' crc32buf s1 ' $WD/rebuild_ffm.log)" -ge 3 ]; do sleep 30; done
H=$WD/bqf/crc32buf_s1/hw/bq_crc32buf_1
if [ -s $H/crc32buf_bench_gen_routed.json ] && [ -s $H/crc32buf_bench_gen.sdf ]; then
  lg "chain4: tracing the ffm crc32buf route ($(tail -1 $WD/rebuild_ffm.log | cut -c1-110))"
  $WD/keep/trace_hw.sh crc32buf $H $WD/vec/crc32buf_c8.hex crc32buf_s1_ffmship
  lg "chain4: done $(tail -1 $WD/trace.log | cut -c1-150)"
else
  lg "chain4: no route in $H ($(tail -1 $WD/rebuild_ffm.log | cut -c1-150))"
fi
