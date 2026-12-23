#!/bin/bash
# ab_dyn.sh NAME B GLSDIR OUT P1 [P2...] -- Dynamatic: build GLSDIR/netlist_baked.v (+ dyn38_mem.v, B/host/dynsil_ps7.v) with
# the baseline (wtb) and patched (wt) gensim.sh, run sweep38.sh's plusargs at each period (META 0, no stop), judge38 each;
# compare logs, memory dumps and judge lines.
set -u
N=$1; B=$2; GL=$3; O=$4; shift 4; WT=/tmp/bot/tmp/genfast/wt; WB=/tmp/bot/tmp/genfast/wtb
mkdir -p $O/$N; O=$(cd $O && pwd); TIMEFORMAT='%R %U %S'
NW=$(cat $B/nwords); TCM=$(python3 -c "print(max(int(x, 16) for x in open('$B/tcall.hex').read().split()))")
export GENSIM_HOST=dyn38 GENSIM_DYN_HOST=$B/host/dynsil_ps7.v GENSIM_DYN_MEM=$GL/dyn38_mem.v
export GENSIM_BENCH_SRC=$B/host/dynsil_ps7.v GENSIM_TB_SRC=$WT/cells/gls/ps/tb_ps.v
for side in b n; do
  [ $side = b ] && T=$WB || T=$WT
  W=$O/$N/$side; mkdir -p $W; rm -f $W/timing.tsv
  { time bash $T/research/tools/eventgraph/gensim.sh build $W $GL/netlist_baked.v $O/cache_$side > $W/build.log 2>&1 ; } 2> $W/build.time
  for p in "$@"; do
    M=$W/mem_p$p; rm -rf $M; mkdir -p $M
    ( cd $W && { time timeout ${AB_TIMEOUT:-1200} bash $T/research/tools/eventgraph/gensim.sh run . +FCLK_PS=$p +NWORDS=$NW +VECFILE=$B/vec.hex \
        +TCFILE=$B/tcall.hex +TCALL=$TCM +MEMDIR=$B/mem +MEMOUT=$M +META_SEED=0 +TEND=200000000 > p$p.log 2> p$p.err ; } 2> p$p.time; echo $? > p$p.rc )
    python3 $T/research/tools/dyn38/judge38.py $W/p$p.log $B $B/est.txt --memout $M > $W/p$p.judge 2>&1
  done
done
for p in "$@"; do
  st=SAME
  cmp -s $O/$N/b/p$p.log $O/$N/n/p$p.log || st=DIFFERS
  diff -r -q $O/$N/b/mem_p$p $O/$N/n/mem_p$p > /dev/null || st=DIFFERS
  cmp -s $O/$N/b/p$p.judge $O/$N/n/p$p.judge || st=DIFFERS
  [ "$(cat $O/$N/b/p$p.rc)" = "$(cat $O/$N/n/p$p.rc)" ] || st=DIFFERS
  [ "$(grep -v '^gensim: ' $O/$N/b/p$p.err | md5sum)" = "$(grep -v '^gensim: ' $O/$N/n/p$p.err | md5sum)" ] || st=DIFFERS
  printf '%s\tp%s\t%s\tjudge=%s\tlog=%s\tmem=%s\trc=%s\trun_b=%s\trun_n=%s\tbuild_b=%s\tbuild_n=%s\n' "$N" "$p" "$st" \
    "$(head -1 $O/$N/n/p$p.judge | tr ' ' '_' | cut -c1-100)" "$(md5sum < $O/$N/n/p$p.log | cut -c1-10)" \
    "$(cat $O/$N/n/mem_p$p/* 2>/dev/null | md5sum | cut -c1-10)" "$(cat $O/$N/n/p$p.rc)" "$(tail -1 $O/$N/b/p$p.time)" "$(tail -1 $O/$N/n/p$p.time)" \
    "$(tail -1 $O/$N/b/build.time)" "$(tail -1 $O/$N/n/build.time)" | tee -a $O/ab_dyn.tsv
done
rm -f $O/$N/*/delays.bin
