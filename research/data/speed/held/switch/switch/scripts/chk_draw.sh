#!/bin/bash
# chk_draw.sh ARM ROUTE D VEC EXP KEY [MEMEXP] -- one suite_one-style draw (GATE_RUNTS=1, draw:KEY) of the route copy
# $WD/routes/ROUTE/hw through bench_gate.sh in THIS worktree: ARM=vvp -> the base's bench_gate.sh + timing wrappers only
# (bench_gate_vvp_timed.sh, gen_flow's), ARM=gen -> the switched bench_gate.sh (gensim.sh, -O1, newest generator).
# Output $WD/routes/ROUTE/ARM/dKEY{,.out,.time,.verdict}. Both arms run in the same worktree, so the paths the bench prints
# are the same bytes (no normalization).
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; WD=$SHARED/helpers/gen_switch; WT=$WD/wt
ARM=$1; RT=$2; D=$3; VEC=$4; EXP=$5; KEY=$6; ME=${7:-}
HW=$WD/routes/$RT/hw; O=$WD/routes/$RT/$ARM/d$KEY
rm -rf $O; mkdir -p $O
S=bench_gate.sh; [ $ARM = vvp ] && S=bench_gate_vvp_timed.sh
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/gen_switch SHARED
/usr/bin/time -f "%e %U %S %M" -o $O.time env GATE_RUNTS=1 ${ME:+GATE_MEMEXP=$ME} $WT/research/tools/eventgraph/$S $HW $D $O $VEC $EXP draw:$KEY > $O.out 2>&1
echo "rc $?" >> $O.time
tail -1 $O.out > $O.verdict
