#!/bin/bash
# analyze38.sh K RUNG CALL REGION DYNEST DYN_EDGE_NS -- after trace_one.sh (gls/K_s1_RUNG): per-call windows vs Dynamatic
# (windows38.py), the GLS fit (fit38.py), every rise of REGION.joined in calltrace call CALL (marks.py: the steady
# interval), that call's whole critical chain (rawhops.py), one steady iteration's hops (the chain's hops ending in
# (mark k, mark k+1], k = the middle rise) split by kind (kinds.py), and m11scan.sh -> keep/out/K.* (as varshift's).
WD=$SHARED/helpers/trace38; K=$1; R=$2; C=$3; REG=$4; E=$5; P=$6
G=$WD/gls/${K}_s1_$R; RJ=$WD/rung/${K}_s1/$R/${K}_bench_gen_routed.json; O=$WD/keep/out; mkdir -p $O
cp $G/annotate.txt $O/${K}_s1_$R.annotate.txt; grep latmin $G/run.log > $O/${K}_s1_$R.benchres.txt 2>/dev/null
python3 $WD/keep/windows38.py $K $G $E $P > $O/${K}_s1_$R.windows.txt 2>&1
python3 $WD/keep/fit38.py $K $G/calltrace.txt > $WD/keep/fit_${K}_gls.txt 2>&1
read S D <<< "$(sed -n "s/^call $C: start \([0-9]*\) ps, done \([0-9]*\) ps.*/\1 \2/p" $G/calltrace.txt)"
python3 $WD/keep/marks.py $G $REG.joined $S $D > $O/$K.marks_c$C.txt 2>&1
[ -s $G/rawhops_c$C.txt ] || python3 $WD/keep/rawhops.py $G $RJ $C > $G/rawhops_c$C.txt 2> $G/rawhops_c$C.err
mapfile -t M < <(grep -v '^#' $O/$K.marks_c$C.txt | awk '{print $2}' | tr -d '+')
k=$(( ${#M[@]} / 2 )); a=${M[$k]}; b=${M[$((k + 1))]}
echo "# steady iteration: hops of call $C ending in ($a, $b] ps after its start (rises $k, $((k + 1)) of $REG.joined)" > $O/$K.main_iter_hops.txt
awk -v a=$a -v b=$b '!/^#/ && $1 > a && $1 <= b' $G/rawhops_c$C.txt >> $O/$K.main_iter_hops.txt
python3 $WD/keep/kinds.py $O/$K.main_iter_hops.txt > $O/$K.main_iter_kinds.txt 2>&1
N=$(grep -c "^call" $G/calltrace.txt); $WD/keep/m11scan.sh $K $G $RJ $((N / 2)) > /dev/null 2>&1; cp $G/m11.txt $O/$K.m11.txt 2>/dev/null
echo "$(date -u +%FT%TZ) analyze38 $K $R call $C region $REG: window ($a, $b]" >> $WD/trace.log
