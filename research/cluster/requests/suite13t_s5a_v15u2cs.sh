#!/bin/bash
#CLUSTER array=1-8 cores=2 mem=16G time=720
# suite13t_s5a_v15u2cs (FILED 2026-12-03 18:31 UTC by research, from the unrw helper's draft) -- suite13t_s5a_v15u2.sh to the
# letter (flow v15, the BDC_FE_UNROLL=2 fixtures) for collatz and collatz64, seeds 1-4, with ONE change: the memo
# research/data/unrw/cache_u2cs.tsv, whose collatz / collatz64 rows give research/data/unrw/u2/K_cs.mlir = the exit
# merge (research/tools/unrw/exit_merge.py, one exit test per trip of two iterations, copy 2 speculated), the eq2 edit on
# copy 2's test, and research/tools/unrw/const_split.py (one source -> constant per reader of a source-fired constant).
# All UNPROVED (research/data/unrw/formal_requests.md R3); RTL against the C: collatz_cs PASS 17/17, collatz64_cs
# PASS 18/18; negative control (collatz_cs, copy 1's 3n+1 constant set to 3) FAIL 9/17.
# Why: local routes of the same merge without const_split (research/data/unrw/README.md D, seeds 1-4: call sum mean
# 23433 ns, range 20850 .. 27156; P 27477 per trip of two iterations) carry Dynamatic's shared `source -> fork ->
# constant 1 -> fork [9]` on the shipped cycle in 3 of 4 seeds (usource2 / fork6, usource3 / fork7; seed 3, P 32061,
# is the worst).
# PREDICTION, written before filing: no shipped cycle of collatz passes through a source or its fork; collatz call sum
# mean 20000-22500 ns (local merge without const_split 23433; v15u2 29920; v15 24646), i.e. 4-15 % below the merge
# alone and 9-19 % below v15 on the same seeds; collatz64 likewise against its v15 / v15u2 lines; no PASS lost; LUTs
# within 5 % of the merge alone (1818-2052 on collatz). Controls: v15u2 and v15, same kernel / seed (farm), and the local
# merge-only routes (SHARED/local_parts/unrw_rw/collatz_S.result).
set -uo pipefail
# The GLS / rule-B patch for the second RAM port (research/data/twoport/gls_rule_portb.patch, md5 17706399: port B in
# cells/gls and cells/verify, plus the DSP48E1 constant-LUT folds of 2026-11-30) is applied HERE, in this task's own
# checkout (research/cluster/README.md: each task has a checkout of its own), not committed: those paths are memo keys
# of flow v14's resume parts, still being filed for its 720-min kernels (sobel, video_filter, gcd, digitsum, digitdiv).
# Applied once; a rerun finds it applied. Without it fasm2net refuses a RAMB18 with port B on. One-port routes are
# byte-identical with it (checked). This request has its own state dir, so no memo crosses the patch boundary.
# The same for research/data/padstall/corner_audit_padstall.patch (md5 858ca897; CA_PAD_STALL_PS, unset byte-identical).
for P in research/data/twoport/gls_rule_portb.patch research/data/padstall/corner_audit_padstall.patch; do
  if git apply --reverse --check "$P" 2>/dev/null; then :; else git apply "$P" || { echo "status=FLOW-FAILED (git apply $P)" > "$OUT/result.txt"; exit 0; }; fi
done
KS=(collatz collatz64)
NK=${#KS[@]}
K=${KS[$(( (TASK - 1) % NK ))]}; S=$(( (TASK - 1) / NK + 1 ))
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=3600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/unrw/cache_u2cs.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10
# The unrolled fixture (cloud/fixtures/frontend_unroll2/K: bdc/frontend.sh BDC_FE_UNROLL=2) over the default one, in this
# task's own checkout; its proved-rewrite memo row is in cache_u2.tsv (formal's passes at 5b4c68912, as cache_v11's rows).
cp cloud/fixtures/frontend_unroll2/$K/comp/*.mlir build/frontend/$K/comp/ || { echo "status=FLOW-FAILED (no unrolled fixture for $K)" > "$OUT/result.txt"; exit 0; }
echo "suite13t_s5a_v15u2cs kernel $K seed $S (flow v15 + BDC_FE_UNROLL=2 fixtures)" > "$OUT/task.txt"
mkdir -p "$OUT/auto"
# $SHARED state (added 2026-11-20 15:45 UTC, before this request started; the flow is unchanged): suite13t lost ~30 % of
# its tasks to the 240-min limit (13 kernels on every seed so far), most after their loop had shipped. This task's auto/
# files also go to $SHARED/state_v15u2cs/K_S every 5 min (non-empty files only, each by rename); a later request with this
# same body (a resume part, filed with the tasks that ran out of time) finds them and goes on: AUTO_RESUME (the loop from
# its last ratchet step, then the search phase and the final stacks again) or, when the loop had finished,
# AUTO_TRIM_ONLY (the shipped route rebuilt from its sizes, seed and structure, checked by sdf md5, trimmed and timed
# again), then the draws. The trim records are dropped first (it_I.txt gets the untrimmed line back: same route, same
# sdf). A task that ends with a result line removes its state.
ST=$SHARED/state_v15u2cs/${K}_$S
if [ -f "$ST/sizes_1.vh" ]; then
  mkdir -p "$RUNS/state" && cp "$ST"/* "$RUNS/state/" 2>/dev/null
  for f in "$RUNS/state"/*; do b=${f##*/}
    case $b in it_*_untrimmed.txt) mv "$f" "$RUNS/state/${b%_untrimmed.txt}.txt";; trim_*|sizes_*_trim*|snap_*) rm -f "$f";; esac
  done
  export AUTO_RESUME=$RUNS/state; how="the loop goes on"
  if grep -qE '^(CLEAN|NOT CLEAN)' "$RUNS/state/result.txt" 2>/dev/null; then export AUTO_TRIM_ONLY=1; how="the loop had finished: trim-only"; fi
  echo "resumed from SHARED/state_v15u2cs/${K}_$S ($(ls "$RUNS/state" | wc -l) files; $how)" >> "$OUT/task.txt"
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
