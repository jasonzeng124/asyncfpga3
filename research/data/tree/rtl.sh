#!/bin/bash
# rtl.sh OUT -- the arbiter tree's coverage (research/data/tree/README.md): the five LSQ tests it lets emit, on their
# force-mc fixtures (research/data/tree/fixtures/K.mlir: research/tools/suite/dyn_forcemc.sh, Dynamatic's own deps
# lists kept), through research/tools/suite/rtl_bench.sh in this tree, judged against the ORIGINAL C (oracle_mem.sh:
# every array read back after every call), three ways as memorder step 1: plain (no knob, GATE_NRUNS=1, 0 ps), flow
# (BDC_AUTO=1 + flow v21's BDC_ knobs, GATE_NRUNS=2, 0 ps), flow500 (the same at 500 ps per arc, GATE_NRUNS=1); and the
# negative control neg / neg500 (BDC_TREE_NEG=nochain: the tree without its token chain, plain emission, GATE_NRUNS=1,
# 0 and 500 ps; negflow: the same under the flow's knobs, 0 ps), which must FAIL. Every run's log is also searched for the emitted chain-order monitor ("FAIL bdc tree
# chain": a chain slot's RAM edge out of program order), the tree's exclusivity check ("FAIL bdc_memport") and the RAM
# model's COLLISION report; their counts are printed beside each verdict.
# Also the three suite kernels the tree lets compile (test_memory_10 / 12 / 18: cloud/fixtures/frontend, MC, no deps)
# and image_resize_x2 (research/data/bank's unrolled fixture, BDC_MEM_BANK unset: its four accessors through a tree;
# flow mode at 3 runs per call, as a = c - a twice is the identity). TREE_KS picks a subset.
R=$(cd "$(dirname "$0")/../../.." && pwd); O=$(mkdir -p "$1" && cd "$1" && pwd); mkdir -p $O/exp $O/w
KS=${TREE_KS:-"matrix_power test_memory_5 test_memory_6 triangular pivot test_memory_10 test_memory_12 test_memory_18 image_resize_x2"}
kern() { [ $1 = image_resize_x2 ] && echo image_resize || echo $1; }
fx() { if [ $1 = image_resize_x2 ]; then echo $R/research/data/bank/image_resize_x2.mlir
       elif [ -f $R/research/data/tree/fixtures/$1.mlir ]; then echo $R/research/data/tree/fixtures/$1.mlir
       else echo $R/cloud/fixtures/frontend/$1/comp/handshake_transformed.mlir; fi; }
frun() { [ $1 = image_resize_x2 ] && echo 3 || echo 2; }
FLOWENV="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_SHIFT_MASK=1 BDC_MEM_FASTFALL=2 BDC_STORE_LOOPTOKEN=2 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK=1 BDC_MEM_TOKLINK_DEPTH=2 RTL_OPTIN=1"
cd $R
vec() { local V=research/data/suite/vec k=$(kern $1); [ -f $V/${k}_rtl.hex ] && echo $R/$V/${k}_rtl.hex || echo $R/$V/$k.hex; }
for k in $KS; do for r in 1 $(frun $k); do
  ORACLE_RUNS=$r ORACLE_MEMOUT=$O/exp/${k}_r$r.mem research/tools/suite/oracle_mem.sh $(kern $k) $(vec $k) > $O/exp/${k}_r$r.exp 2> $O/exp/${k}_r$r.err
done; done
run() { local k=$1 tag=$2 nr=$3 ps=$4; shift 4; local t0=$(date +%s) line o f
  line=$(env "$@" RTL_MLIR=$(fx $k) GATE_NRUNS=$nr RTL_ROUTE_PS=$ps research/tools/suite/rtl_bench.sh $(kern $k) $(vec $k) $O/exp/${k}_r$nr.exp $O/w/${k}_$tag $O/exp/${k}_r$nr.mem 2>$O/w/${k}_$tag.err | tail -1)
  f="$O/w/${k}_$tag/*.log $O/w/${k}_$tag.err"
  o=$(cat $f 2>/dev/null | grep -c 'FAIL bdc tree chain'); x=$(cat $f 2>/dev/null | grep -c 'FAIL bdc_memport'); c=$(cat $f 2>/dev/null | grep -ci collision)
  echo "$k $tag nruns=$nr ps=$ps $(( $(date +%s) - t0 ))s order-fail-lines=$o excl-fail-lines=$x collision-lines=$c :: $line"; }
export -f run vec kern fx; export R O FLOWENV
{ for k in $KS; do
    echo "$k plain 1 0 X=1"; echo "$k flow $(frun $k) 0 $FLOWENV"; echo "$k flow500 1 500 $FLOWENV"
    echo "$k neg 1 0 BDC_TREE_NEG=nochain"; echo "$k neg500 1 500 BDC_TREE_NEG=nochain"
    echo "$k negflow 1 0 $FLOWENV BDC_TREE_NEG=nochain"
  done; } | xargs -P ${TREE_JOBS:-8} -L 1 bash -c 'run "$@"' _ | sort > $O/results.txt
cat $O/results.txt
