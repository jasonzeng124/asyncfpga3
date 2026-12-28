#!/bin/bash
# chain38.sh -- run order (under taskset -c 22-24, the 3-core cap): trace each kernel (keep/trace_one.sh: mkedge + meas
# GLS + calltrace) as its rebuild lands with sdf MATCH; start countloop's rebuild when the first of the three running
# rebuilds lands; trace collatz64 when keep/c64ladder.sh has its rungs and rebuild.
WD=$SHARED/helpers/trace38; FR=$WD/farm/results; FL=$WD/farm/local; KS=$WD/wt/kernels
SP=research/data/tripfuse
lg() { echo "$(date -u +%FT%TZ) $*" >> $WD/chain.log; }
landed() { grep -q " $1 s1 " $WD/rebuild.log 2>/dev/null; }
ok() { grep " $1 s1 " $WD/rebuild.log | tail -1 | grep -q " MATCH "; }
tr1() {  # tr1 K SPEC TASKDIR VEC
  if ok $1; then lg "trace $1 start"; $WD/keep/trace_one.sh $2 $1 1 $3 $4 > $WD/tmp/tr_$1.out 2>&1; lg "trace $1 done: $(tail -1 $WD/trace.log)"
  else lg "NOT tracing $1: rebuild $(grep " $1 s1 " $WD/rebuild.log | tail -1 | cut -c1-100)"; fi; }
lg "chain38 start"
started_cl=0
startcl() { [ $started_cl = 1 ] && return; started_cl=1; lg "countloop rebuild start"; $WD/keep/rebuild.sh $SP/board_comp/countloop_s1.spec countloop 1 & }
done_v=0; done_q=0; done_f=0
while [ $((done_v + done_q + done_f)) -lt 3 ]; do
  if [ $done_v = 0 ] && landed varshift; then done_v=1; startcl; tr1 varshift $SP/board_comp/varshift_s1.spec $FR/tfedge_comp2/10 $KS/varshift/vec.hex & fi
  if [ $done_q = 0 ] && landed quadrec; then done_q=1; startcl; tr1 quadrec $SP/board_cutall/quadrec_s1.spec $FR/tfedge_cut2/37 $KS/quadrec/vec.hex & fi
  if [ $done_f = 0 ] && landed fold64; then done_f=1; startcl; tr1 fold64 $SP/board_comp/fold64_s1.spec $FL/fold64_s1 $KS/fold64/vec.hex & fi
  sleep 30
done
until landed countloop; do sleep 30; done
tr1 countloop $SP/board_comp/countloop_s1.spec $FR/tfedge_comp3/6 $KS/countloop/vec.hex &
wait; lg "chain38 done"
