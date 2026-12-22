#!/bin/bash
# cmpstep.sh GS_TASK REF FARMTASK O [RCFILE] -- T268 audit harness: run gs_task.sh's OWN compare step (verbatim line
# ranges cut from GS_TASK at run time: log/note/tm helpers 60-68, counters 245-246, cmprun 261-277, the run loop
# 278-292, the edge step 308-311 and the status decision 372-374) on a copy of a landed farm task.  Only the simulation
# is stubbed: runone() copies the generator's kept outputs (FARMTASK/g/R_mK/{verdict.txt,benchres.txt}) into O/g/R_mK;
# its tail (rc.txt, verdict.txt -> verdict.refused.txt on rc 4) is gs_task.sh's.  rc per run: RCFILE lines "R_mK RC"
# (default 0); a run with no verdict.txt in FARMTASK (refused on the farm) gets rc 4 and the verdict "REFUSED".  Rungs:
# O/g/R/ok is made for every rung that has a run (as if built).  Traces are not part of this harness (TD=TN=0).
# Prints: rows.tsv, edge.txt, the status gs_task.sh would write, and the notes.
set -uo pipefail
GS=$1; REF=$(readlink -f "$2"); FT=$(readlink -f "$3"); O=$4; RCF=${5:-/dev/null}
rm -rf "$O"; mkdir -p "$O/g"; O=$(cd "$O" && pwd)
SU=$(cd "$(dirname "$GS")" && pwd)
EXP=/dev/null; ME=""
cut_() { sed -n "$1,$2p" "$GS"; }
eval "$(cut_ 60 68)"
: > "$O/cost.tsv"
# stub of the simulation (runone's first half); the tail is copied from gs_task.sh's runone (lines 251-259)
runone() {
  local r=$1 m=$2 tb=$3 W=$O/g/$1 X=$O/g/$1_m$2 rc
  mkdir -p "$X"
  if [ -f "$FT/g/${r}_m$m/verdict.txt" ]; then cp "$FT/g/${r}_m$m/verdict.txt" "$X/run.verdict"; rc=0
  else echo "REFUSED" > "$X/run.verdict"; rc=4; fi
  cp "$FT/g/${r}_m$m/benchres.txt" "$X/benchres.src" 2>/dev/null || : > "$X/benchres.src"
  o=$(awk -v k="${r}_m$m" '$1 == k {print $2}' "$RCF"); [ -n "$o" ] && rc=$o
  printf 'run:%s_m%s\t0\t0\t0\t%s\n' "$r" "$m" "$rc" >> "$O/cost.tsv"
  rc=$(tail -1 "$O/cost.tsv" | cut -f5)                       # = gs_task.sh line 251
  echo "$rc" > "$X/rc.txt"                                    # = line 252
  cp "$X/run.verdict" "$X/verdict.txt"                        # stands for line 255 (verdict.py on run.log)
  cp "$X/benchres.src" "$X/benchres.txt"                      # stands for line 256 (the grep of run.log)
  [ "$rc" = 4 ] && mv "$X/verdict.txt" "$X/verdict.refused.txt"   # = line 259
}
tbatch() { echo 62784; }
for r in $(sed -n 's/^run \([^ ]*\)_m[0-9] .*/\1/p' "$REF" | sort -u); do mkdir -p "$O/g/$r"; touch "$O/g/$r/ok"; done
eval "$(cut_ 245 246)"
eval "$(cut_ 261 277)"
eval "$(cut_ 278 292)"
eval "$(cut_ 308 311)"
TD=0; TN=0; NC=0
eval "$(cut_ 372 374)"
echo "== rows.tsv"; cut -f1-5 "$O/rows.tsv" | cut -c1-200
echo "== edge.txt"; cat "$O/edge.txt"
echo "== notes"; cat "$O/notes.txt" | cut -c1-300
echo "== STATUS $ST (runs same $NS, differ $ND, unchecked $NN, verdict_only $VO, edge_same $ES)"
