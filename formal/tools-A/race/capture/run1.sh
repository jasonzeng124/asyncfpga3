#!/bin/bash
# run1.sh ROUTE MDIR IDX C U
R=$1; M=$2; I=$3; C=$4; U=$5; mkdir -p $R
timeout 1200 python3 /tmp/a-work/close/lean_closerace.py $M "$C" "$U" --out $R/c$I.lean --ns Formal.Band.Inst.CloseAll.${R}_c$I --kappa 1/20 --slices 4 --top 1 --desc "$R: capture race of $C from $U." > $R/c$I.log 2>&1
echo "$R|$I|$C|$U|$(grep -E '^wrote|NOT|REFUSED|Error|Traceback' $R/c$I.log | tail -1)|$(grep -o 'U high >= [0-9]* ps' $R/c$I.log | head -1)" >> results.txt
