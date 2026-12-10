#!/bin/bash
# gsplit_val.sh HW DESIGN SEED VECFILE EXPFILE OUT [MEMEXP] -- research/tools/glsfast/glsval.sh's comparison for the split
# GLS (research/tools/gsplit/gsplit.py, build_ps.sh GLS_SPLIT=1) on a route that is already built (HW: the route's
# bit / sdf / routed JSON, e.g. glsval's rebuilt hw_new): ONE m50 draw (bench_gate_m50.sh, K = 10000 + 100 SEED + 1,
# GATE_RUNTS=1, GATE_MEMEXP when given) twice at the same time on the same route: base (this tree: glsfast) and split
# (GLS_SPLIT=1).  Compared as glsval.sh does: the verdict line and every BENCH* / RUNT* / MEMPORT* / RAMB18 line of
# run.log.  Prints: SEED same t_base_s t_split_s verdict(base)
set -uo pipefail
HW=$(cd "$1" && pwd); D=$2; S=$3; V=$(readlink -f "$4"); EXP=$(readlink -f "$5"); mkdir -p "$6"; W=$(cd "$6" && pwd); ME=${7:-}
R=$(cd "$(dirname "$0")/../../.." && pwd)
KD=$(( 10000 + 100 * S + ${GSPLIT_J:-1} ))   # GSPLIT_J: the draw j of the route (glsval: 1)
one() {   # one NAME SPLIT: the draw into W/NAME; writes W/NAME.wall
  local t0; t0=$(date +%s)
  ( cd "$R" && [ -n "$ME" ] && export GATE_MEMEXP=$ME
    GLS_SPLIT=$2 GATE_RUNTS=1 research/tools/corner/bench_gate_m50.sh "$HW" "$D" "$W/$1" "$V" "$EXP" "$KD" < /dev/null 2>&1 | tail -1 ) > "$W/$1.verdict"
  echo $(( $(date +%s) - t0 )) > "$W/$1.wall"
}
lines() { grep -E '^(BENCH|RUNT|MEMPORT|RAMB18)' "$W/$1/env/run.log" 2>/dev/null; }
one base 0 & one split 1 & wait
if [ -s "$W/base/env/run.log" ] && cmp -s <(lines base) <(lines split) && cmp -s "$W/base.verdict" "$W/split.verdict"; then s=IDENTICAL; else s=DIFFERENT; fi
printf '%s\t%s\t%s\t%s\t%s\n' "$S" "$s" "$(cat "$W/base.wall")" "$(cat "$W/split.wall")" "$(cut -c1-160 "$W/base.verdict")" | tee -a "$W/rows.tsv"
