#!/usr/bin/env bash
# ixtwin_tests.sh -- part 9's route tests: test_ixtwin.py on digitdiv s1 (and prime s1) at SLOW and FAST: parts 1-8 (wt_l34f),
# 1-9 (wt_l34g), 1-9 --neg; rule()'s knobs; route dirs under /tmp/bot/tmp/l34/ix*/route
set -uo pipefail
. /tmp/bot/tmp/l34/tools/so_env.sh
export BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1
O=/tmp/bot/tmp/l34/ixt; T=/tmp/bot/tmp/l34/tools/test_ixtwin.py
for job in "$@"; do IFS=: read k c arm <<<"$job"
  case $arm in s8) W=/tmp/bot/tmp/wt_l34f; g=;; s9) W=/tmp/bot/tmp/wt_l34g; g=;; s9neg) W=/tmp/bot/tmp/wt_l34g; g=--neg;; esac
  RD=/tmp/bot/tmp/l34/ix_$k/route/seed1; d=$O/${k}_${c}_$arm; rm -rf $d; mkdir -p $d
  /usr/bin/time -o $d/time.txt -f "%e s wall %U+%S cpu" taskset -c 19-21 python3 $T $W $RD $c $d $g > $d/out.txt 2> $d/err.txt
  echo "$k $c $arm rc $?: $(tail -1 $d/out.txt | cut -c1-230) | $(cat $d/time.txt)"
done
