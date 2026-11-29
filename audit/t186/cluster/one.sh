#!/usr/bin/env bash
# T186 GLS of one item-47 route: own bits (build.sh), research-head GLS host, own vectors + own oracle
# (oracle_quadrec.py, from quadrec.c, = gcc 15/15), own steer/latch monitors, 5 corners (2 at a time).
set -u
HALF=$1; source $(dirname $0)/env.sh; A=$AUD; K=quadrec; T=${K}_bench_gen; H=t186_$HALF${HSUF:-}; L=$A/t186/cluster/${HALF}_gls.log
export RWT=$WTB/wt-t186-$HALF; O=$OUTB/$HALF
mkdir -p $G/$H; rm -f $G/$H/*; cp $O/$T.sdf $O/$T.fasm $O/$T.bit $G/$H/
cp $RWT/cells/build/hw/$T/${T}_routed.json $G/$H/
echo "T186 GLS $HALF $ONE $(date -u)" >> $L
cd $WTB; export PS_MON_GEN=$A/t104/mon_both1.py; V=$A/t186/vec_own.hex
one() { local TG=$1 FLD=$2 C=${3:-0.21} RR=${4:-0.288} X=${5:-1} SC=${6:-0.126}
  HWD=$H GLS_SDF_FIELD=$FLD VECF=$V BAND_CHAIN=$C BAND_REST=$RR BAND_CELLX=$X SCAT=$SC TBATCH=1000000 timeout 20000 bash $A/t186/cluster/gate_mem.sh $K $TG
  python3 $A/t186/oracle_quadrec.py check $V $G/${H}_$TG.log 2 > $A/t186/cluster/${H}_${TG}_oracle.txt 2>&1
  echo "$TG: $(grep agreement $A/t186/cluster/${H}_${TG}_oracle.txt); hang $(grep -c HANG $G/${H}_$TG.log); sum latmax cycles $(grep -o 'latmax=[0-9]*' $G/${H}_$TG.log | awk -F= '{s+=$2} END{print s}'); runts $(grep -c 'STEERMON VIOLATION' $G/${H}_$TG.log); min steer $(grep STEERMON $G/${H}_$TG.log | grep -v VIOLATION | sed 's/.*udut.\(ucond_br[0-9]*\).*min_rise_margin_ps=\([0-9-]*\).*/\2 \1/' | sort -n | head -1); latch viol $(grep LATCHMON $G/${H}_$TG.log | grep -cE 'violations=[1-9]')" >> $L
  rm -rf $G/work_${H}_$TG/*.json $G/work_${H}_$TG/*.tsv; }
one $ONE
