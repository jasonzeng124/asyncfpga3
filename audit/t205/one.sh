#!/usr/bin/env bash
# T205 GLS of an own rebuild (/tmp/bot/t205_out/NAME) on research's GLS host at the route's commit, the suite's own
# vector file for the kernel, steer / latch monitors + own RAM-clock width monitor (mon_ramclk.py).
# usage: one.sh NAME K TAG FIELD [chain rest cellspec scat region]
set -u
NAME=$1; K=$2; TG=$3; FLD=$4; C=${5:-0.2305}; RR=${6:-0.2305}; CS=${7:-CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.2305,RAMB18E1_RAMB18E1=0.2305}; SC=${8:-0}; RG=${9:-0}
A=/tmp/bot/repo/audit; T=${K}_bench_gen; O=/tmp/bot/t205_out/$NAME; L=$A/t205/${NAME}_gls.log
source $A/t186/cluster/env.sh
export RWT=/tmp/bot/t205_bld/$NAME; HH=t205_$NAME
mkdir -p $G/$HH; cp -n $O/$T.sdf $O/$T.fasm $O/$T.bit $O/${T}_routed.json $G/$HH/ 2>/dev/null
cp $RWT/cells/build/hw/$T/${K}_kernel_bench.v $G/$HH/ 2>/dev/null
V=$RWT/research/data/suite/vec/$K.hex; [ -f $RWT/kernels/$K/vec.hex ] && V=$RWT/kernels/$K/vec.hex; V=${VECO:-$V}   # VECO: explicit vector file (the private build copy has no kernels/)
[ -f "$V" ] || { echo "one.sh: no vector file $V"; exit 2; }
export PS_MON_GEN=$A/t205/mon_all.py
HWD=$HH GLS_SDF_FIELD=$FLD VECF=$V BAND_CHAIN=$C BAND_REST=$RR BAND_CELL_SPEC=$CS SCAT=$SC REGION=$RG TBATCH=4000000 \
  timeout 30000 bash $A/t186/cluster/gate_mem.sh $K $TG
GL=$G/${HH}_$TG.log
echo "T205 $NAME $TG $FLD chain $C rest $RR cells $CS scat $SC region $RG vec $(basename $V) $(date -u)" >> $L
echo "  BENCHRES $(grep -c '^BENCHRES' $GL) hang $(grep -c HANG $GL) steer viol $(grep -c 'STEERMON VIOLATION' $GL) latch viol $(grep LATCHMON $GL | grep -cE 'violations=[1-9]')" >> $L
echo "  min steer $(grep '^STEERMON' $GL | grep -v VIOLATION | sed 's/.*udut.\(ucond_br[0-9]*\).*min_rise_margin_ps=\([0-9-]*\).*/\2 \1/' | sort -n | head -3 | tr '\n' ';')" >> $L
grep '^RAMCLKMON' $GL | awk '{print $3,$4,$5,$6,$7,$8}' | sort | uniq | sort -t= -k3 | tail -100 > $A/t205/${NAME}_${TG}_ramclk.txt
echo "  ramclk: $(python3 -I - $A/t205/${NAME}_${TG}_ramclk.txt <<'PY'
import re,sys
last={}
for l in open(sys.argv[1]):
    w=l.split(); last[w[0]]=dict(x.split('=') for x in w[2:])
v=[d for d in last.values() if int(d['rises'])>1]
print("%d RAMs clocked; min high %d ps, min low %d ps, min period %d ps" % (len(v), min(int(d['min_high_ps']) for d in v), min(int(d['min_low_ps']) for d in v), min(int(d['min_period_ps']) for d in v)) if v else "no RAM clocked twice")
PY
)" >> $L
