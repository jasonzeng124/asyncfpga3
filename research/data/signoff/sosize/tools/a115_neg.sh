#!/usr/bin/env bash
# NEG of test_equal on the rebased tree: the sizer with VARIANT=a against the (b) verdict, lfsr_s1 fast
. /tmp/bot/tmp/ss/tools/so_env.sh
SR=/tmp/bot/tmp/wt_ss2; T=/tmp/bot/tmp/ss/a115; d=/tmp/bot/tmp/ss/before/lfsr_s1/seed1; o=$T/nega
mkdir -p $o
CA_FAST=1 /usr/bin/time -o $o/time_fast.txt -f "%e s wall %U+%S cpu" python3 $SR/research/data/signoff/sosize/tests/run_variant.py a $d --corner fast --prefix bridge_i.udut. --out $o/rule_fast --no-size > $o/ca_fast.txt 2>&1
python3 $SR/research/data/signoff/sosize/tests/test_equal.py $T/so_pat/lfsr_s1/fast.tsv $o/rule_fast | tail -1
