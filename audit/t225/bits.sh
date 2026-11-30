#!/usr/bin/env bash
# T225: collatz64 s1 (item 53c's route, own rebuild v14a1_collatz64), first call of c6419.hex only, measured band, with
# per-LUT hold monitors on ulink_n_falseResult_5.many.stage[0] (formal A95 Collatz64Hold2: pair[0] LUT6 +1982, LUT5 +2107;
# the per-stage GLS minimum is 1988 ps): which latch LUT holds 1988?
set -u
NAME=v14a1_collatz64; K=collatz64; TG=bits${MON_BITS_WIN:-}; A=/tmp/bot/repo/audit; T=${K}_bench_gen; O=/tmp/bot/t205_out/$NAME
source $A/t186/cluster/env.sh
export RWT=/tmp/bot/t205_bld/$NAME; HH=t205_$NAME
mkdir -p $G/$HH; cp -n $O/$T.sdf $O/$T.fasm $O/$T.bit $O/${T}_routed.json $G/$HH/ 2>/dev/null
cp $RWT/cells/build/hw/$T/${K}_kernel_bench.v $G/$HH/ 2>/dev/null
export MON_BITS_WIN=${MON_BITS_WIN:-2000} PS_MON_GEN=$A/t225/mon_bits_all.py MON_BITS_RE='ulink_n_falseResult_5\.many\.stage\[0\]'
HWD=$HH GLS_SDF_FIELD=band VECF=$A/t225/c64_first.hex BAND_CHAIN=0.2305 BAND_REST=0.2305 \
  BAND_CELL_SPEC=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.2305,RAMB18E1_RAMB18E1=0.2305 SCAT=0 REGION=0 TBATCH=60000 \
  timeout 7200 bash $A/t186/cluster/gate_mem.sh $K $TG
GL=$G/${HH}_$TG.log
{ echo "T225 bits $(date -u)"; grep -E '^(BENCHRES|BENCHSUMMARY)' $GL | cut -c1-200; grep -E '^LATCHMON t=[0-9]+ bridge_i.udut.ulink_n_falseResult_5.many.stage\[0\]' $GL | tail -1; grep '^LATCHBIT' $GL | awk '{t=$2} END{}{print}' | tail -64; } > $A/t225/bits_out${MON_BITS_WIN:-}.txt
