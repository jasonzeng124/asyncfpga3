#!/bin/bash
# r2f_one.sh CPU TREE TAG ROUTE CORNER XRAY [WRAP] -- land341b: one signoff_size.py --no-size run with auto_size.sh rule()'s knobs
# (rev2fix's tools/run.sh), TREE's code, route /tmp/bot/tmp/l341b/routes/ROUTE/seed1, xray XRAY; WRAP = a rev2fix NEG wrapper
# (python3 WRAP TREE args...). Output /tmp/bot/tmp/l341b/r2f/TAG/ROUTE_CORNER/rule; one summary line on stdout.
CPU=$1 T=$2 TAG=$3 RT=$4 C=$5 X=$6 WRAP=${7:-}
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/l341b/tmp COLUMNS=1000 CA_BENCHCAP=1 CA_JOBS=1 PYTHONDONTWRITEBYTECODE=1
O=/tmp/bot/tmp/l341b/r2f/$TAG/${RT}_$C; rm -rf $O; mkdir -p $O; RD=/tmp/bot/tmp/l341b/routes/$RT/seed1
if [ -n "$WRAP" ]; then CMD=(python3 $WRAP $T); else CMD=(python3 $T/research/tools/signoff_size.py); fi
BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 \
  /usr/bin/time -o $O/time.txt -f "%e s wall %M KB" taskset -c $CPU "${CMD[@]}" $RD --corner $C --prefix bridge_i.udut. --xray $X --out $O/rule --no-size > $O/log.txt 2>&1
rc=$?
echo "$TAG $RT $C rc $rc | $(head -1 $O/rule/verdict.tsv 2>/dev/null | cut -c1-150) | $(grep -h 'neg4:\|neg_cut:' $O/log.txt | head -1) | $(cat $O/time.txt | tail -1)"
