#!/bin/bash
# arm_tm12.sh NAME CPU [ENV=VAL...] -- auditor: margin_gate.sh smax on test_memory_12 s3 x2 (own rebuild, fasm 5d928f9d), kw_task gate() settings;
# oracle files = research's exp.txt / memexp.txt (their C); the oracle-free check is the A/B of the result lines between arms
N=$1; CPU=$2; shift 2
WT=/tmp/bot/t273/b3/rs; HW=/tmp/bot/t273/b3/bq/hw/bq_test_memory_12_3; O=/tmp/bot/t273/b3/gls/$N; rm -rf "$O"; mkdir -p "$O"
X=$WT/research/data/benchclk/test_memory_12_s3
export TMPDIR=/tmp/bot/t273/b3/tmp
( cd "$WT" && env "$@" GATE_MEMEXP=$X/memexp.txt GENSIM_CACHE=/tmp/bot/t273/b3/gls/bin_tm12 GATE_STOP_FIRST=1 GATE_TBATCH=1200000 taskset -c $CPU \
    research/tools/margin/margin_gate.sh "$HW" test_memory_12 "$WT/research/data/suite/vec/test_memory_12.hex" $X/exp.txt "$O" smax < /dev/null > "$O/verdict.txt" 2>&1 )
echo "done $(head -1 $O/verdict.txt | cut -c1-200)" > "$O/done.txt"
