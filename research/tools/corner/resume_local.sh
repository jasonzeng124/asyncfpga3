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
# 2026-11-29 12:3x: the corner restatement is DONE (research/data/corner/README.md, the rows in research/data/corner/data);
# its local workers, persist loop and rule variants start again only with RESUME_CORNER=1
if [ "${RESUME_CORNER:-0}" = 1 ]; then
"$R/research/tools/corner/persist.sh" restore "$CR" v10
# 2026-11-29 07:05: the farm runs our side (corner_v10a: binary_search..ipow; corner_v10b: isprime..xorshift), so locally
# only two workers over corner_v10b's kernels (seed 1 first) while it waits, and the Dynamatic side (launch.sh SIDES=dyn,
# first: launch.sh rewrites lists/w_*.txt, so the workers' own lists are made after it)
SIDES=dyn "$R/research/tools/corner/launch.sh" "$CR" 4 2
KB="isprime iterative_sqrt lfsrfind loop_path memsum mul_example nested_loop quadrec share_test_1 share_test_2 single_loop sqrtsub sumi3_mem test_stdint twoloops varshift vector_rescale video_filter while_loop_3 xorshift"
mkdir -p "$CR/lists"; : > "$CR/lists/b_all.txt"
for s in 1 2 3 4; do for k in $KB; do f=$R/research/data/corner/specs_v10/${k}_s$s.spec; [ -f "$f" ] && echo "$f" >> "$CR/lists/b_all.txt"; done; done
awk 'NR%2==1' "$CR/lists/b_all.txt" > "$CR/lists/w_5.txt"; awk 'NR%2==0' "$CR/lists/b_all.txt" > "$CR/lists/w_6.txt"
for w in 5 6; do
  BQ_FASM_REPORT=1 RB_SLOTS=3 nohup "$R/research/tools/corner/corner_routes.sh" "$CR/lists/w_$w.txt" $w "$CR" worst slowmax meas > "$CR/worker_$w.log" 2>&1 &
  echo "ours worker $w pid $!"
done
nohup "$R/research/tools/corner/persist.sh" loop "$CR" v10 > "$CR/persist.log" 2>&1 &
echo "persist loop pid $!"
nohup "$R/research/tools/corner/rule_static_all.sh" "$CR" "$CR/rs" 1 > "$CR/rs_all.log" 2>&1 &
echo "rule_static_all pid $!"
fi
# LOCAL_PARTS: "REQUEST:KERNEL:NAME:VAR=V,VAR=V ..." (default: the v14 previews on collatz / collatz64 / fold64 / twoloops s1, flow v13 on collatz s1, and (2026-11-29 14:46) the fill s1 A/B of BDC_STORE_LOOPTOKEN and the BDC_MAX_FUSE_NODES=8 previews on varshift / collatz s1; a part that
# already ended is skipped by local_part.sh, from its result line on $SHARED)
for p in ${LOCAL_PARTS-suite13t_s5a_v13_1a:collatz:v14p_m36:DRAW_MODEL=m36,CA_CELL_BAND=m36 suite13t_s5a_v13_1a:collatz64:v14p_m36:DRAW_MODEL=m36,CA_CELL_BAND=m36 suite13t_s5a_v13_1a:collatz:v13loc: suite13t_s5a_v13_1a:fold64:v14p_m36:DRAW_MODEL=m36,CA_CELL_BAND=m36 suite13t_s5a_v13_1a:twoloops:v14p_m36:DRAW_MODEL=m36,CA_CELL_BAND=m36 suite13t_s5a_v14_1a:fill:v14ctl: suite13t_s5a_v14_1a:fill:v14slt:BDC_STORE_LOOPTOKEN=1 suite13t_s5a_v14_1a:varshift:v14loc: suite13t_s5a_v14_1a:varshift:v14cap8:BDC_MAX_FUSE_NODES=8 suite13t_s5a_v14_1a:collatz:v14cap8:BDC_MAX_FUSE_NODES=8 suite13t_s5a_v14_1b:mul_example:v14ip:BDC_STORE_LOOPTOKEN=2,BDC_MEM_TOKLINK=1 suite13t_s5a_v14_1b:share_test_2:v14ip:BDC_STORE_LOOPTOKEN=2,BDC_MEM_TOKLINK=1 suite13t_s5a_v14_1b:test_stdint:v14ip:BDC_STORE_LOOPTOKEN=2,BDC_MEM_TOKLINK=1}; do
  IFS=: read -r req k name kv <<< "$p"
  nohup "$R/research/tools/suite/local_part.sh" "$req" "$k" "$name" ${kv//,/ } > "/tmp/bot/lp_${k}_$name.log" 2>&1 &
  echo "local_part $req $k $name pid $!"
done
