#!/bin/bash
# post.sh K RUNG [CALL] -- after trace_one.sh: every hop of one call's critical chain (rawhops.py -> rawhops_cCALL.txt) and
# its split by hop kind (kinds.py -> kinds_cCALL.txt), in $WD/gls/K_s1_RUNG.
WD=$SHARED/helpers/valslow2; K=$1; R=$2; C=${3:-0}; G=$WD/gls/${K}_s1_$R; RJ=$WD/rung/${K}_s1/$R/${K}_bench_gen_routed.json
python3 $WD/keep/rawhops.py $G $RJ $C > $G/rawhops_c$C.txt 2> $G/rawhops_c$C.err
python3 $WD/keep/kinds.py $G/rawhops_c$C.txt > $G/kinds_c$C.txt
head -12 $G/kinds_c$C.txt
