#!/bin/bash
# rtl.sh PATCHED_TREE OUT -- fill in the predicated x2 form (fill_x2_forcemc.mlir) and its negative control
# (fill_x2_neg_forcemc.mlir: the off-path store NOT held) through research/tools/suite/rtl_bench.sh in PATCHED_TREE (this
# tree + ss_fork.patch), judged against the ORIGINAL C (kernels/fill/fill.c of this tree, oracle_mem.sh; every array read
# back after every call), on kernels/fill/vec.hex (n = 32, 40, 7, 1, 0). Modes as research/tools/memorder/rtl.sh: plain (no
# knob, GATE_NRUNS=1, 0 ps), flow (BDC_AUTO=1 + flow v20's BDC_ knobs, GATE_NRUNS=2, 0 ps), flow500 (500 ps per arc).
# Prediction: plain / flow / flow500 PASS; the negative control FAILS on the odd n (7, 1).
R=$(cd "$(dirname "$0")/../../.." && pwd); T=$(cd "$1" && pwd); O=$(mkdir -p "$2" && cd "$2" && pwd); mkdir -p $O/exp $O/w
V=$R/kernels/fill/vec.hex; D=$R/research/data/storepred
for r in 0 1 2; do (cd $R && ORACLE_RUNS=$r ORACLE_MEMOUT=$O/exp/r$r.mem research/tools/suite/oracle_mem.sh fill $V > $O/exp/r$r.exp 2> $O/exp/r$r.err); done
DECOUPLE="BDC_MEM_FASTFALL=2 BDC_STORE_LOOPTOKEN=2 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2"
FLOWENV="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_SHIFT_MASK=1 $DECOUPLE BDC_MEM_TOKLINK=1 BDC_MEM_TOKLINK_DEPTH=2 RTL_OPTIN=1"
G=$D/fill_x2_forcemc.mlir; N=$D/fill_x2_neg_forcemc.mlir
cd $T
run() { local tag=$1 nr=$2 ps=$3 m=$4; shift 4; local t0=$(date +%s)
  local line; line=$(env "$@" RTL_MLIR=$m GATE_NRUNS=$nr RTL_ROUTE_PS=$ps research/tools/suite/rtl_bench.sh fill $V $O/exp/r$nr.exp $O/w/$tag $O/exp/r$nr.mem 2>&1 | tail -1)
  echo "$tag nruns=$nr ps=$ps $(( $(date +%s) - t0 ))s :: $line"; }
{ run plain 1 0 $G X=1 & run flow 2 0 $G $FLOWENV & run flow500 1 500 $G $FLOWENV &
  run neg_flow 2 0 $N $FLOWENV & run neg_plain 1 0 $N X=1 & wait; } | sort > $O/results.txt
cat $O/results.txt
