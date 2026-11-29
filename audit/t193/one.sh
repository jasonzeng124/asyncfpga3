#!/usr/bin/env bash
# T193 GLS of item 37's route (own build, /tmp/bot/t193_out), research GLS host at the build's commit, own oracle
# (t189/oracle_xorshift.py) + latency slope. usage: ONE="TAG FIELD [chain rest cellx scat]" VSET=xor19|lc one.sh
# env: REGION, BAND_CELL_SPEC as audit/t186/cluster/gate_mem.sh.
set -u
A=/tmp/bot/repo/audit; K=xorshift; T=${K}_bench_gen; VS=${VSET:-xor19}; H=t193_$VS; L=$A/t193/gls.log
export RWT=/tmp/bot/wt-t193; O=/tmp/bot/t193_out; G=/tmp/bot/t65; HH=${H}_${ONE%% *}
mkdir -p $G/$HH; rm -f $G/$HH/*; cp $O/$T.sdf $O/$T.fasm $O/$T.bit $O/${T}_routed.json $G/$HH/
case $VS in xor19) V=$RWT/research/data/eventgraph/gate/xor19.hex;; lc) V=$A/t193/lc_pow2.hex;; esac
echo "T193 GLS $VS $ONE $(date -u)" >> $L
cd /tmp/bot; export PS_MON_GEN=$A/t104/mon_both1.py
one() { local TG=$1 FLD=$2 C=${3:-0.21} RR=${4:-0.288} X=${5:-1} SC=${6:-0.126}
  HWD=$HH GLS_SDF_FIELD=$FLD VECF=$V BAND_CHAIN=$C BAND_REST=$RR BAND_CELLX=$X SCAT=$SC TBATCH=1000000 timeout 20000 bash $A/t186/cluster/gate_mem.sh $K $TG
  python3 $A/t189/oracle_xorshift.py $V $G/${HH}_$TG.log 2 12.0 > $A/t193/${HH}_${TG}_oracle.txt 2>&1
  echo "$VS $TG: $(grep agreement $A/t193/${HH}_${TG}_oracle.txt); $(grep 'latency slope' $A/t193/${HH}_${TG}_oracle.txt); hang $(grep -c HANG $G/${HH}_$TG.log); runts $(grep -c 'STEERMON VIOLATION' $G/${HH}_$TG.log); min steer $(grep STEERMON $G/${HH}_$TG.log | grep -v VIOLATION | sed 's/.*udut.\(ucond_br[0-9]*\).*min_rise_margin_ps=\([0-9-]*\).*/\2 \1/' | sort -n | head -1); latch viol $(grep LATCHMON $G/${HH}_$TG.log | grep -cE 'violations=[1-9]')" >> $L
  rm -rf $G/work_${HH}_$TG/*.json $G/work_${HH}_$TG/*.tsv; }
one $ONE
