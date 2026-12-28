#!/usr/bin/env bash
# gls.sh NAME HWDIR K OUT "COLS" -- the flow's judge (research/tools/eventgraph/bench_gate.sh) at each bench_gate corner in
# COLS (min = FAST_MIN every arc, worst, max = SLOW_MAX every arc), each run with the per-storage bundling monitor
# (research/tools/regionmon/capmon.sh: gen_cap_mon.py = gen_stage_mon.py + every load capture latch, via PS_MON_GEN; passive, prints to stagemon.log) and the
# kernel-window monitor (on in every bench_gate run), GATE_ANNOTATE=1 (annot_gate.py: ANNOTATE_DONE + SDF warning count).
# Vectors / expected values as kwin.sh (sosize) and suite_one.sh make them, from the C (oracle.sh / kernel_oracle.sh /
# oracle_mem.sh with ORACLE_RUNS = GATE_NRUNS = 2 and GATE_MEMEXP). GATE_STOP_FIRST=1, GATE_TBATCH=1200000 as kwin.sh.
set -uo pipefail
R=/tmp/bot/tmp/wt_sofast_h
n=$1 HW=$2 K=$3 O=$4; COLS=${5:-min worst max}; mkdir -p "$O"; cd "$R"
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/sof_tmp COLUMNS=1000 PYTHONHASHSEED=1
case $K in
  collatz) V=research/data/eventgraph/gate/col18.hex; OR="research/tools/fifteen/kernel_oracle.sh collatz";;
  *) V=kernels/$K/vec.hex; [ -f "$R/$V" ] || V=research/data/suite/vec/$K.hex; OR="research/tools/suite/oracle.sh $K";;
esac
ME=""
if head -1 "$R/$V" | grep -q '^// benchvec'; then
  ORACLE_RUNS=2 ORACLE_MEMOUT="$O/memexp.txt" research/tools/suite/oracle_mem.sh "$K" "$V" > "$O/exp.txt" 2> "$O/oracle.err" || { echo "$n NO-ORACLE"; exit 1; }
  ME=$O/memexp.txt
else
  $OR < "$V" > "$O/exp.txt" 2> "$O/oracle.err" || { echo "$n NO-ORACLE"; exit 1; }
fi
echo "$n vec $V ($(md5sum < $R/$V | cut -c1-8)) exp $(grep -c . $O/exp.txt) lines ($(md5sum < $O/exp.txt | cut -c1-8)) memexp ${ME:+$(grep -c . $ME)}" > "$O/vec.txt"
for c in $COLS; do
  cd=${c/:/_}
  ( [ -n "$ME" ] && export GATE_MEMEXP=$ME
    export GATE_ANNOTATE=1 GATE_STOP_FIRST=1 GATE_TBATCH=1200000
    /usr/bin/time -o "$O/time_$cd.txt" -f "%e s wall %U+%S cpu %M KB" \
      research/tools/regionmon/capmon.sh "$HW" "${K}_bench_gen" "$R/$V" "$O/exp.txt" "$c" "$O/$cd" ) > "$O/$cd.out" 2>&1
  d=$O/$cd
  [ -s $d/cap_$cd.txt ] && cat $d/cap_$cd.txt | sed "s/^/$n /" >> "$O/caplines.txt"
  echo "$n $c | $(tail -1 $d/gate_$cd.txt | cut -c1-300) | $(cat $d/env/$cd.simstamp.txt 2>/dev/null | cut -c1-80) | $(grep -o 'kwin_call_sum_ps=[^ ]*\|kwin_status=[^ ]*' $d/env/$cd/kwin.txt 2>/dev/null | tr '\n' ' ') | $(head -1 $O/time_$cd.txt)" >> "$O/lines.txt"
done
cat "$O/lines.txt"
