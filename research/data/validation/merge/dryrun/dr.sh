#!/bin/bash
# dr.sh CHECKOUT BODY TASK TAG [ENV=VAL...] -- one local dry run of a request body as the farm runs it (from CHECKOUT's root,
# TASK / OUT / RUNS / SHARED / JOBS set; suite_x4.sh stubbed in CHECKOUT's commit: stub_suite_x4.sh). Prints the stub's
# record and result.txt. Writes $DRY/TAG/. Like research/data/v32/dryrun/dryrun.sh.
C=$1; BODY=$2; T=$3; TAG=$4; shift 4
DRY=${DRY:-/tmp/bot/tmp/joinrecut/dry}; o=$DRY/$TAG; rm -rf "$o"; mkdir -p "$o/out" "$o/runs"
( export TASK=$T OUT=$o/out RUNS=$o/runs SHARED=${SHARED} JOBS=2 TMPDIR=/tmp/bot/tmp/joinrecut JR_DRYLOG=$o/stub.log
  for kv in "$@"; do export "$kv"; done
  cd "$C" && bash "$BODY" > "$o/stdout.txt" 2>&1; echo "exit $?" >> "$o/stdout.txt" )
# the fof / dv3 arms make $RUNS/wt_*: a worktree of CHECKOUT's repo; remove it so the clone stays clean
for w in "$o"/runs/wt_*; do [ -d "$w" ] && { rm -rf "$w"; git -C "$C" worktree prune; }; done
echo "=== $TAG: $(basename "$BODY") task $T at $(git -C "$C" log -1 --format='%h %s' | cut -c1-60); $(date -u +%FT%TZ)"
echo "--- stub record:"; cat "$o/stub.log" 2>/dev/null | sed 's/^/  /'
echo "--- result.txt: $(cat "$o/out/result.txt" 2>/dev/null | tr '\n' ' ')"
