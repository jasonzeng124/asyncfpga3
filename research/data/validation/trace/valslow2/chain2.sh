#!/bin/bash
# chain2.sh -- replaces chain.sh (stopped 08:43 after it launched the ns_search rebuild): up to 2 rebuilds at once, all
# pinned (taskset by the caller) to the same 3 CPUs; each kernel's trace starts when its rebuild lands.
WD=$SHARED/helpers/valslow2; FR=$WD/farm/results; KS=$WD/wt/kernels
lg() { echo "$(date -u +%FT%TZ) $*" >> $WD/chain.log; }
landed() { [ $(grep -c " $1 s1 " $WD/rebuild.log 2>/dev/null) -ge $2 ]; }
lg chain2 start
$WD/keep/rebuild.sh u4 usqrt 1 & U=$!
until landed ns_search 2; do sleep 20; done; lg "rebuilt ns_search: $(grep ' ns_search s1 ' $WD/rebuild.log | tail -1 | cut -c1-90)"
$WD/keep/trace_one.sh x2 ns_search 1 $FR/val_edge_a1/8 $WD/vec/ns_search_c6.hex > $WD/tmp/tr_ns.out 2>&1 &
wait $U; lg "rebuilt usqrt: $(grep ' usqrt s1 ' $WD/rebuild.log | tail -1 | cut -c1-90)"
$WD/keep/rebuild.sh x2 crc32buf 1 & C=$!
$WD/keep/trace_one.sh u4 usqrt 1 $FR/val_edge_b2/50 $KS/usqrt/vec.hex > $WD/tmp/tr_us.out 2>&1
wait $C; lg "rebuilt crc32buf: $(grep ' crc32buf s1 ' $WD/rebuild.log | tail -1 | cut -c1-90)"
$WD/keep/rebuild.sh u4 crcu8 1 & C=$!
$WD/keep/trace_one.sh x2 crc32buf 1 $FR/val_edge_a2/15 $WD/vec/crc32buf_c8.hex > $WD/tmp/tr_crc32.out 2>&1
wait $C; lg "rebuilt crcu8: $(grep ' crcu8 s1 ' $WD/rebuild.log | tail -1 | cut -c1-90)"
$WD/keep/trace_one.sh u4 crcu8 1 $FR/val_edge_b1/26 $KS/crcu8/vec.hex > $WD/tmp/tr_crcu8.out 2>&1
lg "chain2 done"
