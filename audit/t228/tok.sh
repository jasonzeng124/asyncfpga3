#!/usr/bin/env bash
# T228: an A96 store-token route (own rebuild st2_R) on its suite vector file at the measured band with the token ring's
# steer / mux-join monitors (t228/mon_tok_all.py), against formal's StoreTokenV14 Lean margins.
set -u
R=$1; K=$(echo $R | sed 's/_s[1-4]$//'); NAME=st2_$R; TG=tok; A=/tmp/bot/repo/audit; T=${K}_bench_gen; O=/tmp/bot/t205_out/$NAME
VEC=/tmp/bot/wt-t205-718a521f76/research/data/suite/vec/$K.hex
source $A/t186/cluster/env.sh
export RWT=/tmp/bot/t205_bld/$NAME; HH=t205_$NAME
mkdir -p $G/$HH; cp -n $O/$T.sdf $O/$T.fasm $O/$T.bit $O/${T}_routed.json $G/$HH/ 2>/dev/null
cp $RWT/cells/build/hw/$T/${K}_kernel_bench.v $G/$HH/ 2>/dev/null
export PS_MON_GEN=$A/t228/mon_tok_all.py
HWD=$HH GLS_SDF_FIELD=band VECF=$VEC BAND_CHAIN=0.2305 BAND_REST=0.2305 \
  BAND_CELL_SPEC=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.2305,RAMB18E1_RAMB18E1=0.2305 SCAT=0 REGION=0 TBATCH=4000000 \
  timeout 9000 bash $A/t186/cluster/gate_mem.sh $K $TG
GL=$G/${HH}_$TG.log
{ echo "T228 tok $R $(date -u) vec $(basename $VEC)"; grep -E '^BENCHSUMMARY' $GL; echo "BENCHRES $(grep -c '^BENCHRES' $GL) HANG $(grep -c HANG $GL)";
  grep -E 'mon_steer_tok|mon_muxjoin_tok' $GL | head -3; grep -E 'TOKSTEERMON VIOLATION|TOKMUXJMON VIOLATION|STEERMON VIOLATION' $GL | head -5;
  grep -E '^(TOKSTEERMON|TOKMUXJMON) t=' $GL | awk '{k=$3; v[k]=$0} END{for (k in v) print v[k]}' | sort; } > $A/t228/tok_$R.txt
