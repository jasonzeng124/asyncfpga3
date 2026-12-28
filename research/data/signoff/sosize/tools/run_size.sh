#!/usr/bin/env bash
# run_size.sh ROUTEDIR OUTDIR CORNER [extra args] -- the patched sizer (signoff_size.py) at one corner, timed, as rule() runs it
set -uo pipefail
. /tmp/bot/tmp/ss/tools/so_env.sh
R=/tmp/bot/tmp/wt_sosize; d=$1; o=$2; c=$3; shift 3
mkdir -p "$o"
CA_FAST=1 /usr/bin/time -o "$o/time_$c.txt" -f "%e s wall %U+%S cpu %M KB" python3 "$R/research/tools/signoff_size.py" "$d" \
  --corner "$c" --prefix bridge_i.udut. --out "$o/rule_$c" "$@" > "$o/ca_$c.txt" 2>&1; echo "rc $?" >> "$o/time_$c.txt"
