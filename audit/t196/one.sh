#!/usr/bin/env bash
# T196 GLS of item 46's halves (own builds /tmp/bot/t196_out/NAME), research GLS host at the build's commit, T182's own
# vectors (3 calls, 512-word arrays) and own oracle (t182/vec_oracle.py), steer / latch monitors; ucond_br14 reported.
# usage: ONE="TAG FIELD chain rest cellx scat" [REGION=.. BAND_CELL_SPEC=..] one.sh NAME
set -u
NAME=$1; A=/tmp/bot/repo/audit; K=test_flatten_array; T=${K}_bench_gen; H=t196_$NAME; L=$A/t196/${NAME}_gls.log
export RWT=/tmp/bot/wt-t196-$NAME; O=/tmp/bot/t196_out/$NAME; G=/tmp/bot/t65; HH=${H}_${ONE%% *}
mkdir -p $G/$HH; rm -f $G/$HH/*; cp $O/$T.sdf $O/$T.fasm $O/$T.bit $O/${T}_routed.json $G/$HH/
V=$A/t182/vec_own.hex; echo "T196 GLS $NAME $ONE $(date -u)" >> $L
cd /tmp/bot; export PS_MON_GEN=$A/t104/mon_both1.py
one() { local TG=$1 FLD=$2 C=${3:-0.21} RR=${4:-0.288} X=${5:-1} SC=${6:-0.126}
  HWD=$HH GLS_SDF_FIELD=$FLD VECF=$V BAND_CHAIN=$C BAND_REST=$RR BAND_CELLX=$X SCAT=$SC TBATCH=4000000 timeout 30000 bash $A/t186/cluster/gate_mem.sh $K $TG
  python3 $A/t182/vec_oracle.py check $V $G/${HH}_$TG.log > $A/t196/${HH}_${TG}_oracle.txt 2>&1
  echo "$TG: $(grep agreement $A/t196/${HH}_${TG}_oracle.txt); hang $(grep -c HANG $G/${HH}_$TG.log); runts $(grep -c 'STEERMON VIOLATION' $G/${HH}_$TG.log); min steer $(grep STEERMON $G/${HH}_$TG.log | grep -v VIOLATION | sed 's/.*udut.\(ucond_br[0-9]*\).*min_rise_margin_ps=\([0-9-]*\).*/\2 \1/' | sort -n | head -1); br14 $(grep STEERMON $G/${HH}_$TG.log | grep 'ucond_br14\b' | sed 's/.*min_rise_margin_ps=\([0-9-]*\).*/\1/' | sort -n | head -1); latch viol $(grep LATCHMON $G/${HH}_$TG.log | grep -cE 'violations=[1-9]')" >> $L
  rm -rf $G/work_${HH}_$TG/*.json $G/work_${HH}_$TG/*.tsv; }
one $ONE
