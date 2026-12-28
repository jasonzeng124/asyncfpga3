#!/bin/bash
# CVC on the generator helper's negative-control netlists (each is a real route with one delay edited; vvp and the
# generator logs exist): bs1 RAMB18 TSU_ADDR 566->20000 (FAIL, SETUP VIOLATION lines), horner s2 DSP c_0000xx A->P 9000 / 20000,
# fibcall Dynamatic ICBUF +3000 ps at 6880 ps (FAIL right=7). Waits for the q_d2 runs first (core cap).
set -u
N=/tmp/bot/speed/cvc/tw/neg; GR=/tmp/bot/speed/gen/routes; C=/tmp/bot/speed/cvc/scripts; CV=/tmp/bot/speed/cvc
export TMPDIR=/tmp/bot/tmp R=/tmp/bot/repo CVC=$SHARED/research_tc/cvc_940440a4/cvc64
while kill -0 $(cat $CV/tw/q_d2/pid) 2>/dev/null; do sleep 20; done
cd $N; echo "start $(date -u +%T)" > status
# bs1 neg: env = edited netlist + runt_mon + the route's fid
mkdir -p bs1/env; cp $GR/bs1/neg/netlist_split.v $GR/bs1/neg/runt_mon.v bs1/env/; cp -r $GR/bs1/draw_1/fid bs1/env/
GATE_MEMEXP=$GR/bs1/o/memexp.txt GATE_RUNTS=1 GATE_TBATCH=60000 GATE_PLUSARGS="+NBATCH=2" \
  bash $C/cvc_gate.sh bs1/env $GR/bs1/o/vec.hex $GR/bs1/o/exp.txt bs1/cvc > bs1/verdict.txt 2>&1; rm -f bs1/cvc/cvcsim
echo "bs1 done $(date -u +%T)" >> status
for h in neg neg2; do
  mkdir -p hor_$h/env; cp $GR/hor2s/$h/netlist_split.v hor_$h/env/; cp -r $CV/hor/ref/env/fid hor_$h/env/
  GATE_TBATCH=60000 bash $C/cvc_gate.sh hor_$h/env $GR/hor2s/vec.hex $GR/hor2s/exp.txt hor_$h/cvc > hor_$h/verdict.txt 2>&1; rm -f hor_$h/cvc/cvcsim
  echo "hor_$h done $(date -u +%T)" >> status
done
# fib neg: dyn_cmp.sh on a copy of the image inputs with the edited netlist_baked.v (vvp and CVC arms, 6880 ps, META 0)
mkdir -p fibneg_in; for f in nwords tcall.hex vec.hex vec.exp est.txt memgeo mem host; do ln -sfn $CV/dyn/fib/$f fibneg_in/$f; done
mkdir -p fibneg_in/gls; cp $GR/fib/neg/netlist_baked.v $CV/dyn/fib/gls/dyn38_mem.v fibneg_in/gls/
DYN38_J=1 DYN38_META_SEED=0 bash $C/dyn_cmp.sh fibneg_in fibneg 6880 > fibneg.out 2>&1
rm -f fibneg/img_cvc/gls/cvcsim
echo "fib done $(date -u +%T)" >> status; echo done >> status
