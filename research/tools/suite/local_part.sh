#!/usr/bin/env bash
# local_part.sh REQUEST KERNEL NAME [VAR=VALUE ...] -- one kernel of a farm suite request (research/cluster/requests/
# REQUEST.sh: a KS=(...) list, "K=${KS[$(( TASK - 1 + OFFSET ))]}; S=SEED"), run on this node by running the request file
# itself, so that the flow is the request's to the letter: its export line, its $SHARED state saving and its resume.
# VAR=VALUE pairs are exported first, so they reach the flow unless the request's own export line sets the same variable
# (then the request's value wins): a local variant of a farm flow, e.g. DRAW_MODEL=m36 CA_CELL_BAND=m36.  Paths: OUT and RUNS under ${LOCAL_PART_ROOT:-/tmp/bot/lp}/NAME/KERNEL_SEED;
# SHARED is pointed at $SHARED/local_parts/NAME (the real $SHARED holds the farm's state; this keeps the two apart),
# which outlives a requeue of the cluster job: run the same command again and the part resumes from its last save
# (the request saves every 5 minutes).  Prints the request's result line (OUT/result.txt) when it ends.
set -uo pipefail
REQ=$1; K=$2; NAME=$3; shift 3
R=$(cd "$(dirname "$0")/../../.." && pwd)
case $REQ in */*) RF=$REQ;; *) RF=$R/research/cluster/requests/$REQ.sh;; esac
[ -f "$RF" ] || { echo "local_part: no request $RF"; exit 2; }
[ -n "${SHARED:-}" ] && [ -d "$SHARED" ] || { echo "local_part: no \$SHARED"; exit 2; }
KSL=$(grep -m1 '^KS=(' "$RF"); KL=$(grep -m1 '^K=\${KS\[' "$RF")
[ -n "$KSL" ] && [ -n "$KL" ] || { echo "local_part: $RF has no KS / K line"; exit 2; }
OFF=$(sed -n 's/.*TASK - 1 + \([0-9]*\) )).*/\1/p' <<< "$KL"); SEED=$(sed -n 's/.*; *S=\([0-9]*\).*/\1/p' <<< "$KL")
eval "$KSL"
TASK=""; for i in "${!KS[@]}"; do [ "${KS[$i]}" = "$K" ] && TASK=$((i + 1 - OFF)); done
[ -n "$TASK" ] && [ "$TASK" -ge 1 ] || { echo "local_part: $K is not in $(basename "$RF")'s part (offset $OFF)"; exit 2; }
for kv in "$@"; do case $kv in *=*) export "$kv";; *) echo "local_part: not VAR=VALUE: $kv"; exit 2;; esac; done
B=${LOCAL_PART_ROOT:-/tmp/bot/lp}/$NAME/${K}_$SEED
mkdir -p "$B/out" "$B/runs" "$SHARED/local_parts/$NAME"
# a part that already ended (its result line kept on $SHARED: the request removes its own state when it ends, so a
# rerun after a requeue would start from nothing) is not run again; LOCAL_PART_FORCE=1 runs it anyway
DONE=$SHARED/local_parts/$NAME/${K}_$SEED.result
if [ -s "$DONE" ] && [ "${LOCAL_PART_FORCE:-0}" != 1 ]; then echo "local_part: $NAME $K s$SEED already ended:"; cat "$DONE"; exit 0; fi
git -C "$R" worktree prune
echo "local_part: $(basename "$RF") task $TASK = $K seed $SEED; overrides: $*; head $(git -C "$R" rev-parse --short HEAD); $(date -u +%FT%TZ)" > "$B/out/local_part.txt"
( cd "$R" && TASK=$TASK OUT=$B/out RUNS=$B/runs SHARED=$SHARED/local_parts/$NAME bash "$RF" ) > "$B/out/request.log" 2>&1
if grep -q 'status=' "$B/out/result.txt" 2>/dev/null; then cp "$B/out/result.txt" "$DONE"; cat "$DONE"
else echo "local_part: no result ($B/out/request.log)"; tail -3 "$B/out/request.log"; fi
