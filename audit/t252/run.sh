#!/usr/bin/env bash
# T252: research's item-59 model check (acb6d644f3: board per call vs the GLS at the 11-29 measured band, median -2.3 %,
# -4.7 .. +2.1 %) -- the audit's own GLS of 4 of the 24 routes: own rebuilds at 835a70b5aa (t205/build.sh), then
# t186/cluster/gate_mem.sh with research's port-B patch (research/data/twoport/gls_rule_portb.patch at 835a70b5aa) at
# margin_gate.sh's meas band as research's table header states it (LUT / routing 0.2305, CARRY4 0.365, F7 0.32,
# FF 0.40, RAMB18 0.30), the suite vectors, NRUNS 2, own monitors; own C oracle on the GLS logs afterwards.
set -u
A=/tmp/bot/repo/audit; RC=835a70b5aa; W=/tmp/bot/wt-t205-$RC; SP=$W/research/data/suite/board/v14tp
P=$W/research/data/twoport/gls_rule_portb.patch
one() { local r=$1 k=${1%_s[1-4]} NAME=t252_$1 T; T=${k}_bench_gen
  bash $A/t205/build.sh $NAME $RC $SP/$r.spec > /dev/null 2>&1
  ( source $A/t186/cluster/env.sh; export RWT=/tmp/bot/t205_bld/$NAME; HH=t205_$NAME; O=/tmp/bot/t205_out/$NAME
    grep -q 'PORTB' $RWT/cells/gls/prims.v || (cd $RWT && patch -p1 -s < $P) || { echo "patch FAILED $r"; exit 1; }
    mkdir -p $G/$HH; cp -f $O/$T.sdf $O/$T.fasm $O/$T.bit $O/${T}_routed.json $G/$HH/ 2>/dev/null
    cp $RWT/cells/build/hw/$T/${k}_kernel_bench.v $G/$HH/ 2>/dev/null; rm -f $G/$HH/${T}_xray_band.sdf
    export PS_MON_GEN=$A/t235/mon_tp_all.py
    HWD=$HH GLS_SDF_FIELD=band VECF=$W/research/data/suite/vec/$k.hex BAND_CHAIN=0.2305 BAND_REST=0.2305 \
      BAND_CELL_SPEC=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30 SCAT=0 REGION=0 TBATCH=4000000 \
      timeout 9000 bash $A/t186/cluster/gate_mem.sh $k meas ) > /tmp/bot/t252_$r.log 2>&1
  echo "$r: $(grep -E '^sdf|^fasm' $A/t205/$NAME.log | sed 's/untrimmed fasm [0-9a-f]*//' | tr '\n' ' ' | cut -c1-120)" >> $A/t252/rebuilds.txt; }
: > $A/t252/rebuilds.txt
for r in iir_s1 share_test_2_s4 test_stdint_s2 vector_rescale_s4; do one $r & done; wait
echo DONE > /tmp/bot/t252.done
