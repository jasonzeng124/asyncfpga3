#!/usr/bin/env bash
# retime.sh ROUTE_SDIR -- one dynbuf route re-timed with helper sta's FINAL static method (keep 02:22Z: xray_delay.py
# 97f8914d with XRAY_DB_ORDER=1 and the registered-DSP arcs (XRAY_DSP_REG default), dyn_sta.py 01edd4e9 with --netlist:
# DSP setups at max) = the dynsta_a21 request's sta_meas / sta_smax / sta_rule. Re-sanitizes from the kept routed JSON
# and nextpnr SDF (route_arm.sh deleted san.sdf). Writes SDIR/gls/retime.tsv: sta_meas_new sta_smax_new sta_rule_new untimed.
set -uo pipefail
B=$1; G=$B/gls; T=$(mktemp -d /tmp/bot/tmp/dynbuf/rt.XXXX); N=/tmp/bot/tmp/dynbuf/sta_new
PX=$SHARED/research_tc/npnr_a18/openxc7-src/prjxray; R=/tmp/bot/tmp/dynbuf/wt
B0=$B; [ -s "$B/route/dynsil_top_routed.json.xz" ] || { echo "no routed json in $B"; exit 1; }
xz -dc "$B/route/dynsil_top_routed.json.xz" > $T/routed.json
PYTHONPATH=$PX python3 $R/research/tools/dynsil/sanitize_names.py $T/routed.json "$B/route/dynsil_top.sdf" $T/san_routed.json $T/san.sdf > $T/san.log 2>&1 || { echo "sanitize failed $B"; exit 1; }
PYTHONPATH=$PX XRAY_DB_ORDER=1 python3 $N/xray_delay.py --routed $T/san_routed.json --sdf $T/san.sdf --out $T/xray_sta.sdf > $T/xray.log 2>&1 || { echo "xray failed $B"; tail -2 $T/xray.log; exit 1; }
GC=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30
RC=CARRY4=0.482,SELMUX2_1=0.431,SLICE_FFX=1,RAMB18E1_RAMB18E1=1,DSP48E1_DSP48E1=0.31
python3 $N/dyn_sta.py $T/xray_sta.sdf --netlist $T/san_routed.json --band 0.2305 --cell $GC --paths 1 --census > $G/sta_meas_new.txt 2> $T/e1
python3 $N/dyn_sta.py $T/xray_sta.sdf --netlist $T/san_routed.json --band 1 --paths 1 > $G/sta_smax_new.txt 2> $T/e2
python3 $N/dyn_sta.py $T/xray_sta.sdf --netlist $T/san_routed.json --band 0.31 --cell $RC --setup-add RAMB18E1_RAMB18E1=400 --paths 1 > $G/sta_rule_new.txt 2> $T/e3
p() { grep -oP '(?<=period_ps )\S+' "$1" | head -1; }
unt=$(grep -oP '(?<=no arc after the fill\): ).*' $G/sta_meas_new.txt | tr ' ' ','); [ -n "$unt" ] || unt=-
printf '%s\t%s\t%s\t%s\n' "$(p $G/sta_meas_new.txt)" "$(p $G/sta_smax_new.txt)" "$(p $G/sta_rule_new.txt)" "$unt" | tee $G/retime.tsv
grep -h "ORDER rule\|registered DSP" $T/xray.log | head -2 > $G/retime_xray.txt
rm -rf $T
