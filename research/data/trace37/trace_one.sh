#!/bin/bash
# trace_one.sh SPEC K S FARMTASKDIR VEC -- the farm edge rung rebuilt (mkedge.sh, fasm md5 checked), then a full-stack
# GLS dump at the edge judge's corner (meas_dump.sh), then calltrace.py per call. Outputs under $WD/gls/K_sS_RUNG.
WD=$SHARED/helpers/trace37; SPEC=$1; K=$2; S=$3; T=$4; VEC=$5
R=$(sed -n 's/.* edge=\([^ ]*\) .*/\1/p' $T/result.txt | head -1)
cd $WD/wt
$WD/keep/mkedge.sh $SPEC $K $S $T $R
G=$WD/gls/${K}_s${S}_$R; mkdir -p $G
TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/trace37 $WD/keep/meas_dump.sh $WD/rung/${K}_s$S/$R $K $VEC $G > $G/meas_dump.out 2>&1
python3 $WD/keep/calltrace.py $G $WD/rung/${K}_s$S/$R/${K}_bench_gen_routed.json > $G/calltrace.txt 2> $G/calltrace.err
python3 $WD/keep/calltrace.py $G $WD/rung/${K}_s$S/$R/${K}_bench_gen_routed.json --hops --calls 0,1 > $G/calltrace_hops.txt 2>&1
echo "$(date -u +%FT%TZ) trace_one $K s$S $R done: $(cat $G/annotate.txt 2>/dev/null)" >> $WD/trace.log
