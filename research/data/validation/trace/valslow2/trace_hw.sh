#!/bin/bash
# trace_hw.sh K HWDIR VEC NAME -- meas_dump.sh (GLS at the edge judge's corner) + calltrace.py on any route dir holding
# K_bench_gen.{bit,sdf} and _routed.json (here: an ffm ship route, bqf/K_s1/hw/bq_K_1, or a v30 rung) -> $WD/gls/NAME
WD=$SHARED/helpers/valslow2; K=$1; H=$2; VEC=$3; G=$WD/gls/$4; mkdir -p $G
cd $WD/wt
TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/valslow2 $WD/keep/meas_dump.sh $H $K $VEC $G > $G/meas_dump.out 2>&1
python3 $WD/keep/calltrace.py $G $H/${K}_bench_gen_routed.json > $G/calltrace.txt 2> $G/calltrace.err
python3 $WD/keep/calltrace.py $G $H/${K}_bench_gen_routed.json --hops --calls 0,1 > $G/calltrace_hops.txt 2>&1
python3 $WD/keep/rawhops.py $G $H/${K}_bench_gen_routed.json 0 > $G/rawhops_c0.txt 2> $G/rawhops_c0.err
python3 $WD/keep/kinds.py $G/rawhops_c0.txt > $G/kinds_c0.txt
echo "$(date -u +%FT%TZ) trace_hw $K $H -> $4 done: $(cat $G/annotate.txt 2>/dev/null)" >> $WD/trace.log
