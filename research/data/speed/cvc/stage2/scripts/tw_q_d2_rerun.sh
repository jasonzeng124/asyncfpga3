#!/bin/bash
# the draw-2 CVC full judge, rerun last in the chain (killed once at load 97); reuses cvc_full/cvcsim (compiled 02:28)
set -u
T=/tmp/bot/speed/cvc/tw/q_d2; S=/tmp/bot/speed/cvc/scripts; I=/tmp/bot/speed/cvc/inputs
while kill -0 $(cat /tmp/bot/speed/cvc/tw/dynmem/pid) 2>/dev/null; do sleep 20; done
echo "cvc full rerun start $(date -u +%T)" >> $T/run.status
cd $T/cvc_full && /usr/bin/time -v -o run.time ./cvcsim +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$I/vec.hex +TBATCH=36384 +TEND=2000000000 > run.log 2>&1
python3 -I $S/verdict.py $I/exp.txt run.log "$(grep -o 'VERDICT: [A-Z_ ]*' $T/env/fid/equiv.txt | head -1)" "" "" > $T/cvc_full.verdict 2>&1
echo "cvc full done $(date -u +%T)" >> $T/run.status; echo done >> $T/run.status
