#!/usr/bin/env bash
# plain.sh NAME HWDIR K -- the flow's judge without any monitor (bench_gate.sh at min / worst / max, the compiled simulator
# gensim, GATE_ANNOTATE=1, GATE_STOP_FIRST=1), the same vectors / expected values as gls.sh: the verdicts must equal the
# monitored (vvp-fallback) runs' if the monitors are passive.
set -uo pipefail
R=/tmp/bot/tmp/wt_sofast_h; n=$1 HW=$2 K=$3; O=/tmp/bot/tmp/sof/plain/$n; mkdir -p $O; cd $R
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/sof_tmp COLUMNS=1000 PYTHONHASHSEED=1
SRC=/tmp/bot/tmp/sof/res/$n; V=$(sed -n 's/^[^ ]* vec \([^ ]*\) .*/\1/p' $SRC/vec.txt)
for c in min worst max; do
  ( [ -s $SRC/memexp.txt ] && export GATE_MEMEXP=$SRC/memexp.txt
    export GATE_ANNOTATE=1 GATE_STOP_FIRST=1 GATE_TBATCH=1200000
    research/tools/eventgraph/bench_gate.sh "$HW" "${K}_bench_gen" "$O/w" "$R/$V" "$SRC/exp.txt" $c ) > $O/$c.txt 2>&1
  echo "$n $c | $(tail -1 $O/$c.txt | cut -c1-200) | $(cut -c1-60 $O/w/$c.simstamp.txt 2>/dev/null) | $(grep -o 'kwin_call_sum_ps=[0-9]*' $O/w/$c/kwin.txt 2>/dev/null)" >> $O/lines.txt
done
cat $O/lines.txt
