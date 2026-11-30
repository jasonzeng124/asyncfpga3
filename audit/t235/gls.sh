#!/usr/bin/env bash
# T235: own GLS of an item-56 two-port route (own rebuild tp_K at c03277d87a) at the measured band, with research's
# staged port-B GLS patch (research/data/twoport/gls_rule_portb.patch) applied to the private build copy's cells/,
# monitors t205/mon_all.py + t235/mon_ramx.py (cross-port same-word separations), the suite vectors.
set -u
K=$1; NAME=${2:-tp_$K}; TG=${3:-tp}; A=/tmp/bot/repo/audit; T=${K}_bench_gen; O=/tmp/bot/t205_out/$NAME
P=/tmp/bot/wt-r235/research/data/twoport/gls_rule_portb.patch
source $A/t186/cluster/env.sh
export RWT=/tmp/bot/t205_bld/$NAME; HH=t205_$NAME
grep -q 'PORTB' $RWT/cells/gls/prims.v || (cd $RWT && patch -p1 -s < $P) || { echo "patch FAILED"; exit 1; }
mkdir -p $G/$HH; cp -f $O/$T.sdf $O/$T.fasm $O/$T.bit $O/${T}_routed.json $G/$HH/ 2>/dev/null
cp $RWT/cells/build/hw/$T/${K}_kernel_bench.v $G/$HH/ 2>/dev/null
rm -f $G/$HH/${T}_xray_band.sdf   # the patched xray_delay.py writes port B's SETUPHOLD rows
export PS_MON_GEN=$A/t235/mon_tp_all.py
HWD=$HH GLS_SDF_FIELD=band VECF=${VECDIR:-/tmp/bot/wt-r235}/research/data/suite/vec/$K.hex BAND_CHAIN=0.2305 BAND_REST=0.2305 \
  BAND_CELL_SPEC=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.2305,RAMB18E1_RAMB18E1=0.2305 SCAT=0 REGION=0 TBATCH=4000000 \
  timeout 9000 bash $A/t186/cluster/gate_mem.sh $K $TG
echo DONE > $A/t235/gls_${NAME}_$TG.done
