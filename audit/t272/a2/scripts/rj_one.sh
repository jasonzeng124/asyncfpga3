#!/bin/bash
# rj_one.sh ID REQ TASK MODE -- auditor's re-judge of one farm row with research/tools/static/rejudge_static.sh in the
# auditor's tree (/tmp/bot/t272/a2/rs, rule code 6ad3ba5224b9), from the row's spec (routes_rj_*.tsv at the tree).
#   MODE cache: the routed-file cache = a private copy of the one entry the spec's key names (copied read-only from
#               $SHARED/rcache to /tmp/bot/t272/a2/rcsrc); nothing is written under $SHARED.
#        stale: as cache, but the copy's r/xray_tool.txt set back to the tree's xray code md5 (what the entry carried
#               when the farm read it): the hit keeps the entry's BUILD-code xray.sdf, as on the farm.
#        build: an empty private cache: the route is built (BUILD's code) and md5-checked.
# BUILD tree: pre-created with `git worktree add --detach` at the spec's BUILD (board_rebuild.sh's own checkout of it is
# a verified no-op through the shim on PATH; the shim refuses any other git write).
set -uo pipefail
ID=$1 Q=$2 T=$3 MODE=$4
A=/tmp/bot/t272/a2; R=$A/rs; O=$A/out_rj/$ID
export TC=$SHARED/research_tc/npnr_a18 RUNS=$A/runs/$ID RCACHE_DIR=$A/rcache/$ID PATH=$A/shim:$PATH
rm -rf "$RUNS" "$RCACHE_DIR" "$O"; mkdir -p "$RUNS" "$RCACHE_DIR" "$O"
IFS=$'\t' read -r N ST K S F SPEC REF SRC MEM BAT PART < <(grep -v '^#' "$R/research/data/reaudit/routes_rj_${Q#rj_ship_}.tsv" | awk -F'\t' -v t="$T" '$1 == t')
cd "$R" || exit 1
KEY=$(python3 research/tools/rcache/rcache.py key-ours "$SPEC" 2>/dev/null | tail -1)
{ echo "rj_one $ID: $Q task $T: $ST $K s$S $F spec $SPEC ref $REF mode $MODE key $KEY start $(date -u +%FT%TZ)"
  echo "tree $(git rev-parse --short=10 HEAD) $(research/tools/static/rule_code.sh .)"
  echo "TC $TC nextpnr $(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)"; } > "$O/auditor_run.txt"
case $MODE in cache|stale) cp "$A/rcsrc/$KEY.rc" "$RCACHE_DIR/" || { echo "no entry copy" >> "$O/auditor_run.txt"; exit 1; }
  echo "entry copy md5 $(md5sum < "$RCACHE_DIR/$KEY.rc" | cut -c1-12)" >> "$O/auditor_run.txt";; esac
if [ "$MODE" = stale ]; then
  XT=$(cat cells/gls/fid/*.py | md5sum | cut -c1-16); echo "$XT" > "$RUNS/stamp.txt"
  python3 research/tools/rcache/rcache.py addfile "$KEY" "r/xray_tool.txt=$RUNS/stamp.txt" >> "$O/auditor_run.txt" 2>&1
  echo "stale arm: entry stamp set to $XT (this tree's xray code)" >> "$O/auditor_run.txt"
fi
B=$(sed -n 's/^BUILD=//p' "$SPEC" | head -1)
if [ -n "$B" ]; then mkdir -p "$RUNS/bq/src"; /usr/bin/git -C "$R" worktree add -q --detach "$RUNS/bq/src/rj" "$B" >> "$O/auditor_run.txt" 2>&1
  # a build: lane2.sh's private worktree (RUNS/wt/LANE at the build tree's HEAD = BUILD), pre-created the same way
  [ "$MODE" = build ] && { mkdir -p "$RUNS/bq/wt"; /usr/bin/git -C "$R" worktree add -q --detach "$RUNS/bq/wt/rj" "$B" >> "$O/auditor_run.txt" 2>&1; }
fi
# rj_task.sh's fixtures() for set h (cloud/fixtures/frontend/K -> build/frontend/K); build/ is ignored
if [ -d "cloud/fixtures/frontend/$K" ] && [ ! -d "build/frontend/$K" ]; then mkdir -p build/frontend; cp -r "cloud/fixtures/frontend/$K" "build/frontend/$K"; fi
research/tools/static/rejudge_static.sh "$R/$SPEC" "$O" "$REF" > "$O/rejudge_static.out" 2>&1
H=$RUNS/bq/hw/bq_${K}_$S; RD=$RUNS/bq/r/bq_${K}_$S; D=${K}_bench_gen
{ echo "end $(date -u +%FT%TZ)"
  for f in "$H/$D.sdf" "$H/$D.fasm" "$H/${D}_routed.json" "$H/${D}_routed.untrimmed.json" "$RD/xray.sdf" "$RD/xray_tool.txt"; do
    echo "consumed $(md5sum < "$f" 2>/dev/null | cut -c1-32) $(basename "$f") FAST_MAX_comments=$(grep -c FAST_MAX "$f" 2>/dev/null)"; done
  grep -h 'rcache\|code of BUILD\|OK --\|xray' "$O/rebuild.txt" 2>/dev/null | cut -c1-300; } >> "$O/auditor_run.txt"
[ -n "$B" ] && echo "worktree $RUNS/bq/src/rj kept (auditor removes it later with the allowed tools only if asked)" >> "$O/auditor_run.txt"
cat "$O/result.txt"
