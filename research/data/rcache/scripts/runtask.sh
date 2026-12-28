#!/bin/bash
# runtask.sh TREE REQUEST TASK TAG -- run a farm request body as the farm does (cwd = TREE, TASK OUT RUNS JOBS set),
# CPU (user+sys of the body and every waited-for child) and wall into $WD/runs/TAG/time.txt with the load average.
set -u
TREE=$1; RQ=$2; TASK=$3; TAG=$4
WD=$SHARED/helpers/rcache; D=$WD/runs/$TAG; rm -rf "$D"; mkdir -p "$D/out"
export TMPDIR=/tmp/bot/tmp/rcache/tmp_$TAG; rm -rf "$TMPDIR"; mkdir -p "$TMPDIR"
RUNS=/tmp/bot/tmp/rcache/runs_$TAG; rm -rf "$RUNS"; git -C "$TREE" worktree prune; mkdir -p "$RUNS"
cd "$TREE" || exit 1
L0=$(cut -d' ' -f1-3 /proc/loadavg); T0=$(date -u +%FT%TZ)
TIMEFORMAT='%R %U %S'
{ time env TASK=$TASK OUT=$D/out RUNS=$RUNS JOBS=${RJOBS:-2} bash "$RQ" > "$D/body.log" 2>&1 ; } 2> "$D/time.raw"
L1=$(cut -d' ' -f1-3 /proc/loadavg)
read -r w u s < <(tail -1 "$D/time.raw")
echo "tag=$TAG request=$RQ task=$TASK tree=$TREE start=$T0 end=$(date -u +%FT%TZ) wall_s=$w user_s=$u sys_s=$s cpu_s=$(python3 -c "print(round($u+$s,1))") load_start=\"$L0\" load_end=\"$L1\" JOBS=${RJOBS:-2}" > "$D/time.txt"
cat "$D/time.txt"
