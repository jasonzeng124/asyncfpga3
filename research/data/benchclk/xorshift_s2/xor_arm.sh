#!/bin/bash
# xor_arm.sh WT NAME: margin_gate.sh smax on xorshift s2 x4 (ship bits, fasm 38e83f94) with kw_task.sh's gate() settings
set -uo pipefail
WT=$1; n=$2; X=/tmp/bot/tmp/benchclk/xor; HW=/tmp/bot/tmp/benchclk/bq/hw/bq_xorshift_2
rm -rf "$X/$n"; mkdir -p "$X/$n"
cd "$WT" && env ${XENV:-} GENSIM_CACHE=$X/bin GATE_STOP_FIRST=1 GATE_TBATCH=1200000 research/tools/margin/margin_gate.sh "$HW" xorshift \
  "$WT/research/data/eventgraph/gate/xor19.hex" "$X/xor19.exp" "$X/$n" smax < /dev/null > "$X/$n/verdict.txt" 2>&1
echo "$n: $(head -1 "$X/$n/verdict.txt" | cut -c1-300)"
grep -h '^BENCHSTA' "$X/$n/env/bench_sta.txt" 2>/dev/null
grep '^BENCHRES' "$X/$n/env/run.log" | sed 's/.*batch=\([0-9]*\).*fclk_ps=\([0-9]*\).*n=\([0-9]*\) completed=\([0-9]*\) cycles=\([0-9]*\).*latmin=\([0-9]*\) latmax=\([0-9]*\).*odata=\([0-9a-f]*\) mism_st=\([0-9]*\).*/b\1 fclk=\2 n=\3 compl=\4 cyc=\5 lat=\6\/\7 odata=\8 mism=\9/'
