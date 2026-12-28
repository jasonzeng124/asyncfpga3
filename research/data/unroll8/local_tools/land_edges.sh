#!/bin/bash
# land_edges.sh REQ TASK... -- copy a landed farm edge task (u8edge_u8f / u8g / u8h ...) from origin/claude/cluster to
# research/data/unroll8/farm/edge_K_sS, after checking that its rebuilt sdf is the spec's (edge_tasks.txt names the spec).
# Prints the result line; refuses (and copies nothing) on an sdf mismatch, a missing result or an oom_kill in its log.
set -u; R=/tmp/bot/repo; cd $R; REQ=$1; shift; PART=${REQ#u8edge_}; PART=${PART%m}
for T in "$@"; do
  SPEC=$(grep -v '^#' research/data/unroll8/edge_tasks.txt | awk -F'\t' -v p="$PART" '$1 == p {print $2}' | sed -n "${T}p")
  [ -n "$SPEC" ] || { echo "$REQ/$T: no spec line"; continue; }
  K=$(basename $SPEC .spec); RES=$(git show origin/claude/cluster:results/$REQ/$T/result.txt 2>/dev/null)
  [ -n "$RES" ] || { echo "$REQ/$T ($K): no result yet"; continue; }
  OOM=$(git show origin/claude/cluster:results/$REQ/$T/log.txt 2>/dev/null | grep -ci oom_kill)
  SW=$(grep -m1 '^SDF=' $SPEC | cut -d= -f2); SG=$(git show origin/claude/cluster:results/$REQ/$T/rebuild.txt | grep -o 'sdf [0-9a-f]*' | head -1 | cut -d' ' -f2)
  if [ "$OOM" != 0 ] || [ "$SW" != "$SG" ]; then echo "$REQ/$T ($K): REFUSED oom=$OOM sdf spec=$SW rebuilt=$SG :: $RES"; continue; fi
  D=research/data/unroll8/farm/edge_$K; rm -rf $D; mkdir -p $D
  git archive origin/claude/cluster results/$REQ/$T | tar -x -C $D --strip-components=3
  echo "$REQ/$T ($K) -> $D :: $RES"
done
