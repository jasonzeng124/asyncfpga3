#!/usr/bin/env bash
# T209: GLS of an own rebuild with LUT-output width monitors (MON_BELS) + steer / latch monitors; explicit vector file.
# usage: MON_BELS=... one_nw.sh NAME K TAG FIELD VECFILE [chain rest cellspec]
set -u
NAME=$1; K=$2; TG=$3; FLD=$4; V=$5; C=${6:-0.2305}; RR=${7:-0.2305}; CS=${8:-CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.2305,RAMB18E1_RAMB18E1=0.2305}
A=/tmp/bot/repo/audit; T=${K}_bench_gen; O=/tmp/bot/t205_out/$NAME
source $A/t186/cluster/env.sh
export RWT=/tmp/bot/t205_bld/$NAME; HH=t205_$NAME
mkdir -p $G/$HH; cp -n $O/$T.sdf $O/$T.fasm $O/$T.bit $O/${T}_routed.json $G/$HH/ 2>/dev/null
export PS_MON_GEN=$A/t205/mon_all_nw.py
HWD=$HH GLS_SDF_FIELD=$FLD VECF=$V BAND_CHAIN=$C BAND_REST=$RR BAND_CELL_SPEC=$CS SCAT=0 REGION=0 TBATCH=4000000 \
  timeout 30000 bash $A/t186/cluster/gate_mem.sh $K $TG
