#!/usr/bin/env bash
# queue3.sh: after queue2: fork-only NEGs in S mode on mul_s1 (ng3: lap_cut_fp registers the wrong graph's fp in a fork;
# ng4: median_hop_inc off by one in a fork), one at a time (S uses ~2.3 cores), each compared with post's S run.
V=/tmp/bot/t273/v34; cd $V
until grep -q "QUEUE2 DONE" out/diff/queue2.log 2>/dev/null; do sleep 30; done
MUL=research/data/tripfuse/board_cutall/mul_example_s1.spec
for a in ng3 ng4; do
  scripts/run_arm.sh mul_s1 $MUL $a S
  python3 scripts/cmp.py S mul_s1 post $a --show 30 > out/diff/NEG_S_mul_s1_$a.txt 2>&1; tail -1 out/diff/NEG_S_mul_s1_$a.txt
done
echo QUEUE3 DONE
