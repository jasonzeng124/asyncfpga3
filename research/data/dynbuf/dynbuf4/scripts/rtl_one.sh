#!/bin/bash
# rtl_one.sh N K FORM FRONT ENV PB -- build38's zero-delay RTL check only (build38.sh cut after its "rtl:" line, as helper
# dynbuf3's rtlone.sh) on one routes_edn22 row's staged front, in the scan tree $WT (its build/frontend already set up
# for the row's form, as dynsta_route.sh's VAL block does); PB=1 exports WRAP38_PORTB=1. One line out:
# wave n kernel form front env pb rc verdict detail (rtl_scan.py's SCANOUT columns).
N=$1; K=$2; F=$3; FR=$4; ENV=$5; PB=$6
WT=${WT:?}; O=/tmp/bot/tmp/dynbuf4/rtlscan/edn22_${N}_pb$PB
unset WRAP38_PORTB DYN38_WIDE_ARGS
case "$ENV" in *WRAP38_PORTB=1*) export WRAP38_PORTB=1;; esac
[ "$PB" = 1 ] && export WRAP38_PORTB=1
rm -rf $O; mkdir -p $O
out=$(cd $WT && TC=$SHARED/research_tc/npnr_a21 TMPDIR=/tmp/bot/tmp/db4t timeout 900 bash research/tools/dyn38/build38_rtl.sh $SHARED/dyn38/$FR/$K $K $O/b 1 2>&1)
rc=$?
v=$(echo "$out" | grep -m1 -oE "VERDICT \S+|exp38 FAILED.*|wrap38 FAILED.*|RTL compile FAILED.*|RTL check FAILED.*" | cut -c1-120)
c=$(echo "$out" | grep -m1 -oE "collision=[0-9]+ wrong_array=[0-9]+")
printf '%s\t%s\t%s\t%s\t%s\t%s\t%s\trc=%s\t%s\t%s\n' edn22 "$N" "$K" "$F" "$FR" "$ENV" "$PB" "$rc" "${v:-none}" "${c:--}"
[ $rc = 0 ] && rm -rf $O || { mkdir -p $O.keep; cp $O/b/rtl/judge.txt $O.keep/ 2>/dev/null; echo "$out" | tail -20 > $O.keep/out.txt; rm -rf $O; }
