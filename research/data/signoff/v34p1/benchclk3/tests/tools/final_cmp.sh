#!/bin/bash
# final_cmp.sh -- HEAD vs patched bench_sta on the 14 rebuilt routes at SLOW_MAX, then worst / min where built (benchclk3)
B=/tmp/bot/tmp/bc3; R="x8_twoloops_s1 x8_twoloops_s2 x8_twoloops_s3 x8_varshift_s1 x8_quadrec_s4 x4_xorshift_s2 x4_fold64_s2 x2_test_memory_12_s3 x2_binary_search_s1 x2_crc32buf_s1 x2_prime_s1 p8_collatz64_s3 p8_sqrtsub_s1 u4_fibcall_s1"
: > $B/sta/final_smax.tsv
for n in $R; do CPU=16 timeout 900 $B/tools/cmp_route.sh $n smax >> $B/sta/final_smax.tsv; done
echo "smax done $(date -u +%FT%TZ)" >> $B/sta/final_cmp.log
# wait for build_more (PID given) before the other corners
while kill -0 $1 2>/dev/null; do sleep 20; done
: > $B/sta/final_corners.tsv
for n in $R; do for c in worst min; do [ -e $B/sta/$n/$c/netlist_baked.v ] && CPU=16 timeout 900 $B/tools/cmp_route.sh $n $c >> $B/sta/final_corners.tsv; done; done
echo "corners done $(date -u +%FT%TZ)" >> $B/sta/final_cmp.log
