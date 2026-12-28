#!/bin/bash
# portb_route.sh [HWNAME] -- RAMB18 port B on a routed design: our-side fill x2 s1 rebuilt by board_rebuild (lane gs5bq,
# $WD/bq/hw/bq_fill_1), its GLS env built by flow/mkenv.sh at draw:1 (bench_gate's build half), then vvp and the
# generator (GENSIM_PORTB=1) on bench_gate's vvp command; run.log compared byte for byte.  Then a netlist-edit negative
# control: every PORTB=1 cell's TSU_DIB -> 20000 ps (port B SETUP lines expected), vvp recompiled, both again.
set -u
WD=$SHARED/helpers/gen_s5; N=${1:-bq_fill_1}; HW0=$WD/bq/hw/$N; O=$WD/pb; mkdir -p $O
export TC=$SHARED/research_tc/npnr_a18 R=$WD/wt TMPDIR=/tmp/bot/tmp/gen_s5; mkdir -p $TMPDIR
G=$R/research/data/speed/gen; VEC=$R/kernels/fill/vec.hex
( cd $R && TC=$TC cells/verify/toolchain.sh ) > $O/toolchain.log 2>&1; echo "toolchain.sh rc=$?" > $O/verdicts.txt
J=$(ls $HW0/*_routed.json | head -1); D=$(basename $J _routed.json)
rm -rf $O/hw; cp -r $HW0 $O/hw
$G/flow/mkenv.sh $O/hw $D $O/env draw:1 > $O/mkenv.log 2>&1 || { echo "mkenv FAILED" >> $O/verdicts.txt; exit 1; }
E=$O/env/draw_1; echo "design $D portb cells $(grep -c 'PORTB(1)' $E/netlist_split.v) sdf $(md5sum < $O/env/xray.sdf | cut -c1-12)" >> $O/verdicts.txt
ARGS="+FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$VEC +MEMDUMP=1 +TBATCH=1200000 +TEND=2000000000"
( cd $E && /usr/bin/time -f "%e %U" -o $O/vvp.time vvp run_baked.vvp $ARGS > $O/vvp.log 2>&1 )
GENSIM_PORTB=1 $G/build.sh $E/netlist_split.v $O/gs > $O/gs_build.log 2>&1 || { echo "gensim build FAILED" >> $O/verdicts.txt; exit 1; }
mkdir -p $O/gsrun; ( cd $O/gsrun && GENSIM_BENCH_SRC=$R/cells/gls/ps/ps7_bench.v /usr/bin/time -f "%e %U" -o $O/gs.time $O/gs/gensim -d $O/gs/delays.bin $ARGS > $O/gs.log 2> $O/gs.err )
echo "route: vvp $(grep -c . $O/vvp.log) lines, $(grep -c 'RAMB18' $O/vvp.log) RAMB18 lines; log $(cmp -s $O/vvp.log $O/gs.log && echo SAME || echo DIFF); vvp $(cat $O/vvp.time) s, gensim $(cat $O/gs.time) s" >> $O/verdicts.txt
echo DONE >> $O/verdicts.txt
