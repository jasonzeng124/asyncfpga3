#!/bin/bash
# ident1.sh FIXTURE TAG -- emit with HEAD's bdc and the working tree's, plain and flow-exact; one line
FX=$1; TAG=$2; D=/tmp/bot/mirs/ident/$TAG; mkdir -p $D
FLOW="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_MEM_FASTFALL=2 BDC_SHIFT_MASK=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1"
res=""
for mode in plain flow; do
  if [ $mode = plain ]; then IN=$FX; E=""; else env $FLOW python3 /tmp/bot/repo/bdc/auto.py $FX $D/auto.mlir > /dev/null 2>&1 || { res="$res $mode:auto-failed"; continue; }; IN=$D/auto.mlir; E=$FLOW; fi
  for side in head new; do
    B=/tmp/bot/bdc_head/bdc; [ $side = new ] && B=/tmp/bot/repo/bdc
    t0=$(date +%s%N); env $E python3 $B/emit.py $IN --no-top --host-mem -o $D/${mode}_$side.v > $D/${mode}_$side.log 2>&1; echo $? > $D/${mode}_$side.rc; echo $(( ($(date +%s%N) - t0) / 1000000 )) > $D/${mode}_$side.ms
  done
  rh=$(cat $D/${mode}_head.rc); rn=$(cat $D/${mode}_new.rc)
  if [ $rh = 0 ] && [ $rn = 0 ]; then cmp -s $D/${mode}_head.v $D/${mode}_new.v && r=identical || r=DIFFER
  elif [ $rh != 0 ] && [ $rn != 0 ]; then [ "$(grep -h Error $D/${mode}_head.log | tail -1)" = "$(grep -h Error $D/${mode}_new.log | tail -1)" ] && r=refused-both-same || r=refused-both-DIFFERENT-error
  else r="rc-head=$rh-new=$rn"; fi
  res="$res $mode:$r($(cat $D/${mode}_head.ms)/$(cat $D/${mode}_new.ms)ms)"
done
echo "$TAG$res"
