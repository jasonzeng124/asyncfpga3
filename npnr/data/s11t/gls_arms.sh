#!/usr/bin/env bash
# gls_arms.sh TREE TAG ARM... -- research's routed GLS of each arm's route (runs/s11t/arms/ARM_s1): bench_gate.sh of TREE at
# SLOW_MAX (col max) with the SDF annotation gate (GATE_ANNOTATE=1), as research's gls_arm.sh, into ARM_s1/TAG.  Expected
# values: research/tools/suite/oracle.sh varshift < kernels/varshift/vec.hex (= kernels/varshift/vec.exp, checked).
# TREE = runs/s11t/res (ea5c9fd7c4c as is) or runs/s11t/arm (ea5c9fd7c4c + the s11t patches).
set -u
D=$HOME/dev2/proj/afpga-npnr; T=$1; TAG=$2; shift 2
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$D/tc/m13t GATE_ANNOTATE=1 COLUMNS=1000 TMPDIR=$D/runs/s11t/tmp
mkdir -p $TMPDIR
for ARM in "$@"; do
  A=$D/runs/s11t/arms/${ARM}_s1; rm -rf $A/$TAG; mkdir -p $A/$TAG; t0=$(date +%s)
  ( cd $T && flock $D/scratch/arm.lock nice -n 10 taskset -c 4,5 research/tools/eventgraph/bench_gate.sh $A varshift_bench_gen \
      $A/$TAG kernels/varshift/vec.hex $D/runs/s11t/varshift.exp max > $A/$TAG/verdict.txt 2>&1; echo "rc=$?" >> $A/$TAG/verdict.txt )
  echo "== $ARM $TAG ($(( $(date +%s) - t0 )) s): $(grep -E '^(PASS|FAIL)|rc=' $A/$TAG/verdict.txt | tr '\n' ' ' | cut -c1-400)"
  echo "   kwin: $(cat $A/$TAG/max/kwin.txt 2>/dev/null | head -2 | tr '\n' ' ')"
  echo "   kwin_mon.log: $(head -3 $A/$TAG/max/kwin_mon.log 2>/dev/null | tr '\n' ' ')"
  echo "   annotate: $(grep -E 'GENANNOT|ANNOTATE_DONE' $A/$TAG/max/annotate.log 2>/dev/null | tr '\n' ' ' | cut -c1-300); SDF WARNING lines $(grep -ciE 'SDF (WARNING|ERROR)' $A/$TAG/max/annotate.log 2>/dev/null)"
done
