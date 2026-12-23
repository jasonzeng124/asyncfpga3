#!/bin/bash
S=/tmp/bot/tmp/genfast/scripts; R=/tmp/bot/tmp/genfast/wtb; T=/tmp/bot/tmp
$S/build_env.sh $R $T/kwin/hw/countloop_s1_d5 countloop_bench_gen countloop_s1_x4_d5
$S/build_env.sh $R $T/rcache/bq_hitbq_dot2_a/hw/bq_dot2_4 dot2_bench_gen dot2_s4_x2_ship
$S/build_env.sh $R $T/retime/bq_cn1/hw/bq_countnegative_1 countnegative_bench_gen countnegative_retime
$S/build_env.sh $R $T/prefetch/pilot/runs/hw/su_ns_search_1_0 ns_search_bench_gen ns_search_pilot
$S/build_env.sh $R $T/retime/bq_tm10/hw/bq_test_memory_10_1 test_memory_10_bench_gen test_memory_10_retime
