#!/bin/bash
# arm_xs2.sh NAME CPU [ENV=VAL...] -- auditor: margin_gate.sh smax on xorshift s2 (own rebuild, fasm 38e83f94), kw_task gate() settings
N=$1; CPU=$2; shift 2
WT=/tmp/bot/t273/b3/rs; HW=/tmp/bot/t273/b3/bq/hw/bq_xorshift_2; O=/tmp/bot/t273/b3/gls/$N; rm -rf "$O"; mkdir -p "$O"
export TMPDIR=/tmp/bot/t273/b3/tmp
( cd "$WT" && env "$@" GENSIM_CACHE=/tmp/bot/t273/b3/gls/bin_xorshift GATE_STOP_FIRST=1 GATE_TBATCH=1200000 taskset -c $CPU \
    research/tools/margin/margin_gate.sh "$HW" xorshift "$WT/research/data/eventgraph/gate/xor19.hex" /tmp/bot/repo/audit/t272/a1/oracle/xorshift19.exp "$O" smax < /dev/null > "$O/verdict.txt" 2>&1 )
echo "done $(head -1 $O/verdict.txt | cut -c1-200)" > "$O/done.txt"
