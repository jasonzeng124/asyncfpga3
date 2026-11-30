#!/bin/bash
#CLUSTER array=1-52 cores=2 mem=16G time=720
# suite13t_s5a_v14ps (STAGED 2026-11-30 in research/data/padstall/; file it only after corner_audit_padstall.patch is committed to
# research/tools/corner_audit.py -- a memo key of flow v14's parts, frozen until they are all submitted): flow v14 exactly + ONE
# opt-in knob, CA_PAD_STALL_PS=10 (a pad that moved its constraint by < 10 ps is undone and the line excluded for it; research/
# data/padstall/README.md), on the 13 kernels whose v14 audits ran away (a >= 3-step +1 pad chain, scan of the v14 farm results
# 2026-11-30: 19 routes, most padded 1 -> 32-38 elements, iterative_sqrt s4 to 71), seeds 1-4. Control: flow v14's same (kernel,
# seed). Own state dir (state_v14ps). PREDICTION, written before filing: a route whose audits never stall rebuilds exactly as
# v14's (same P); the runaway routes fall (sqrtsub s2 34312 -> ~20000, its v13 19522); no route loses PASS or turns NOT CLEAN.
set -uo pipefail
# CA_PAD_STALL_PS: the frozen-path patch is applied HERE, in this task's own checkout (research/cluster/README.md: each task has a
# checkout of its own, deleted with it), not committed -- research/tools/eventgraph, cells/gls, cells/verify and
# research/tools/corner_audit.py are memo keys of flow v14's farm parts, whose resumes are still to be filed. Applied once
# (a rerun of the task finds it applied). The memo keys this task computes from HEAD do not see the patch; this request
# has its own state dir, so no memo crosses the patch boundary. Patch md5 858ca897.
P=research/data/padstall/corner_audit_padstall.patch
if git apply --reverse --check "$P" 2>/dev/null; then :; else git apply "$P" || { echo "status=FLOW-FAILED (git apply $P)" > "$OUT/result.txt"; exit 0; }; fi
KS=(divmods factorial spmv cmpchain nested digitsum digitdiv sqrtsub test_memory_2 fill if_loop_1 if_loop_2 iterative_sqrt)
K=${KS[$(( (TASK - 1) % 13 ))]}; S=$(( (TASK - 1) / 13 + 1 ))
export CA_PAD_STALL_PS=10
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=3600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m36 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1
echo "suite13t_s5a_v14ps kernel $K seed $S (flow v14 + CA_PAD_STALL_PS=10)" > "$OUT/task.txt"
mkdir -p "$OUT/auto"
# $SHARED state (added 2026-11-20 15:45 UTC, before this request started; the flow is unchanged): suite13t lost ~30 % of
# its tasks to the 240-min limit (13 kernels on every seed so far), most after their loop had shipped. This task's auto/
# files also go to $SHARED/state_v14ps/K_S every 5 min (non-empty files only, each by rename); a later request with this
# same body (a resume part, filed with the tasks that ran out of time) finds them and goes on: AUTO_RESUME (the loop from
# its last ratchet step, then the search phase and the final stacks again) or, when the loop had finished,
# AUTO_TRIM_ONLY (the shipped route rebuilt from its sizes, seed and structure, checked by sdf md5, trimmed and timed
# again), then the draws. The trim records are dropped first (it_I.txt gets the untrimmed line back: same route, same
# sdf). A task that ends with a result line removes its state.
ST=$SHARED/state_v14ps/${K}_$S
if [ -f "$ST/sizes_1.vh" ]; then
  mkdir -p "$RUNS/state" && cp "$ST"/* "$RUNS/state/" 2>/dev/null
  for f in "$RUNS/state"/*; do b=${f##*/}
    case $b in it_*_untrimmed.txt) mv "$f" "$RUNS/state/${b%_untrimmed.txt}.txt";; trim_*|sizes_*_trim*|snap_*) rm -f "$f";; esac
  done
  export AUTO_RESUME=$RUNS/state; how="the loop goes on"
  if grep -qE '^(CLEAN|NOT CLEAN)' "$RUNS/state/result.txt" 2>/dev/null; then export AUTO_TRIM_ONLY=1; how="the loop had finished: trim-only"; fi
  echo "resumed from SHARED/state_v14ps/${K}_$S ($(ls "$RUNS/state" | wc -l) files; $how)" >> "$OUT/task.txt"
fi
mkdir -p "$ST"
save() { cp "$RUNS/auto/su_${K}_$S/"*.txt "$RUNS/auto/su_${K}_$S/"*.vh "$OUT/auto/" 2>/dev/null
  rm -f "$OUT/auto/"stk_*.txt "$OUT/auto/"rck_*.txt "$OUT/auto/"dck_*.txt
  local f; for f in "$RUNS/auto/su_${K}_$S/"*.txt "$RUNS/auto/su_${K}_$S/"*.vh; do
    [ -s "$f" ] && cp "$f" "$ST/.part" 2>/dev/null && mv "$ST/.part" "$ST/${f##*/}"; done; }
( while sleep 300; do save; done ) & BG=$!
research/tools/suite/suite_one.sh "$K" "$S" 4 4 > "$OUT/summary.txt" 2>&1
kill $BG 2>/dev/null; wait $BG 2>/dev/null
cp "$RUNS/suite/${K}_$S/"*.txt "$OUT/" 2>/dev/null
cp "$RUNS/auto/su_${K}_$S/"*.txt "$RUNS/auto/su_${K}_$S/"*.vh "$OUT/auto/" 2>/dev/null
rm -f "$OUT/auto/"place_*.txt "$OUT/auto/"stk_*.txt "$OUT/auto/"rck_*.txt "$OUT/auto/"dck_*.txt
cp "$RUNS/r/su_${K}_${S}_"*/fid/equiv.txt "$OUT/" 2>/dev/null
it=$(grep -oP 'it=\K[0-9]+' "$OUT/result.txt" 2>/dev/null | head -1)
for c in 0.20 0.31; do
  f=$RUNS/ca/su_${K}_${S}_$it/rule_$c/soak.sdf
  [ -n "$it" ] && [ -f "$f" ] && python3 research/tools/caphold.py "$f" > "$OUT/caphold_$c.txt" 2>&1
done
cat "$OUT/result.txt" >> "$OUT/task.txt" 2>/dev/null
if grep -q "status=" "$OUT/result.txt" 2>/dev/null; then rm -rf "$ST"; else save; fi
exit 0
