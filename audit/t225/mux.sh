#!/usr/bin/env bash
# T225: item 53c route K (own rebuild v14a1_K) on vector file VEC at the measured band with the mux-join monitor
# (t225/mon_muxjoin.py) beside the usual ones: each umux*.uj0/uj1's select-vs-request margin, against formal A95's
# mux-select bounds (CollatzMux +4 ps in Lean; quadrec umux3.uj1 0.113 screen, -5 ps whole band, not in Lean).
set -u
K=$1; VEC=$2; NAME=v14a1_$K; TG=mux; A=/tmp/bot/repo/audit; T=${K}_bench_gen; O=/tmp/bot/t205_out/$NAME
source $A/t186/cluster/env.sh
export RWT=/tmp/bot/t205_bld/$NAME; HH=t205_$NAME
mkdir -p $G/$HH; cp -n $O/$T.sdf $O/$T.fasm $O/$T.bit $O/${T}_routed.json $G/$HH/ 2>/dev/null
cp $RWT/cells/build/hw/$T/${K}_kernel_bench.v $G/$HH/ 2>/dev/null
export PS_MON_GEN=$A/t225/mon_mux_all.py
HWD=$HH GLS_SDF_FIELD=band VECF=$VEC BAND_CHAIN=0.2305 BAND_REST=0.2305 \
  BAND_CELL_SPEC=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.2305,RAMB18E1_RAMB18E1=0.2305 SCAT=0 REGION=0 TBATCH=4000000 \
  timeout 9000 bash $A/t186/cluster/gate_mem.sh $K $TG
GL=$G/${HH}_$TG.log
{ echo "T225 mux $K $(date -u) vec $(basename $VEC)"; grep -E '^(BENCHSUMMARY)' $GL; echo "BENCHRES $(grep -c '^BENCHRES' $GL) HANG $(grep -c HANG $GL)";
  grep 'mon_muxjoin' $GL | head -2; grep 'MUXJMON VIOLATION' $GL | head -5;
  grep '^MUXJMON t=' $GL | awk '{k=$3; v[k]=$0} END{for (k in v) print v[k]}' | sort; } > $A/t225/mux_$K.txt
