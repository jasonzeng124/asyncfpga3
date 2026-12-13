#!/usr/bin/env bash
# T262: finish fuzz_run.sh's phase 1 after its xargs stopped (an audit pkill hit one of its children, xargs exits 125):
# fuzz_resume.sh MISSING_JOBS -- the missing "K FXTAG ARM MODE" lines, then TF j1 for each new TF pass, NEG for every 3rd.
T=$(dirname $(readlink -f $0)); W=${W:-/tmp/bot/t262}; P=${P:-8}
xargs -P $P -L1 bash $T/run1.sh < $1 > /dev/null 2>&1
awk '$3 == "TF" {print $1, $2}' $1 | sort -u > $W/resume_tf.txt
grep -E "^tf[0-9]+ .* TF plain \| OWN-OK" $W/results.txt | awk '{print $1, $2}' | sort -u | comm -12 - $W/resume_tf.txt > $W/resume_ok.txt
awk '{print $1, $2, "TF j1"} NR % 3 == 0 {print $1, $2, "NEG plain"}' $W/resume_ok.txt | xargs -P $P -L1 bash $T/run1.sh > /dev/null 2>&1
echo RESUMEDONE >> $W/results.txt
