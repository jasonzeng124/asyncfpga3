#!/usr/bin/env bash
# T189 GLS of one board route (own build.sh output), research GLS host at the route's own commit, the board's own
# vectors (col18.hex, 17 calls, 2 runs), own oracle + latency slope. ONE="TAG FIELD [chain rest cellx scat]";
# env: HSUF (work-dir suffix), REGION, BAND_CELL_SPEC as audit/t186/cluster/gate_mem.sh.
set -u
NAME=$1; A=/tmp/bot/repo/audit; K=collatz; T=${K}_bench_gen; H=t199_$NAME${HSUF:-}; L=$A/t199/${NAME}_gls.log
export RWT=/tmp/bot/wt-t199-$NAME; O=/tmp/bot/t199_out/$NAME; G=/tmp/bot/t65
mkdir -p $G/$H; rm -f $G/$H/*; cp $O/$T.sdf $O/$T.fasm $O/$T.bit $O/${T}_routed.json $G/$H/
echo "T199 GLS $NAME $ONE $(date -u)" >> $L
cd /tmp/bot; export PS_MON_GEN=$A/t104/mon_both1.py; V=$RWT/research/data/eventgraph/gate/col18.hex
one() { local TG=$1 FLD=$2 C=${3:-0.21} RR=${4:-0.288} X=${5:-1} SC=${6:-0.126}
  HWD=$H GLS_SDF_FIELD=$FLD VECF=$V BAND_CHAIN=$C BAND_REST=$RR BAND_CELLX=$X SCAT=$SC TBATCH=1000000 timeout 20000 bash $A/t186/cluster/gate_mem.sh $K $TG
  python3 $A/t189/oracle_collatz.py $V $G/${H}_$TG.log 2 12.0 > $A/t199/${H}_${TG}_oracle.txt 2>&1
  echo "$TG: $(grep agreement $A/t199/${H}_${TG}_oracle.txt); $(grep 'latency slope' $A/t199/${H}_${TG}_oracle.txt); hang $(grep -c HANG $G/${H}_$TG.log); runts $(grep -c 'STEERMON VIOLATION' $G/${H}_$TG.log); min steer $(grep STEERMON $G/${H}_$TG.log | grep -v VIOLATION | sed 's/.*udut.\(ucond_br[0-9]*\).*min_rise_margin_ps=\([0-9-]*\).*/\2 \1/' | sort -n | head -1)" >> $L
  rm -rf $G/work_${H}_$TG/*.json $G/work_${H}_$TG/*.tsv; }
one $ONE
