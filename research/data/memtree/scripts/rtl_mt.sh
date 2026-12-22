#!/bin/bash
# rtl_mt.sh OUT -- memtree's zero-wire-delay RTL check (research/tools/suite/rtl_bench.sh, arrays read back against
# oracle_mem.sh's C), run in the patched worktree: test_memory_10 / 12 / 18 on the VALIDATION fixtures (the ones the
# flow builds) plain / flow / flow500; the M3 negative control test_memory_5 (a[i] = a[i-1] + a[i-2] + 5: a RAW across
# iterations on an L L S tree chain; research/data/tree/fixtures force-mc, deps kept) keep = deps kept (refused: no
# latch, must PASS), strip = deps stripped (latch + oplinks), strip_slow = stripped with the store's two operand links
# slowed to 400 elements each (the store lands late, so the next trip's loads can reach the port first).
# Prediction (written before the run): keep PASS; strip / strip_slow FAIL (wrong array) at least at one delay setting.
W=/tmp/bot/runs/memtree/wt_mt; cd $W; O=$(mkdir -p "$1" && cd "$1" && pwd); mkdir -p $O/exp $O/w
V=research/data/validation/fixtures/frontend
FLOWENV="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_SHIFT_MASK=1 BDC_MEM_FASTFALL=2 BDC_STORE_LOOPTOKEN=2 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK=1 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1 RTL_OPTIN=1"
vec() { local VV=research/data/suite/vec; [ -f $VV/${1}_rtl.hex ] && echo $W/$VV/${1}_rtl.hex || echo $W/$VV/$1.hex; }
for k in test_memory_10 test_memory_12 test_memory_18 test_memory_5; do for r in 1 2; do
  ORACLE_RUNS=$r ORACLE_MEMOUT=$O/exp/${k}_r$r.mem research/tools/suite/oracle_mem.sh $k $(vec $k) > $O/exp/${k}_r$r.exp 2> $O/exp/${k}_r$r.err
done; done
run() { local k=$1 tag=$2 nr=$3 ps=$4 m=$5; shift 5; local t0=$(date +%s) line f o c
  line=$(env "$@" RTL_MLIR=$m GATE_NRUNS=$nr RTL_ROUTE_PS=$ps research/tools/suite/rtl_bench.sh $k $(vec $k) $O/exp/${k}_r$nr.exp $O/w/${k}_$tag $O/exp/${k}_r$nr.mem 2>$O/w/${k}_$tag.err | tail -1)
  f="$O/w/${k}_$tag/*.log $O/w/${k}_$tag.err"
  o=$(cat $f 2>/dev/null | grep -c 'FAIL bdc tree chain'); c=$(cat $f 2>/dev/null | grep -ci collision)
  tl=$(grep -l toklink $O/w/${k}_$tag/*.v 2>/dev/null | wc -l)
  echo "$k $tag nruns=$nr ps=$ps $(( $(date +%s) - t0 ))s order-fail-lines=$o collision-lines=$c toklink-files=$tl :: $line"; }
export -f run vec; export O W
NEG=/tmp/bot/runs/memtree/rtl/neg/test_memory_5_nodeps.mlir
SLOW="RTL_DEFS=-DBD_SZ_BRIDGE_I_UDUT_ULINK_N13=400@-DBD_SZ_BRIDGE_I_UDUT_ULINK_N28=400"
{ for k in test_memory_10 test_memory_12 test_memory_18; do m=$W/$V/$k/comp/handshake_transformed.mlir
    echo "$k plain 1 0 $m X=1"; echo "$k flow 2 0 $m $FLOWENV"; echo "$k flow500 1 500 $m $FLOWENV"; done
  for ps in 0 500; do
    echo "test_memory_5 keep_$ps 1 $ps $W/research/data/tree/fixtures/test_memory_5.mlir $FLOWENV"
    echo "test_memory_5 strip_$ps 1 $ps $NEG $FLOWENV"
    echo "test_memory_5 stripslow_$ps 1 $ps $NEG $FLOWENV $SLOW"
  done; } > $O/jobs.txt
run2() { local a=() x; for x in "$@"; do a+=("${x//@/ }"); done; run "${a[@]}"; }
export -f run2
cat $O/jobs.txt | xargs -P 3 -L 1 bash -c 'run2 "$@"' _ | sort > $O/results.txt
echo DONE >> $O/results.txt
