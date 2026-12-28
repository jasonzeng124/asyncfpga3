#!/bin/bash
# rtl.sh OUT -- image_resize unrolled x2 (research/data/bank/image_resize_x2.mlir: bdc/frontend.sh with
# FE_UNROLL_MEMOK=1, four accessors load0 / store1 / load2 / store3 on one controller) with BDC_MEM_BANK=1 on flow v21's
# BDC_ knobs, through research/tools/suite/rtl_bench.sh in this tree, judged against the ORIGINAL C
# (research/data/suite/dynsrc/image_resize, oracle_mem.sh: every array read back after every call) on
# research/data/suite/vec/image_resize_rtl.hex (4 calls of 900 words). Runs per call are ODD (1, 3): a = c - a applied
# twice is the identity, so an even count would pass a kernel that never wrote. Modes: base (the flow's own
# image_resize fixture, no unroll, no bank: the baseline), bank1 / bank3 (BDC_MEM_BANK=1, 1 and 3 runs per call),
# bank500 (500 ps per arc), neg (BDC_MEM_BANK_NEG=keepbit: the kernel slots index their bank by the whole address, must FAIL).
# Every run's log is also searched for the RTL RAM model's COLLISION report (cells/sim: two ports, one word, at once).
R=$(cd "$(dirname "$0")/../../.." && pwd); O=$(mkdir -p "$1" && cd "$1" && pwd); mkdir -p $O/exp $O/w
K=image_resize; V=$R/research/data/suite/vec/image_resize_rtl.hex; G=$R/research/data/bank/image_resize_x2.mlir
B=$R/cloud/fixtures/frontend/image_resize/comp/handshake_transformed.mlir
for r in 1 3; do (cd $R && ORACLE_RUNS=$r ORACLE_MEMOUT=$O/exp/r$r.mem research/tools/suite/oracle_mem.sh $K $V > $O/exp/r$r.exp 2> $O/exp/r$r.err); done
FLOWENV="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_SHIFT_MASK=1 BDC_MEM_FASTFALL=2 BDC_STORE_LOOPTOKEN=2 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK=1 BDC_MEM_TOKLINK_DEPTH=2 RTL_OPTIN=1"
cd $R
run() { local tag=$1 g=$2 nr=$3 ps=$4; shift 4; local t0=$(date +%s) line col
  line=$(env $FLOWENV "$@" RTL_MLIR=$g GATE_NRUNS=$nr RTL_ROUTE_PS=$ps research/tools/suite/rtl_bench.sh $K $V $O/exp/r$nr.exp $O/w/$tag $O/exp/r$nr.mem 2>$O/w/$tag.err | tail -1)
  col=$(cat $O/w/$tag/*.log $O/w/$tag.err 2>/dev/null | grep -ci collision)
  echo "$tag nruns=$nr ps=$ps $(( $(date +%s) - t0 ))s collision-lines=$col :: $line"; }
{ run base $B 1 0 X=1 & run bank1 $G 1 0 BDC_MEM_BANK=1 & run bank3 $G 3 0 BDC_MEM_BANK=1 & run bank500 $G 1 500 BDC_MEM_BANK=1 &
  run neg $G 1 0 BDC_MEM_BANK=1 BDC_MEM_BANK_NEG=keepbit & wait; } | sort > $O/results.txt
cat $O/results.txt
