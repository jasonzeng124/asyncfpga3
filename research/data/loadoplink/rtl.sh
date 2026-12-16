#!/usr/bin/env bash
# rtl.sh PATCHED_TREE OUTDIR -- BDC_LOAD_OPLINK=1 (a link on every load's address) in RTL: research/tools/suite/rtl_bench.sh
# (the bench's own Verilog, cells/sim's arcs, the gate's PS model and verdict, every array read back after every call
# against oracle_mem.sh's C) run in PATCHED_TREE (bdc with the knob), on every fixture of build/frontend the knob changes
# (kernels.txt beside this script), two ways: flow (BDC_AUTO=1 + flow v20's BDC_ knobs + BDC_LOAD_OPLINK=1, GATE_NRUNS=2,
# 0 ps per arc) and flow500 (the same at 500 ps per arc, GATE_NRUNS=1). Expected values: oracle_mem.sh on the C of THIS
# tree (ORACLE_RUNS = the run's GATE_NRUNS), never a run's output. Prediction: every job PASS.
set -uo pipefail
W=$(cd "$(dirname "$0")/../../.." && pwd); T=$(cd "$1" && pwd); O=$(mkdir -p "$2" && cd "$2" && pwd); P=${RTL_PAR:-12}
KS=$(grep -v '^#' "$W/research/data/loadoplink/kernels.txt")
FLOWENV="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_SHIFT_MASK=1 BDC_MEM_FASTFALL=2 BDC_STORE_LOOPTOKEN=2 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK=1 BDC_MEM_TOKLINK_DEPTH=2 RTL_OPTIN=1 BDC_LOAD_OPLINK=1"
vec() { if [ -f $W/research/data/suite/vec/${1}_rtl.hex ]; then echo $W/research/data/suite/vec/${1}_rtl.hex
        elif [ -f $W/kernels/$1/vec.hex ]; then echo $W/kernels/$1/vec.hex; else echo $W/research/data/suite/vec/$1.hex; fi; }
mkdir -p $O/exp $O/w; : > $O/jobs.txt
for k in $KS; do
  v=$(vec $k)
  for r in 1 2; do [ -f $O/exp/${k}_r$r.exp ] || (cd $W && ORACLE_RUNS=$r ORACLE_MEMOUT=$O/exp/${k}_r$r.mem research/tools/suite/oracle_mem.sh $k $v > $O/exp/${k}_r$r.exp 2> $O/exp/${k}_r$r.err); done
  echo "$k flow 2 0 $v" >> $O/jobs.txt; echo "$k flow500 1 500 $v" >> $O/jobs.txt
done
one() { set -- $1; local k=$1 tag=$2 nr=$3 ps=$4 v=$5 t0=$(date +%s) line
  line=$(cd $T && env $FLOWENV RTL_MLIR=$W/build/frontend/$k/comp/handshake_transformed.mlir GATE_NRUNS=$nr RTL_ROUTE_PS=$ps \
         research/tools/suite/rtl_bench.sh $k $v $O/exp/${k}_r$nr.exp $O/w/${k}_$tag $O/exp/${k}_r$nr.mem 2>&1 | tail -1)
  echo "$k $tag nruns=$nr ps=$ps $(( $(date +%s) - t0 ))s :: $line"; }
export -f one; export O T W FLOWENV
xargs -P $P -I{} bash -c 'one "{}"' < $O/jobs.txt | sort > $O/results.txt
echo "LOADOPLINK RTL DONE $(grep -c ' PASS' $O/results.txt) PASS of $(wc -l < $O/results.txt)" >> $O/results.txt
