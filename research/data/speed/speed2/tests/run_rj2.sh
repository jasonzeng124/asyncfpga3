#!/bin/bash
# run_rj2.sh TREE ROUTES TASK OUTDIR RCACHE_DIR RUNSDIR : one rj_task.sh run, profiled, on CPU 55; then the md5s of the
# files the rule read (the judged / untrimmed routed json, the SDF, r/xray.sdf) into OUTDIR/inputs_md5.txt
set -uo pipefail
T=$1; RT=$2; N=$3; O=$4; RC=$5; RU=$6
export TC=$SHARED/research_tc/npnr_a18 COLUMNS=1000 TMPDIR=$TMPDIR
export RCACHE_DIR=$RC RUNS=$RU JOBS=2
unset NEXTPNR_ASYNC_GRAPH
mkdir -p "$O" "$RC" "$RU"
cd "$T" || exit 1
python3 research/tools/prof/phase_prof.py $$ "$O/phases.txt" 2 & PP=$!
/usr/bin/time -f 'TIME wall %e user %U sys %S' taskset -c 55 research/tools/static/rj_task.sh "$RT" "$N" "$O/out" > "$O/rj.log" 2> "$O/time.txt"
kill $PP 2>/dev/null; wait $PP 2>/dev/null
IFS=$'\t' read -r _ _ K S _ < <(grep -v '^#' "$RT" | awk -F'\t' -v t="$N" '$1 == t')
H=$RU/bq/hw/bq_${K}_$S; RD=$RU/bq/r/bq_${K}_$S; D=${K}_bench_gen
( cd / && md5sum "$H/${D}_routed.json" "$H/${D}_routed.untrimmed.json" "$H/$D.sdf" "$H/$D.fasm" "$RD/xray.sdf" 2>&1 | sed "s|$RU/||"
  printf 'xray_tool %s\nFAST_MAX comments in xray.sdf: %s\n' "$(cat "$RD/xray_tool.txt" 2>/dev/null || echo none)" "$(grep -c 'FAST_MAX' "$RD/xray.sdf" 2>/dev/null)" ) > "$O/inputs_md5.txt"
cat "$O/time.txt"
