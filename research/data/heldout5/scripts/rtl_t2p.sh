#!/bin/bash
# rtl_t2p.sh OUT -- zero-wire-delay RTL check of BDC_MEM_TREE2P (research/tools/suite/rtl_bench.sh, arrays read back
# after every call against oracle_mem.sh's C), in the patched worktree, memtree's rtl_mt.sh / rtl_n16.sh method:
#   test_memory_10 / 18 (validation fixtures = cloud/fixtures, cmp'd), ctl (knob unset) and t2p (BDC_MEM_TREE2P=1),
#   2 runs at 0 ps / arc and 1 run at 500 ps / arc; grep: chain-order FAIL lines, RAMB18 COLLISION lines;
#   NEG = memtree's test_memory_5 at N = 16 (a read-after-write across trips on an L L S chain), deps STRIPPED so the
#   latch, the oplinks and (t2p) the store on port B apply: plain and with the store's operand links slowed 400 el.;
#   deps KEPT (refused: no latch, no port B) must PASS.
# PREDICTION (written before the first run, 2026-12-23 18:48Z (date -u)): tm10 / tm18 PASS in both arms at 0 and 500 ps, 0
#   order-fail and 0 collision lines; t2p has fewer cycles than ctl on both. NEG stripped + t2p: FAIL (wrong array or
#   COLLISION) at least with the slowed store links (memtree's M3 NEG failed slowed); NEG kept: PASS, no port B line.
W=/tmp/bot/tmp/wt_heldout5; cd $W; O=$(mkdir -p "$1" && cd "$1" && pwd); mkdir -p $O/exp $O/w
export TMPDIR=/tmp/bot/tmp/h5t
FLOWENV="BDC_AUTO=1 BDC_AUTO_REWRITES=0 BDC_SHIFT_MASK=1 BDC_MEM_FASTFALL=2 BDC_STORE_LOOPTOKEN=2 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK=1 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1 RTL_OPTIN=1"
V=research/data/validation/fixtures/frontend; VV=research/data/suite/vec; N16=research/data/memtree/n16
for k in test_memory_10 test_memory_18; do for r in 1 2; do
  ORACLE_RUNS=$r ORACLE_MEMOUT=$O/exp/${k}_r$r.mem research/tools/suite/oracle_mem.sh $k $VV/$k.hex > $O/exp/${k}_r$r.exp 2> $O/exp/${k}_r$r.err
done; done
mkdir -p kernels/test_memory_5 && cp $N16/test_memory_5_N16.c kernels/test_memory_5/test_memory_5.c
ORACLE_RUNS=1 ORACLE_MEMOUT=$O/exp/tm5n16.mem research/tools/suite/oracle_mem.sh test_memory_5 $N16/vec.hex > $O/exp/tm5n16.exp 2> $O/exp/tm5n16.err
run() { local k=$1 tag=$2 nr=$3 ps=$4 m=$5 vec=$6 exp=$7 mem=$8 x=$9 defs=${10}; local t0=$(date +%s) line f o c p
  line=$(env $FLOWENV BDC_MEM_TREE2P=$x RTL_MLIR=$m GATE_NRUNS=$nr RTL_ROUTE_PS=$ps ${defs:+RTL_DEFS="$defs"} \
    research/tools/suite/rtl_bench.sh $k $vec $exp $O/w/${k}_$tag $mem 2>$O/w/${k}_$tag.err | tail -1)
  f="$O/w/${k}_$tag $O/w/${k}_$tag.err"
  o=$(cat $O/w/${k}_$tag/*.log $O/w/${k}_$tag/*/*.log $O/w/${k}_$tag.err 2>/dev/null | grep -c '^ *FAIL bdc tree chain'); c=$(cat $O/w/${k}_$tag/*.log $O/w/${k}_$tag/*/*.log $O/w/${k}_$tag.err 2>/dev/null | grep -c '^ *RAMB18 COLLISION')
  p=$(grep -rl 'bdc_memport_2parb' $O/w/${k}_$tag 2>/dev/null | grep -c '\.v$')
  echo "$k $tag tree2p=$x nruns=$nr ps=$ps $(( $(date +%s) - t0 ))s order-fail=$o collision=$c 2parb-files=$p :: $line"; }
SL="-DBD_SZ_BRIDGE_I_UDUT_ULINK_N13=400 -DBD_SZ_BRIDGE_I_UDUT_ULINK_N28=400"
{ for k in test_memory_10 test_memory_18; do m=$W/$V/$k/comp/handshake_transformed.mlir
    for x in 0 1; do a=$([ $x = 1 ] && echo t2p || echo ctl)
      run $k ${a}_r2_0 2 0 $m $VV/$k.hex $O/exp/${k}_r2.exp $O/exp/${k}_r2.mem $x
      run $k ${a}_r1_500 1 500 $m $VV/$k.hex $O/exp/${k}_r1.exp $O/exp/${k}_r1.mem $x
    done; done
  for x in 0 1; do a=$([ $x = 1 ] && echo t2p || echo ctl)
    run test_memory_5 ${a}_keep_0 1 0 $W/$N16/tm5_n16_deps.mlir $N16/vec.hex $O/exp/tm5n16.exp $O/exp/tm5n16.mem $x
    run test_memory_5 ${a}_strip_0 1 0 $W/$N16/tm5_n16_nodeps.mlir $N16/vec.hex $O/exp/tm5n16.exp $O/exp/tm5n16.mem $x
    run test_memory_5 ${a}_stripslowop_0 1 0 $W/$N16/tm5_n16_nodeps.mlir $N16/vec.hex $O/exp/tm5n16.exp $O/exp/tm5n16.mem $x "$SL"
  done; } > $O/results.txt 2>&1
echo DONE >> $O/results.txt
