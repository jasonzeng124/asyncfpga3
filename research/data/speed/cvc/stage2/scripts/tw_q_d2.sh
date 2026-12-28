#!/bin/bash
# quadrec s4 x8 ship, draw 2 (bench_gate draw:2, the generator helper's d2): generator (HEAD's research/data/speed/gen) and
# CVC (cvc_940440a4) on the same netlist_split.v, cut3 (3 calls, vvp reference exists) and the full judge (10 calls, no vvp).
set -u
T=/tmp/bot/speed/cvc/tw/q_d2; G=/tmp/bot/repo/research/data/speed/gen; C=/tmp/bot/speed/cvc/scripts
I=/tmp/bot/speed/cvc/inputs; X=/tmp/bot/speed/gen/ref
export TMPDIR=/tmp/bot/tmp
cd $T
echo "start $(date -u +%T)" > $T/run.status
/usr/bin/time -v -o gen_build.time bash $G/build.sh $T/env/netlist_split.v $T/gen > gen_build.log 2>&1
for c in cut3 full; do
  if [ $c = cut3 ]; then V=$X/cut3.hex; else V=$I/vec.hex; fi
  ( cd $T/gen && /usr/bin/time -v -o ../gen_$c.time ./gensim -d delays.bin +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$V +TBATCH=36384 +TEND=2000000000 > ../gen_$c.log 2> ../gen_$c.err )
  echo "gen $c done $(date -u +%T)" >> $T/run.status
done
for c in cut3 full; do
  if [ $c = cut3 ]; then V=$X/cut3.hex; E=$X/cut3_exp.txt; else V=$I/vec.hex; E=$I/exp.txt; fi
  /usr/bin/time -v -o cvc_$c.wall env R=/tmp/bot/repo CVC=$SHARED/research_tc/cvc_940440a4/cvc64 GATE_TBATCH=36384 bash $C/cvc_gate.sh $T/env $V $E $T/cvc_$c > cvc_$c.verdict 2>&1
  rm -f $T/cvc_$c/cvcsim
  echo "cvc $c done $(date -u +%T)" >> $T/run.status
done
echo done >> $T/run.status
