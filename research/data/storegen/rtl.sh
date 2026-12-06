#!/bin/bash
# rtl.sh OUT -- fill as bdc/frontend.sh makes it with FE_PRED_STORE=1 (fill_gen.mlir) and its negative control (FE_PRED_STORE=neg,
# fill_gen_neg.mlir: the second store not held, a[j2] = x2 always) through research/tools/suite/rtl_bench.sh at HEAD,
# against the ORIGINAL C (kernels/fill/fill.c, oracle_mem.sh,
# every array after every call), kernels/fill/vec.hex (n = 32, 40, 7, 1, 0). Modes: plain (no knob, 1 run per call, 0 ps);
# flow (BDC_AUTO=1 + flow v21's BDC_ knobs + BDC_PSTORE=1, 2 runs per call, 0 ps); flow500 (the same, 1 run, 500 ps per arc);
# neg_plain / neg_flow. Prediction: the three PASS; the negative control FAILS on the odd n (7, 1).
R=$(cd "$(dirname "$0")/../../.." && pwd); O=$(mkdir -p "$1" && cd "$1" && pwd); mkdir -p $O/exp $O/w
V=$R/kernels/fill/vec.hex; D=$R/research/data/storegen
for r in 1 2; do (cd $R && ORACLE_RUNS=$r ORACLE_MEMOUT=$O/exp/r$r.mem research/tools/suite/oracle_mem.sh fill $V > $O/exp/r$r.exp 2> $O/exp/r$r.err); done
FLOWENV="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_SHIFT_MASK=1 BDC_MEM_FASTFALL=2 BDC_STORE_LOOPTOKEN=2 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK=1 BDC_MEM_TOKLINK_DEPTH=2 RTL_OPTIN=1 BDC_PSTORE=1"
G=$D/fill_gen.mlir; N=$D/fill_gen_neg.mlir
cd $R
run() { local tag=$1 nr=$2 ps=$3 m=$4; shift 4; local t0=$(date +%s)
  local line; line=$(env "$@" RTL_MLIR=$m GATE_NRUNS=$nr RTL_ROUTE_PS=$ps research/tools/suite/rtl_bench.sh fill $V $O/exp/r$nr.exp $O/w/$tag $O/exp/r$nr.mem 2>&1 | tail -1)
  echo "$tag nruns=$nr ps=$ps $(( $(date +%s) - t0 ))s :: $line"; }
{ run plain 1 0 $G X=1 & run flow 2 0 $G $FLOWENV & run flow500 1 500 $G $FLOWENV &
  run neg_flow 2 0 $N $FLOWENV & run neg_plain 1 0 $N X=1 & wait; } | sort > $O/results.txt
cat $O/results.txt
