#!/usr/bin/env bash
# T219 follow-up (board item 54's failure mode): own GLS of step L (default 2) at the measured band on 4 calls
# (27, 1, 2, 4; NRUNS 2 per call as the board's harness), TBATCH 30 us so a hung call prints its BENCHRES (completed=)
# and the bench resets before the next call, as the board's harness does. Same host / monitors / band as one.sh.
set -u
L=${1:-2}; NAME=mg_$L; K=collatz; TG=fm1; A=/tmp/bot/repo/audit; T=${K}_bench_gen; O=/tmp/bot/t205_out/$NAME
source $A/t186/cluster/env.sh
export RWT=/tmp/bot/t205_bld/$NAME; HH=t205_$NAME
mkdir -p $G/$HH; cp -n $O/$T.sdf $O/$T.fasm $O/$T.bit $O/${T}_routed.json $G/$HH/ 2>/dev/null
cp $RWT/cells/build/hw/$T/${K}_kernel_bench.v $G/$HH/ 2>/dev/null
export PS_MON_GEN=$A/t205/mon_all.py
HWD=$HH GLS_SDF_FIELD=band VECF=$A/t219/fm9.hex NRUNS=1 BAND_CHAIN=0.2305 BAND_REST=0.2305 \
  BAND_CELL_SPEC=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.2305,RAMB18E1_RAMB18E1=0.2305 SCAT=0 REGION=0 TBATCH=30000 \
  timeout 7200 bash $A/t219/gate_mem_n.sh $K $TG
GL=$G/${HH}_$TG.log
{ echo "T219 fm1 (NRUNS 1, col18 calls 0-8) step $L $(date -u)"; grep -E '^(BENCHRES|BENCHSUMMARY)' $GL | cut -c1-330; grep 'STEERMON VIOLATION' $GL; } >> $A/t219/fm1_$L.txt
