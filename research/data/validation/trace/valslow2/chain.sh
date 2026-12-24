#!/bin/bash
# chain.sh -- one rebuild at a time (nextpnr + the INPLACE sizer ~2 cores); each kernel's trace (1 vvp core) starts when its
# rebuild lands, beside the next rebuild. Order: ns_search, usqrt, crc32buf, crcu8 (all seed 1, the farm's edge rung).
WD=$SHARED/helpers/valslow2; FR=$WD/farm/results; KS=$WD/wt/kernels
lg() { echo "$(date -u +%FT%TZ) $*" >> $WD/chain.log; }
lg start
$WD/keep/rebuild.sh x2 ns_search 1; lg "rebuilt ns_search: $(tail -1 $WD/rebuild.log | cut -c1-80)"
nohup $WD/keep/trace_one.sh x2 ns_search 1 $FR/val_edge_a1/8 $WD/vec/ns_search_c6.hex > $WD/tmp/tr_ns.out 2>&1 &
$WD/keep/rebuild.sh u4 usqrt 1; lg "rebuilt usqrt: $(tail -1 $WD/rebuild.log | cut -c1-80)"
nohup $WD/keep/trace_one.sh u4 usqrt 1 $FR/val_edge_b2/50 $KS/usqrt/vec.hex > $WD/tmp/tr_us.out 2>&1 &
$WD/keep/rebuild.sh x2 crc32buf 1; lg "rebuilt crc32buf: $(tail -1 $WD/rebuild.log | cut -c1-80)"
nohup $WD/keep/trace_one.sh x2 crc32buf 1 $FR/val_edge_a2/15 $WD/vec/crc32buf_c8.hex > $WD/tmp/tr_crc32.out 2>&1 &
$WD/keep/rebuild.sh u4 crcu8 1; lg "rebuilt crcu8: $(tail -1 $WD/rebuild.log | cut -c1-80)"
nohup $WD/keep/trace_one.sh u4 crcu8 1 $FR/val_edge_b1/26 $KS/crcu8/vec.hex > $WD/tmp/tr_crcu8.out 2>&1 &
lg "rebuilds done"
