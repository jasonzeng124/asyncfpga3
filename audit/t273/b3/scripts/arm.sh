#!/bin/bash
# arm.sh WT HW K NAME CPU [ENV=VAL...] -- auditor: margin_gate.sh smax arm (kw_task's smax step: GATE_STOP_FIRST=1, TBATCH 1.2 ms)
WT=$1; HW=$2; K=$3; N=$4; CPU=$5; shift 5
O=/tmp/bot/t273/b3/gls/$N; rm -rf "$O"; mkdir -p "$O"
export TMPDIR=/tmp/bot/t273/b3/tmp
( cd "$WT" && env "$@" GENSIM_CACHE=/tmp/bot/t273/b3/gls/bin_$K GATE_TBATCH=1200000 taskset -c $CPU \
    research/tools/margin/margin_gate.sh "$HW" "$K" "$WT/kernels/$K/vec.hex" "$WT/kernels/$K/vec.exp" "$O" smax < /dev/null > "$O/verdict.txt" 2>&1 )
echo "done $(head -1 $O/verdict.txt | cut -c1-200)" > "$O/done.txt"
