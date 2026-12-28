#!/bin/bash
# cmp_run.sh VVPDIR GENDIR P M -- byte compare of one period's run: log, judge38 output, memory dump dir (no normalization:
# both runs are in the same build dir)
A=$1; G=$2; b=p$3_m$4
s="$b"
cmp -s $A/$b.log $G/$b.log && s="$s log=SAME($(wc -l < $A/$b.log)l,md5 $(md5sum < $A/$b.log | cut -c1-12))" || s="$s log=DIFF"
cmp -s $A/$b.judge $G/$b.judge && s="$s judge=SAME" || s="$s judge=DIFF"
if [ -d $A/mem_$b ] || [ -d $G/mem_$b ]; then diff -rq $A/mem_$b $G/mem_$b > /dev/null 2>&1 && s="$s mem=SAME($(ls $A/mem_$b | wc -l)f$(cat $A/mem_$b/* 2>/dev/null | md5sum | cut -c1-8 | sed 's/^/,md5 /'))" || s="$s mem=DIFF"; else s="$s mem=none-both"; fi
echo "$s | $(head -1 $A/$b.judge | cut -c1-140)"
