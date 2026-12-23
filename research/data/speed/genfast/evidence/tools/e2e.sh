#!/bin/bash
# e2e.sh OUT SIDE RUNG... -- the judge's whole per-rung cost, end to end: margin_gate.sh (meas corner, GATE_STOP_FIRST=1, as
# edge_task.sh's judge) on fresh copies of the digitsum s4 x2 rungs' HW dirs, one GENSIM_CACHE per side shared by its
# rungs (edge_task.sh's layout). SIDE b = the baseline worktree (wtb), n = the patched one (wt). Rows: rung, wall/user/sys
# of the whole call (children included), the verdict line.
set -u
O=$1; SIDE=$2; shift 2; S=/tmp/bot/tmp/genfast
[ $SIDE = b ] && R=$S/wtb || R=$S/wt
export TC=/orcd/scratch/orcd/012/zjason/afpga/shared/research_tc/npnr_a18 TMPDIR=$S GENSIM_CACHE=$O/$SIDE/gsc
mkdir -p $O/$SIDE
for r in "$@"; do
  H=$O/$SIDE/h/$r; rm -rf $H; mkdir -p $H
  src=/tmp/bot/tmp/earlystop/ds/gs/h/$r
  for f in digitsum_bench_gen.bit digitsum_bench_gen.fasm digitsum_bench_gen.sdf digitsum_bench_gen_routed.json ffmux.txt md5.txt; do cp $src/$f $H/; done
  tb=78624; [ $r = ship ] && tb=1200000
  W=$O/$SIDE/g/$r; rm -rf $W
  /usr/bin/time -f '%e %U %S' -o $O/$SIDE/$r.time env GATE_STOP_FIRST=1 GATE_TBATCH=$tb $R/research/tools/margin/margin_gate.sh \
    $H digitsum $S/vec/digitsum.hex $S/envs/digitsum_s4_x2_ship/exp.txt $W meas < /dev/null > $O/$SIDE/$r.verdict 2>&1
  printf '%s\t%s\t%s\t%s\n' $SIDE $r "$(cat $O/$SIDE/$r.time | tail -1)" "$(tail -1 $O/$SIDE/$r.verdict | cut -c1-200)" >> $O/e2e.tsv
done
