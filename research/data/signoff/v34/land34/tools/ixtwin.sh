#!/usr/bin/env bash
# ixtwin.sh TREE OUT CORNER -- signoff_size.py --no-size (rule()'s knobs) on digitdiv s1 (shipped, rcache) at CORNER: its Ix rows
set -uo pipefail
. /tmp/bot/tmp/l34/tools/so_env.sh
T=$1 O=$2 c=$3; rm -rf $O; mkdir -p $O
BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 \
  /usr/bin/time -o $O/time.txt -f "%e s wall %U+%S cpu" taskset -c 19-21 python3 $T/research/tools/signoff_size.py /tmp/bot/tmp/l34/ix/route/seed1 --corner $c --prefix bridge_i.udut. --out $O/rule --no-size > $O/log.txt 2>&1
echo "$(basename $O) rc $? $(head -1 $O/rule/verdict.tsv) | $(cat $O/time.txt)"
grep -P '\tIx\t' $O/rule/verdict.tsv | grep 'n24__' | cut -f1-4 ; grep -P '\tIx\t' $O/rule/verdict.tsv | grep -c 'FELL BACK'
