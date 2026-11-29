#!/usr/bin/env bash
# resume_local.sh -- after a requeue of the cluster job (fresh /tmp, same session id), start again every local run of
# 2026-11-29 that keeps its state on $SHARED, each from where its last save left it:
#   1. the corner restatement (research/data/corner/README.md): persist.sh restore, launch.sh (4 workers, Dynamatic 2 at a
#      time), persist.sh loop;
#   2. the sizing-rule variants on every seed-1 route (rule_static_all.sh; its .cmp files come back from $SHARED);
#   3. the local v14 previews named in LOCAL_PARTS (default: collatz with the m36 knobs), through
#      research/tools/suite/local_part.sh (the request's own $SHARED resume).
# Also recreates the compile-slot file (4: research/tools/compile_slot.sh; the job's 64 GB cgroup).  Prints the PIDs.
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd)
[ -n "${SHARED:-}" ] && [ -d "$SHARED" ] || { echo "resume_local: no \$SHARED"; exit 2; }
if ps -eo args | grep -q '[c]orner/corner_routes.sh'; then echo "resume_local: corner runs are alive here; not starting twice"; exit 1; fi
[ -f /tmp/eventgraph_compile.slots ] || echo 4 > /tmp/eventgraph_compile.slots
git -C "$R" worktree prune
CR=${CR:-/tmp/bot/cr}
mkdir -p "$CR"
"$R/research/tools/corner/persist.sh" restore "$CR" v10
RB_SLOTS=3 "$R/research/tools/corner/launch.sh" "$CR" 4 2
nohup "$R/research/tools/corner/persist.sh" loop "$CR" v10 > "$CR/persist.log" 2>&1 &
echo "persist loop pid $!"
nohup "$R/research/tools/corner/rule_static_all.sh" "$CR" "$CR/rs" 1 > "$CR/rs_all.log" 2>&1 &
echo "rule_static_all pid $!"
# LOCAL_PARTS: "REQUEST:KERNEL:NAME:VAR=V,VAR=V ..." (default: the v14 preview on collatz s1)
for p in ${LOCAL_PARTS-suite13t_s5a_v13_1a:collatz:v14p_m36:DRAW_MODEL=m36,CA_CELL_BAND=m36}; do
  IFS=: read -r req k name kv <<< "$p"
  nohup "$R/research/tools/suite/local_part.sh" "$req" "$k" "$name" ${kv//,/ } > "/tmp/bot/lp_${k}_$name.log" 2>&1 &
  echo "local_part $req $k $name pid $!"
done
