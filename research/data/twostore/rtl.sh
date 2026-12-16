#!/bin/bash
# rtl.sh OUT -- fill in the predicated x2 form (research/data/storepred/fill_x2_forcemc.mlir) with BDC_PSTORE=1 on the
# RAM's two ports (BDC_MEM_2PORT=1, flow v21's BDC_ knobs), through research/tools/suite/rtl_bench.sh in this tree, judged
# against the ORIGINAL C (kernels/fill/fill.c, oracle_mem.sh: every array read back after every call), on
# kernels/fill/vec.hex (n = 32, 40, 7, 1, 0). Modes: ss (no BDC_PSTORE: storepred's chained store-store pair, the
# baseline), ps (BDC_PSTORE=1), ps500 (500 ps per arc), neg (BDC_PSTORE_NEG=addr: the negative control, must FAIL).
# Every run's log is also searched for the RTL RAM model's COLLISION report (cells/sim: two ports, one word, at once).
R=$(cd "$(dirname "$0")/../../.." && pwd); O=$(mkdir -p "$1" && cd "$1" && pwd); mkdir -p $O/exp $O/w
V=$R/kernels/fill/vec.hex; G=$R/research/data/storepred/fill_x2_forcemc.mlir
for r in 1 2; do (cd $R && ORACLE_RUNS=$r ORACLE_MEMOUT=$O/exp/r$r.mem research/tools/suite/oracle_mem.sh fill $V > $O/exp/r$r.exp 2> $O/exp/r$r.err); done
FLOWENV="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_SHIFT_MASK=1 BDC_MEM_FASTFALL=2 BDC_STORE_LOOPTOKEN=2 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK=1 BDC_MEM_TOKLINK_DEPTH=2 RTL_OPTIN=1"
cd $R
run() { local tag=$1 nr=$2 ps=$3; shift 3; local t0=$(date +%s) line col
  line=$(env $FLOWENV "$@" RTL_MLIR=$G GATE_NRUNS=$nr RTL_ROUTE_PS=$ps research/tools/suite/rtl_bench.sh fill $V $O/exp/r$nr.exp $O/w/$tag $O/exp/r$nr.mem 2>$O/w/$tag.err | tail -1)
  col=$(cat $O/w/$tag/*.log $O/w/$tag.err 2>/dev/null | grep -ci collision)
  echo "$tag nruns=$nr ps=$ps $(( $(date +%s) - t0 ))s collision-lines=$col :: $line"; }
{ run ss 2 0 X=1 & run ps 2 0 BDC_PSTORE=1 & run ps500 1 500 BDC_PSTORE=1 & run neg 2 0 BDC_PSTORE=1 BDC_PSTORE_NEG=addr & wait; } | sort > $O/results.txt
cat $O/results.txt
