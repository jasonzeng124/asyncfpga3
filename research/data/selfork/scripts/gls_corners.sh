#!/bin/bash
# gls_corners.sh TAG K [COLS] -- the routed design in runs_TAG (hw/bq_K_1) through research/tools/eventgraph/bench_gate.sh
# (netlist decoded from the .bit, prjxray SDF, the generator, ps7_bench FIXED mode at 83.3 MHz, 2 runs per vector) at
# each corner of COLS (default "max min" = SLOW_MAX and FAST_MIN), with GATE_ANNOTATE=1 (ANNOTATE_DONE, SDF warnings
# counted) and GATE_RUNTS=1; vectors and expected values from the C as suite_one.sh picks them (memory kernels:
# oracle_mem.sh at 2 runs, GATE_MEMEXP). Verdict lines in out/TAG/gls.txt.
set -uo pipefail
TAG=$1; K=$2; COLS=${3:-max min}; B=/tmp/bot/tmp/selfork; R=$B/wt
export TMPDIR=$B/tmp TC=$SHARED/research_tc/npnr_a18
H=$B/runs_$TAG/hw/bq_${K}_1; D=${K}_bench_gen; O=$B/out/$TAG; mkdir -p $O
[ -f $H/$D.bit ] || { echo "no bit in $H" | tee -a $O/gls.txt; exit 1; }
case $K in
  xorshift) V=research/data/eventgraph/gate/xor19.hex; OR="research/tools/fifteen/kernel_oracle.sh xorshift";;
  collatz) V=research/data/eventgraph/gate/col18.hex; OR="research/tools/fifteen/kernel_oracle.sh collatz";;
  collatz64) V=research/data/eventgraph/gate/c6419.hex; OR="research/tools/fifteen/kernel_oracle.sh collatz64";;
  ipow) V=research/data/eventgraph/gate/ipow17.hex; OR="research/tools/fifteen/kernel_oracle.sh ipow";;
  *) V=kernels/$K/vec.hex; [ -f "$R/$V" ] || V=research/data/suite/vec/$K.hex; OR="research/tools/suite/oracle.sh $K";;
esac
echo "VEC=$R/$V" > $O/vec.txt
unset GATE_MEMEXP
if head -1 $R/$V | grep -q '^// benchvec'; then
  ( cd $R && ORACLE_RUNS=2 ORACLE_MEMOUT=$O/memexp.txt research/tools/suite/oracle_mem.sh $K $V ) > $O/exp.txt 2> $O/oracle.err || { echo "NO-ORACLE" >> $O/gls.txt; exit 1; }
  export GATE_MEMEXP=$O/memexp.txt
else
  ( cd $R && $OR < $V ) > $O/exp.txt 2> $O/oracle.err || { echo "NO-ORACLE" >> $O/gls.txt; exit 1; }
fi
for c in $COLS; do
  W=$B/runs_$TAG/g/$c; rm -rf $W; mkdir -p $W
  line=$(cd $R && GATE_ANNOTATE=1 GATE_RUNTS=1 GATE_NRUNS=2 nice -n 5 research/tools/eventgraph/bench_gate.sh $H $D $W $R/$V $O/exp.txt $c 2>&1 | tail -1)
  echo "$(date -u +%FT%TZ) $TAG $K $c :: $line" >> $O/gls.txt
  cp $W/$c/annotate.log $O/annotate_$c.log 2>/dev/null; cp $W/$c/run.log $O/run_$c.log 2>/dev/null; cp $W/$c/runts.txt $O/runts_$c.txt 2>/dev/null
done
