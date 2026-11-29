#!/usr/bin/env bash
# T198 GLS of one item-44 route (own build /tmp/bot/t198_out/K), research GLS host at 8333509189, the vector file the
# board used for K (item 44's board.log), own gcc oracle (t195/scalar_check.py on the GLS log) + latency slope on the
# kernel's trip count (t198/slope.py). usage: ONE="TAG FIELD chain rest cellx scat" [REGION / BAND_CELL_SPEC] one.sh K
set -u
K=$1; A=/tmp/bot/repo/audit; T=${K}_bench_gen; L=$A/t198/${K}_gls.log
export RWT=/tmp/bot/wt-t198-$K; O=/tmp/bot/t198_out/$K; G=/tmp/bot/t65; HH=t198_${K}_${ONE%% *}
BL=/tmp/bot/t195/res/results/2026-11-29-item44-suite-v10/kernels/$K/board.log
V=$RWT/$(grep -o 'xsdb_bench_vec: bit [^ ]* vec [^ ]*' $BL | awk '{print $5}')
mkdir -p $G/$HH; rm -f $G/$HH/*; cp $O/$T.sdf $O/$T.fasm $O/$T.bit $O/${T}_routed.json $G/$HH/
echo "T198 GLS $K $ONE vec $V $(date -u)" >> $L
cd /tmp/bot; export PS_MON_GEN=$A/t104/mon_both1.py
one() { local TG=$1 FLD=$2 C=${3:-0.21} RR=${4:-0.288} X=${5:-1} SC=${6:-0.126}
  HWD=$HH GLS_SDF_FIELD=$FLD VECF=$V BAND_CHAIN=$C BAND_REST=$RR BAND_CELLX=$X SCAT=$SC TBATCH=1000000 timeout 20000 bash $A/t186/cluster/gate_mem.sh $K $TG
  s=$RWT/kernels/$K/$K.c
  python3 $A/t195/scalar_check.py $K $s /tmp/bot/t195/stub $G/${HH}_$TG.log /tmp/bot/t198/w_${K}_$TG > $A/t198/${HH}_${TG}_oracle.txt 2>&1
  echo "$TG: $(tail -1 $A/t198/${HH}_${TG}_oracle.txt | sed 's/.*own C oracle/own C oracle/'); $(python3 $A/t198/slope.py $K $G/${HH}_$TG.log); runts $(grep -c 'STEERMON VIOLATION' $G/${HH}_$TG.log); min steer $(grep STEERMON $G/${HH}_$TG.log | grep -v VIOLATION | sed 's/.*udut.\(ucond_br[0-9]*\).*min_rise_margin_ps=\([0-9-]*\).*/\2 \1/' | sort -n | head -1)" >> $L
  rm -rf $G/work_${HH}_$TG/*.json $G/work_${HH}_$TG/*.tsv; }
one $ONE
