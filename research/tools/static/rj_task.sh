#!/bin/bash
# rj_task.sh ROUTES N OUT -- one task of the static re-judge wave (helper reaudit 2026-12-23; PROGRAM 4.3 / 5 item 2):
# route N of ROUTES (research/data/reaudit/routes_rj.tsv, mkroutes_rj.py) re-judged by research/tools/static/
# rejudge_static.sh with THIS checkout's rule.  Needs TC (the spec's nextpnr: npnr_a18 for every route of the table) and
# RUNS.  ROUTES columns: n set kernel seed form spec ref src mem built_at part
#   built_at  the commit that recorded the spec (git log --diff-filter=A): a checkout whose board_rebuild.sh, bdc and
#             in-place sizer are the ones the route was made with.
# Where the route comes from, in order (the first that gives the spec's SDF and bits wins; the rule is always HEAD's):
#   1. the routed-file cache: an entry named by the spec (rcache.py key-ours) -> board_rebuild.sh here (a hit; md5-checked);
#   2. (not for a spec with BUILD=: step 3 builds it with BUILD's code) a rebuild in a worktree at built_at (build/frontend = that commit's cloud/fixtures/frontend, the validation prelude
#      for set v): an INPLACE=1 rebuild runs its checkout's sizing rule inside nextpnr, so a checkout whose rule or bdc
#      changed since builds ANOTHER route (helper repro, 12-23: 078d2d23c0 for single seeds, storeonly / ifconv / v33's
#      fixtures for whole kernels; the 0647ce6577 landing changes rule C and adds rule S, which the sizer reads);
#   3. a rebuild here (HEAD), when 2 could not start or did not give the spec's route.
#   None: REBUILD-FAILED with each attempt's reason (never judged, never CLEAN).
# OUT: result.txt (rejudge_static.sh's line + task= set= form= src= mem= tries=), the judged rows and files (gating.tsv,
# verdict_*.tsv, report_*.txt, ca_*.txt, race.txt, ceret.txt, code.txt, rebuild.txt per attempt), task.txt.
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd); cd "$R" || exit 1
RT=$(readlink -f "$1"); TN=$2; O=$3; mkdir -p "$O"; O=$(cd "$O" && pwd)
T0=$(date +%s)
IFS=$'\t' read -r N ST K S F SPEC REF SRC MEM BAT PART < <(grep -v '^#' "$RT" | awk -F'\t' -v t="$TN" '$1 == t')
[ -n "${SPEC:-}" ] || { echo "status=NO-CHECK reason=no-route-$TN-in-$(basename "$RT")" > "$O/result.txt"; exit 0; }
TAG="task=$TN set=$ST form=$F src=$SRC mem=$MEM"
echo "rj_task $TN: $ST $K s$S $F $SPEC ref $REF src $SRC mem $MEM built_at $BAT; HEAD $(git rev-parse --short=10 HEAD); TC $TC nextpnr $(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" > "$O/task.txt"
fixtures() {   # fixtures TREE: TREE/build/frontend/K as the farm fills it (cloud/fixtures/frontend), + the validation prelude
  local B=$1 V
  mkdir -p "$B/build/frontend"
  if [ -d "$B/cloud/fixtures/frontend/$K" ]; then rm -rf "$B/build/frontend/$K"; cp -r "$B/cloud/fixtures/frontend/$K" "$B/build/frontend/$K" || return 1; fi
  if [ "$ST" = v ]; then   # gensuite_v / x2_body.sh / kw_body.sh's prelude
    V=$B/research/data/validation
    rm -rf "$B/build/frontend/$K/comp" && mkdir -p "$B/build/frontend/$K/comp" && cp "$V/fixtures/frontend/$K/comp/"* "$B/build/frontend/$K/comp/" \
      && { [ "$F" = x2 ] || cp "$V/fixtures/frontend_$F/$K/comp/handshake_transformed.mlir" "$B/build/frontend/$K/comp/"; } || return 1
    if [ -f "$V/vec/$K.hex" ]; then [ ! -e "$B/kernels/$K" ] && cp "$V/vec/$K.hex" "$B/research/data/suite/vec/$K.hex" || return 1; fi
  fi
  [ -d "$B/build/frontend/$K/comp" ]
}
TRIES=""
try() {   # try LABEL TREE: rejudge_static.sh with the route built (or taken from the cache) by TREE; 0 = not a rebuild failure
  local lab=$1 B=$2
  rm -rf "$RUNS/bq" "$RUNS/hw" "$RUNS/r" "$RUNS/ca" "$RUNS/auto" "$O/rj"
  "$R/research/tools/static/rejudge_static.sh" "$R/$SPEC" "$O/rj" "$REF" "$B" > "$O/rj_$lab.out" 2>&1
  cp "$O/rj/rebuild.txt" "$O/rebuild_$lab.txt" 2>/dev/null
  local st; st=$(sed -n 's/^status=\([^ ]*\).*/\1/p' "$O/rj/result.txt" 2>/dev/null)
  TRIES="$TRIES${TRIES:+,}$lab:${st:-none}"
  # a build tree refused before anything was built (rejudge_static.sh's spec / file identity checks: "the build tree's
  # ...") gave no route: the next source is tried (rj_ship_a, 12-23: 48 set-v tasks stopped here, their specs pinned
  # since f3eef7a4bb -- MLIR=path and BUILD= against built_at's MLIR=-)
  [ "$st" = NO-CHECK ] && grep -q " reason=the_build_tree's" "$O/rj/result.txt" 2>/dev/null && return 1
  [ "$st" != REBUILD-FAILED ] && [ -n "$st" ]
}
# a spec with BUILD= (research/tools/suite/pin_spec.py, f3eef7a4bb) is rebuilt by THIS checkout's board_rebuild.sh with
# BUILD's code and the spec's pinned inputs, so built_at is not tried for it
SB=$(sed -n 's/^BUILD=//p' "$SPEC" | head -1)
WHY=""
KEY=$(python3 research/tools/rcache/rcache.py key-ours "$SPEC" 2>/dev/null | tail -1)
CD=${RCACHE_DIR:-${SHARED:+$SHARED/rcache}}
done_=""
if [ -n "$KEY" ] && [ -n "$CD" ] && [ -f "$CD/$KEY.rc" ]; then
  fixtures "$R"; try cache "$R" && done_=1 || WHY="cache: $(sed -n 's/.* reason=\([^ ]*\).*/\1/p' "$O/rj/result.txt")"
