#!/usr/bin/env bash
# T231: own GLS of an npnr A/B route rebuilt by the audit's own tc/a6 build (NAME = own build), measured band, the
# suite vectors (research/data/suite/vec/K.hex at npnr 8140883c8b), monitors t205/mon_all.py.
set -u
NAME=$1; K=$2; TG=meas; A=/tmp/bot/repo/audit; T=${K}_bench_gen; O=/tmp/bot/t205_out/$NAME
source $A/t186/cluster/env.sh
export RWT=/tmp/bot/t205_bld/$NAME; HH=t205_$NAME
mkdir -p $G/$HH; cp -n $O/$T.sdf $O/$T.fasm $O/$T.bit $O/${T}_routed.json $G/$HH/ 2>/dev/null
cp $RWT/cells/build/hw/$T/${K}_kernel_bench.v $G/$HH/ 2>/dev/null
export PS_MON_GEN=$A/t205/mon_all.py
HWD=$HH GLS_SDF_FIELD=band VECF=/tmp/bot/wt-t205-8140883c8b/research/data/suite/vec/$K.hex BAND_CHAIN=0.2305 BAND_REST=0.2305 \
  BAND_CELL_SPEC=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.2305,RAMB18E1_RAMB18E1=0.2305 SCAT=0 REGION=0 TBATCH=4000000 \
  timeout 9000 bash $A/t186/cluster/gate_mem.sh $K $TG
echo DONE > $A/t231/gls_$NAME.done
