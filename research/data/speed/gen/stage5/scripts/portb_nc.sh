#!/bin/bash
# portb_nc.sh -- netlist-edit negative control on the port B route ($WD/pb/env/draw_1): every PORTB=1 RAMB18's TSU_DIB
# -> 20000 ps (any DIB change within 20 ns of a port B edge is a SETUP violation), run_nc.vvp compiled as build_ps.sh
# compiles run_baked.vvp, the generator built from the edited netlist; both on bench_gate's command; run.log compared,
# and against the unedited run.
WD=$SHARED/helpers/gen_s5; R=$WD/wt; E=$WD/pb/env/draw_1; O=$WD/pb/nc; mkdir -p $O; export TMPDIR=/tmp/bot/tmp/gen_s5
GLS=$R/cells/gls; PS=$GLS/ps; VEC=$R/kernels/fill/vec.hex
sed -E '/RAMB18E1_RAMB18E1 #\(.*\.PORTB\(1\)/ s/\.TSU_DIB\([0-9]+\)/.TSU_DIB(20000)/' $E/netlist_split.v > $E/netlist_split_nc.v
echo "edited cells: $(grep -c 'TSU_DIB(20000)' $E/netlist_split_nc.v)" > $O/verdicts.txt
( cd $E && iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I$GLS -I. -o run_nc.vvp $PS/tb_ps.v netlist_split_nc.v $GLS/prims.v $PS/ps7_bench.v 2>&1 | grep -v 'procedural continuous' > $O/compile.log )
ARGS="+FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$VEC +MEMDUMP=1 +TBATCH=1200000 +TEND=2000000000"
( cd $E && /usr/bin/time -f "%e %U" -o $O/vvp.time vvp run_nc.vvp $ARGS > $O/vvp.log 2>&1 )
GENSIM_PORTB=1 $R/research/data/speed/gen/build.sh $E/netlist_split_nc.v $O/gs > $O/gs_build.log 2>&1
mkdir -p $O/gsrun; ( cd $O/gsrun && GENSIM_BENCH_SRC=$PS/ps7_bench.v $O/gs/gensim -d $O/gs/delays.bin $ARGS > $O/gs.log 2> $O/gs.err )
echo "nc: vvp $(grep -c . $O/vvp.log) lines, $(grep -c 'RAMB18' $O/vvp.log) RAMB18 lines; gensim = vvp: $(cmp -s $O/vvp.log $O/gs.log && echo SAME || echo DIFF); edited vs unedited vvp: $(cmp -s $O/vvp.log $WD/pb/vvp.log && echo SAME || echo DIFFERENT)" >> $O/verdicts.txt
echo DONE >> $O/verdicts.txt
