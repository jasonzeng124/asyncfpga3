#!/bin/bash
# e2e_draw.sh OUT SIDE K... -- suite draws end to end: bench_gate.sh with column draw:K (suite_one.sh's draw(), without
# GATE_RUNTS: this HW dir has no *_kernel_bench.v for gen_runt_mon.py) on ONE fresh copy of digitsum s4 x2 ship's HW dir
# per side, draws in order (the first misses gls_cache and the binary cache, the rest hit them, as a suite's draws of one
# route). SIDE b = baseline tree (wtb), n = patched (wt). Rows: side, draw, wall/user/sys of the whole call, verdict.
set -u
O=$1; SIDE=$2; shift 2; S=/tmp/bot/tmp/genfast
[ $SIDE = b ] && R=$S/wtb || R=$S/wt
export TC=/orcd/scratch/orcd/012/zjason/afpga/shared/research_tc/npnr_a18 TMPDIR=$S
unset GENSIM_CACHE GATE_RUNTS
H=$O/$SIDE/h; rm -rf $H; mkdir -p $H; src=/tmp/bot/tmp/earlystop/ds/gs/h/ship
for f in digitsum_bench_gen.bit digitsum_bench_gen.fasm digitsum_bench_gen.sdf digitsum_bench_gen_routed.json ffmux.txt md5.txt; do cp $src/$f $H/; done
for k in "$@"; do
  W=$O/$SIDE/d$k; rm -rf $W
  /usr/bin/time -f '%e %U %S' -o $O/$SIDE/d$k.time $R/research/tools/eventgraph/bench_gate.sh $H digitsum_bench_gen $W \
    $S/vec/digitsum.hex $S/envs/digitsum_s4_x2_ship/exp.txt draw:$k < /dev/null > $O/$SIDE/d$k.out 2>&1
  printf '%s\t%s\t%s\t%s\n' $SIDE $k "$(tail -1 $O/$SIDE/d$k.time)" "$(tail -1 $O/$SIDE/d$k.out | cut -c1-200)" >> $O/e2e_draw.tsv
done