fi
if [ -z "$done_" ] && [ -n "$SB" ]; then TRIES="$TRIES${TRIES:+,}built_at:skipped-spec-has-BUILD"
elif [ -z "$done_" ] && [ -n "$BAT" ] && [ "$BAT" != - ]; then
  W=$RUNS/bt_$BAT
  # git >= 2.36 gives a new worktree the sparse patterns of the tree it is made from: the build tree must be whole
  wt() { git worktree add -q --detach "$W" "$BAT" > "$O/worktree.txt" 2>&1 || return 1
    [ "$(git -C "$W" config --worktree --get core.sparseCheckout 2>/dev/null)" != true ] || git -C "$W" sparse-checkout disable >> "$O/worktree.txt" 2>&1; }
  if { [ -d "$W" ] || wt; } && fixtures "$W"; then
    try built_at "$W" && done_=1 || WHY="$WHY${WHY:+; }built_at $BAT: $(sed -n 's/.* reason=\([^ ]*\).*/\1/p' "$O/rj/result.txt")"
  else WHY="$WHY${WHY:+; }built_at $BAT: no worktree ($(tail -1 "$O/worktree.txt" 2>/dev/null))"; TRIES="$TRIES${TRIES:+,}built_at:no-worktree"; fi
fi
if [ -z "$done_" ]; then
  fixtures "$R"; try head "$R" && done_=1 || WHY="$WHY${WHY:+; }head: $(sed -n 's/.* reason=\([^ ]*\).*/\1/p' "$O/rj/result.txt")"
fi
for f in "$O"/rj/*; do case $f in *.json|*.sdf|*.fasm|*.bit|*/result.txt) ;; *) [ -f "$f" ] && cp "$f" "$O/";; esac; done
if [ -s "$O/rj/result.txt" ]; then
  L=$(cat "$O/rj/result.txt")
  [ -z "$done_" ] && L=$(echo "$L" | sed "s| reason=[^ ]*| reason=$(echo "$WHY" | tr -s ' \t|' '___' | cut -c1-400)|")
  echo "$L" | sed "s/ kernel=/ $TAG tries=$TRIES kernel=/; s/ wall_s=[0-9]*$/ wall_s=$(( $(date +%s) - T0 ))/" > "$O/result.txt"
else echo "status=NO-CHECK $TAG tries=$TRIES kernel=$K seed=$S reason=rejudge_static.sh-left-no-result wall_s=$(( $(date +%s) - T0 ))" > "$O/result.txt"; fi
for w in "$RUNS"/bt_*; do [ -d "$w" ] && git worktree remove --force "$w" 2>/dev/null; done; git worktree prune 2>/dev/null
rm -rf "$O/rj"
cat "$O/result.txt" >> "$O/task.txt"
exit 0
