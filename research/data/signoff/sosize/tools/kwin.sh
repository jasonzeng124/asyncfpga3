#!/usr/bin/env bash
# kwin.sh NAME HWDIR K OUT -- the kernel window at SLOW_MAX (margin_gate.sh smax: every arc at SLOW_MAX, the flow's judge
# bench_gate.sh with the kernel-window monitor), vectors and expected values as suite_one.sh makes them (from the C)
set -uo pipefail
. /tmp/bot/tmp/ss/tools/so_env.sh
R=/tmp/bot/tmp/wt_sosize; n=$1 HW=$2 K=$3 O=$4; mkdir -p "$O"; cd "$R"
case $K in
  collatz) V=research/data/eventgraph/gate/col18.hex; OR="research/tools/fifteen/kernel_oracle.sh collatz";;
  *) V=kernels/$K/vec.hex; [ -f "$R/$V" ] || V=research/data/suite/vec/$K.hex; OR="research/tools/suite/oracle.sh $K";;
esac
if head -1 "$R/$V" | grep -q '^// benchvec'; then
  ORACLE_RUNS=${GATE_NRUNS:-2} ORACLE_MEMOUT="$O/memexp.txt" research/tools/suite/oracle_mem.sh "$K" "$V" > "$O/exp.txt" 2> "$O/oracle.err" || { echo "$n NO-ORACLE"; exit 1; }
  export GATE_MEMEXP=$O/memexp.txt
else
  $OR < "$V" > "$O/exp.txt" 2> "$O/oracle.err" || { echo "$n NO-ORACLE"; exit 1; }
fi
GATE_STOP_FIRST=1 GATE_TBATCH=1200000 /usr/bin/time -o "$O/time.txt" -f "%e s wall %U+%S cpu" \
  research/tools/margin/margin_gate.sh "$HW" "$K" "$R/$V" "$O/exp.txt" "$O/w" smax > "$O/verdict.txt" 2>&1
echo "$n $(tail -1 "$O/verdict.txt" | cut -c1-80) | $(grep -o 'kwin_call_sum_ps=[^ ]*' "$O/w/env/kwin.txt" 2>/dev/null) $(grep -o 'kwin_status=[^ ]*' "$O/w/env/kwin.txt" 2>/dev/null) | $(cat "$O/time.txt" | tr '\n' ' ')"
