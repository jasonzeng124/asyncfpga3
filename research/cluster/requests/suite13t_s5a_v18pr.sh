#!/bin/bash
#CLUSTER array=1-36 cores=2 mem=32G time=720
# suite13t_s5a_v18pr: the A/B of the predicated form as a frontend transform (PROGRAM, owner 2026-12-04 16:00 UTC, item 2:
# "If it pays, it becomes a frontend transform for data-dependent innermost loops, adopted by A/B"). research/data/predicate/
# README.md has the transform, its RTL checks and the PREDICTION (committed before this request, 3d952e827c).
# Arm: flow v18 exactly (the body of suite13t_s5a_v18_1b below: npnr a18 8eb763d9512916cd, the two task patches, v18's export
# line) with the kernel's fixture replaced by research/data/predicate/fixtures/K/: bdc/frontend.sh + counted_only.patch +
# step 4e (bdc/fe_predicate.py, K = 4: every data-dependent single-block innermost loop with a pure integer body gets 4
# chained copies, a guard per copy and a hold-select per handed-on value, one exit test per trip), then the unrw helper's
# const_split.py (one source -> constant per reader: one block now holds 4 copies behind one constant fork). Every
# fixture PASSes RTL against the C (rtl.txt); the no-hold negative control FAILS (collatz 4 / 17).
# Kernels: the 9 that counted_only keeps rolled (gcd isprime collatz64 collatz iterative_division sqrtsub ipow branchloop
# while_loop_3), seeds 1-4: task = 4 * kernel index + seed. Proved-rewrite memo: research/data/predicate/cache_pr.tsv =
# cache_v11.tsv + a `none` row per predicated fixture (formal has not seen them; the control's collatz / collatz64 ran
# with eq2_pass). Own state dir (state_v18pr), so a resume part with this body goes on from it.
# Control: v18's own (kernel, seed) results (suite13t_s5a_v18_{1..4}{a,b}). Judge on lat_call_sum_ns, not P (P of a
# predicated route is per trip of 4 iterations). Decision rule (README): adopt step 4e + const_split if the geomean call
# latency over the pairs is <= -5 % and no kernel's mean is worse than +10 %.
# Nothing under bdc/, cells/ or research/tools is changed by this request: only the fixture in the task's own checkout.
set -uo pipefail
for P in research/data/twoport/gls_rule_portb.patch research/data/padstall/corner_audit_padstall.patch; do
  if git apply --reverse --check "$P" 2>/dev/null; then :; else git apply "$P" || { echo "status=FLOW-FAILED (git apply $P)" > "$OUT/result.txt"; exit 0; }; fi
done
rm -rf research/data/eventgraph/graphs/su_*   # flow v17: no committed graph files under a flow route's name (header)
NT=$SHARED/research_tc/npnr_a18
[ -x "$NT/openxc7/bin/nextpnr-xilinx" ] || { echo "status=FLOW-FAILED (no nextpnr at \$SHARED/research_tc/npnr_a18)" > "$OUT/result.txt"; exit 0; }
[ "$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "status=FLOW-FAILED (npnr_a18 is not the binary v18 was filed for, 8eb763d9512916cd)" > "$OUT/result.txt"; exit 0; }
grep -aq "re-place: attempt" "$NT/openxc7/bin/nextpnr-xilinx" || { echo "status=FLOW-FAILED (npnr_a18 lacks the in-process re-place)" > "$OUT/result.txt"; exit 0; }
grep -aq NEXTPNR_SIZER_DIR "$NT/openxc7/bin/nextpnr-xilinx" || { echo "status=FLOW-FAILED (npnr_a18 lacks the sizer)" > "$OUT/result.txt"; exit 0; }
export TC=$NT
TC=$NT BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "status=FLOW-FAILED (toolchain.sh on npnr_a18)" > "$OUT/result.txt"; exit 0; }
unset NEXTPNR_ASYNC_GRAPH
KS=(gcd isprime collatz64 collatz iterative_division sqrtsub ipow branchloop while_loop_3)
NK=${#KS[@]}
K=${KS[$(( (TASK - 1) / 4 ))]}; S=$(( (TASK - 1) % 4 + 1 ))
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/predicate/cache_pr.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
# The arm: the predicated fixture (research/data/predicate/fixtures/K: bdc/frontend.sh with step 4e at K = 4, then
# research/tools/unrw/const_split.py) over the default one, in this task's own checkout.
[ -f research/data/predicate/fixtures/$K/handshake_transformed.mlir ] || { echo "status=FLOW-FAILED (no predicated fixture for $K)" > "$OUT/result.txt"; exit 0; }
cp research/data/predicate/fixtures/$K/*.mlir build/frontend/$K/comp/ || { echo "status=FLOW-FAILED (cp of the predicated fixture for $K)" > "$OUT/result.txt"; exit 0; }
echo "suite13t_s5a_v18pr kernel $K seed $S (flow v18 + the predicated x4 + const_split fixture; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
mkdir -p "$OUT/auto"
ST=$SHARED/state_v18pr/${K}_$S
if [ -f "$ST/sizes_1.vh" ]; then
  mkdir -p "$RUNS/state" && cp "$ST"/* "$RUNS/state/" 2>/dev/null
  for f in "$RUNS/state"/*; do b=${f##*/}
    case $b in it_*_untrimmed.txt) mv "$f" "$RUNS/state/${b%_untrimmed.txt}.txt";; trim_*|sizes_*_trim*|snap_*) rm -f "$f";; esac
  done
  export AUTO_RESUME=$RUNS/state; how="the loop goes on"
  if grep -qE '^(CLEAN|NOT CLEAN)' "$RUNS/state/result.txt" 2>/dev/null; then export AUTO_TRIM_ONLY=1; how="the loop had finished: trim-only"; fi
  echo "resumed from SHARED/state_v18pr/${K}_$S ($(ls "$RUNS/state" | wc -l) files; $how)" >> "$OUT/task.txt"
fi
mkdir -p "$ST"
save() { cp "$RUNS/auto/su_${K}_$S/"*.txt "$RUNS/auto/su_${K}_$S/"*.vh "$OUT/auto/" 2>/dev/null
  rm -f "$OUT/auto/"stk_*.txt "$OUT/auto/"rck_*.txt "$OUT/auto/"dck_*.txt
  local f; for f in "$RUNS/auto/su_${K}_$S/"*.txt "$RUNS/auto/su_${K}_$S/"*.vh; do
    [ -s "$f" ] && cp "$f" "$ST/.part" 2>/dev/null && mv "$ST/.part" "$ST/${f##*/}"; done; }
( while sleep 300; do save; done ) & BG=$!
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!   # flow v18: the task's time by phase (header)
research/tools/suite/suite_one.sh "$K" "$S" 4 4 > "$OUT/summary.txt" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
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
