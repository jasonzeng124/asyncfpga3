#!/bin/bash
# ours_run2.sh (= ours_run.sh with TREE=root of the tree, default $WD/wt) HW KERNEL VEC EXP W STOP TBATCH [META] -- one edge_task.sh-style judge (margin_gate.sh meas -> bench_gate.sh, the
# switched tree + earlystop patch in $WD/wt) of one rung, with GATE_STOP_FIRST=STOP (1 = the stop, 0 = today's full run).
# Writes W/verdict.txt, W/benchres.txt (edge_task.sh's grep), W/time.txt (wall / user / sys of the whole judge),
# W/run.log + W/gensim.err (copies), W/sim.txt (the generator's own "gensim: N events ... sim time ... s" line).
set -u
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; WD=$SHARED/helpers/earlystop
export TMPDIR=/tmp/bot/tmp/earlystop TC=$SHARED/research_tc/npnr_a18
unset PS_MON_GEN PS_RUNTS PS_BUNDLE GLS_SCATTER GLS_SCATTER_REGION GLS_SDF_BAND_INST NEXTPNR_ASYNC_GRAPH GATE_MEMEXP GATE_STOP_FIRST
HW=$1 K=$2 V=$3 E=$4 W=$5 STOP=$6 TB=$7 M=${8:-0}
pa=""; [ "$M" = 0 ] || pa="+META_SEED=$M"
mkdir -p "$W"; cd ${TREE:-$WD/wt}
[ "$STOP" = 1 ] && export GATE_STOP_FIRST=1
[ -n "${ME:-}" ] && export GATE_MEMEXP=$ME
/usr/bin/time -f "%e %U %S" -o "$W/time.txt" bash -c "GATE_PLUSARGS='$pa' GATE_TBATCH=$TB research/tools/margin/margin_gate.sh '$HW' '$K' '$V' '$E' '$W/meas' meas < /dev/null 2>&1 | tail -1" > "$W/verdict.txt"
grep -E '^(BENCHRES|RUNT|MEMPORT|RAMB18)' "$W/meas/env/run.log" > "$W/benchres.txt" 2>/dev/null
cp "$W/meas/env/run.log" "$W/run.log"; cp "$W/meas/env/gensim.err" "$W/gensim.err" 2>/dev/null
grep '^gensim:' "$W/gensim.err" > "$W/sim.txt" 2>/dev/null
cp "$W/meas/env.timing.tsv" "$W/timing.tsv" 2>/dev/null
echo "$(date -u +%FT%TZ) done STOP=$STOP $(cat "$W/time.txt"): $(head -1 "$W/verdict.txt" | cut -c1-200)"
