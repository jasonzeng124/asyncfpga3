#!/bin/bash
# dr3.sh CHECKOUT BODY TASK TAG DRY -- one local dry run of a request body as the farm runs it (from CHECKOUT's root, TASK / OUT /
# RUNS / SHARED / JOBS set; the per-kernel step stubbed in CHECKOUT's commit: stub_step.sh). CHECKOUT is reset to its commit
# first (git checkout -f, git clean -fdqx), as a farm task's fresh checkout. Prints the stub's record and result.txt.
# Writes DRY/TAG/ (task OUT, RUNS, the stub's record). joinrecut's dr.sh with the reset added and no DRY knob.
C=$1; BODY=$2; T=$3; TAG=$4; DRY=$5; [ -n "$DRY" ] || { echo "usage: dr3.sh CHECKOUT BODY TASK TAG DRY"; exit 2; }
o=$DRY/$TAG; rm -rf "$o"; mkdir -p "$o/out" "$o/runs"
git -C "$C" checkout -qf HEAD && git -C "$C" clean -fdqx && git -C "$C" worktree prune
( export TASK=$T OUT=$o/out RUNS=$o/runs SHARED=${SHARED} JOBS=2 TMPDIR=${TMPDIR:-/tmp} JR_DRYLOG=$o/stub.log
  cd "$C" && timeout 900 bash "$BODY" > "$o/stdout.txt" 2>&1; echo "exit $?" >> "$o/stdout.txt" )
for w in "$o"/runs/wt_*; do [ -d "$w" ] && { rm -rf "$w"; git -C "$C" worktree prune; }; done
echo "=== $TAG: $(basename "$BODY") task $T at $(git -C "$C" log -1 --format='%h %s' | cut -c1-50)"
echo "--- stub record:"; sed 's/^/  /' "$o/stub.log" 2>/dev/null
echo "--- result.txt: $(cat "$o/out/result.txt" 2>/dev/null | tr '\n' ' ' | cut -c1-300)"
