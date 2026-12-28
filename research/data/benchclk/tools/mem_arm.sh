#!/bin/bash
# mem_arm.sh WT NAME: margin_gate.sh smax on test_memory_12 s3 x2 with kw_task.sh's gate() settings (GATE_MEMEXP from the C)
set -uo pipefail
WT=$1; n=$2; X=/tmp/bot/tmp/benchclk/mem; HW=/tmp/bot/tmp/benchclk/bq/hw/bq_test_memory_12_3; V=/tmp/bot/tmp/wt_benchclk/research/data/suite/vec/test_memory_12.hex
rm -rf "$X/$n"; mkdir -p "$X/$n"
cd "$WT" && GATE_MEMEXP=$X/memexp.txt GENSIM_CACHE=$X/bin GATE_STOP_FIRST=1 GATE_TBATCH=1200000 research/tools/margin/margin_gate.sh "$HW" test_memory_12 \
  "$V" "$X/exp.txt" "$X/$n" smax < /dev/null > "$X/$n/verdict.txt" 2>&1
echo "$n: $(head -1 "$X/$n/verdict.txt" | cut -c1-300) | $(grep -o 'kwin=[^ ]*\|lat_call_sum_ns=[^ ]*\|lat_runs_differ=[^ ]*' "$X/$n/env/kwin.txt" | tr '\n' ' ')"
grep -h '^BENCHSTA' "$X/$n/env/bench_sta.txt" 2>/dev/null
grep '^BENCHRES' "$X/$n/env/run.log" | cut -c1-200
grep -E '^(BENCHMEM|MEMSTAT)' "$X/$n/env/run.log" | head -6 | cut -c1-200
