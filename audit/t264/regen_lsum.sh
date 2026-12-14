#!/usr/bin/env bash
# T264: (re)write audit/t264/res/lsum_*.txt from the monitor logs (linkmon_sum.py, REGION-OUT = fed by a bdc_fused_* result)
L=/tmp/bot/lm; R=/tmp/bot/repo/audit/t264/res; T=/tmp/bot/repo/audit/t264
CB=/tmp/bot/runs_comp_collatz_s1/hw/su_collatz_1_0/collatz_kernel_bench.v; CE=/tmp/bot/repo/audit/t263/res/col18_own.exp
LB=/tmp/bot/runs_comp_lfsrfind_s2/hw; LE=/tmp/bot/so4/exp/lfsrfind.txt
IB=/tmp/bot/runs_comp_image_resize_s3/hw/su_image_resize_3_0/image_resize_kernel_bench.v; IE=/tmp/bot/so3/exp/image_resize.txt
SB=/tmp/bot/runs_comp_share_test_2_s3/hw/su_share_test_2_3_0/share_test_2_kernel_bench.v; SE=/tmp/bot/so3/exp/share_test_2.txt
one() { [ -s "$2/lm_$4.log" ] || return 0; python3 $T/linkmon_sum.py $2/lm_$4.log $3 $4 "$(tail -1 $2/bench_gate_$4.txt 2>/dev/null | cut -c1-160)" $5 > $R/lsum_$1_$4.txt; }
for c in max min worst; do
  one collatz_s1 $L/cole $CE $c $CB
  one collatz_ctl21 $L/ctl2e $CE $c $CB
  one lfsrfind_s2_x2 $L/lf2_x2e $LE $c $LB/su_lfsrfind_2_1/lfsrfind_kernel_bench.v
  one lfsrfind_s2_x4 $L/lf2_x4e $LE $c $LB/u4_lfsrfind_2_1/lfsrfind_kernel_bench.v
  one image_resize_s3 $L/ir3e $IE $c $IB
  one share_test_2_s3 $L/st2 $SE $c $SB
done
[ -s $L/ctl/lm_max.log ] && python3 $T/linkmon_sum.py $L/ctl/lm_max.log $CE max-CTL4 "-" $CB > $R/lsum_collatz_ctl4_max.txt
ls $R/lsum_*
