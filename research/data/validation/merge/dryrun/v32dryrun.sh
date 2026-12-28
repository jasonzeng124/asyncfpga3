#!/bin/bash
# dryrun.sh CLONE REQUEST_FILE TASK TAG [ENV=VAL...] -- one local dry run of a v32 request body as the farm runs it: from the
# root of CLONE (a private clone at the stand-in head, its flow steps stubbed: suite_x4.sh / suite_one.sh / edge_task.sh
# record what they were handed and exit), with TASK / OUT / RUNS / SHARED / JOBS set as the farm sets them. Prints the task's
# task.txt, the stub's record, result.txt and the OUT file list. Writes $DRY/TAG/.
C=$1; RQF=$2; T=$3; TAG=$4; shift 4
DRY=${DRY:-/tmp/bot/tmp/joinrecut/dry}
o=$DRY/$TAG; rm -rf "$o"; mkdir -p "$o/out" "$o/runs"
( export TASK=$T OUT=$o/out RUNS=$o/runs SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared JOBS=2 TMPDIR=/tmp/bot/tmp/joinrecut V32_DRYLOG=$o/stub.log
  for kv in "$@"; do export "$kv"; done
  cd "$C" && bash "$RQF" > "$o/stdout.txt" 2>&1; echo "exit $?" >> "$o/stdout.txt" )
echo "=== $(basename "$RQF" .sh) task $T ($TAG) at $(git -C "$C" log -1 --format='%h %s' | cut -c1-80); $(date -u +%FT%TZ)"
echo "--- task.txt:"; cat "$o/out/task.txt" 2>/dev/null
echo "--- stub record:"; cat "$o/stub.log" 2>/dev/null
echo "--- result.txt:"; cat "$o/out/result.txt" 2>/dev/null
echo "--- OUT files: $(cd "$o/out" && ls | tr '\n' ' ')"
echo "--- stdout: $(tr '\n' ' ' < "$o/stdout.txt" | cut -c1-300)"
