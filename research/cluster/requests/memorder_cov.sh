#!/bin/bash
#CLUSTER array=1-24 cores=2 mem=32G time=720
# memorder_cov (FILED 2026-12-05 05:49 UTC by research; written 2026-12-03 by the memorder helper; bdc/emit.py's deps rule landed 2026-12-05
# (620f413376), and flow v19 is the flow: the body below is v19's, so the task-patch loop is gone).
# PROGRAM "memory ordering without a full LSQ", step 1 (coverage): the routed GLS of the six LSQ tests that bdc's deps rule
# accepts AND that pass RTL (research/data/memorder/README.md): atax, divergent_paths, loop_array, test_memory_9,
# test_smallbound, while_loop_1 -- 6 kernels x placer seeds 1-4 = 24 tasks, flow v19 exactly as suite13t_s5a_v19x runs it (flow v18 + exact speed-ups)
# (its body and environment below, unchanged) except:
#   * the kernel's frontend fixture is its FORCE-MC fixture (research/data/memorder/fixtures/K.mlir: dyn_forcemc.sh's
#     handshake_transformed.mlir, Dynamatic's deps lists kept), copied over build/frontend/K/comp/handshake_transformed.mlir
#     in this task's own checkout before anything reads it (lane2.sh copies build/frontend into its worktree after this);
#   * AUTO_PROVED_RW unset: research/data/autorw/cache_v11.tsv has no memo for these fixtures' md5s (suite_one.sh would stop
#     with FLOW-FAILED), and a farm task has no Lean to run formal's passes. rw=none on every task. (To get them: run
#     AUTO_PROVED_RW=1 locally with FORMAL_DIR on the six fixtures and add the memo rows before filing; md5s in the README.)
#   * own state dir state_memorder (no memo crosses from v19's).
# bicg is the seventh test the rule accepts; it is NOT here: its bench does not compile (a port-name collision, the
# memref `p`'s `p_end` against the kernel's `end` renamed `p_end` by bdc/emit.py portname() and cells/hw/gen_bench.py --
# independent of memory ordering; README).
# Under flow v18's knobs every controller with a deps list keeps the conservative structure (TOKLINK, OPLINK, 2PORT and
# STORE_LOOPTOKEN=2 all refuse it: _mc_marked); deps-free controllers of the same kernels take them as in the suite.
# PREDICTION, written before filing: 24 / 24 build; every route EQUIVALENT; every task's 4 draws PASS with every array right
# after every call (the gate's read-back against oracle_mem.sh's C) -- the order is structural (the chain), not a timing
# margin, so a draw cannot reorder it; at most 2 tasks lose to the flow's usual non-ordering causes (bench clock, timeouts:
# while_loop_1 holds 2000 host words per call, ~1 h of gate per draw). A wrong array on any draw is a finding against the
# rule, not scatter: stop and look before anything joins the suite.
# Dynamatic's side: NOT in this request. The suite compares against Dynamatic as it builds by default, and by default these
# six get an LSQ; research/tools/suite/dynamatic_est.py refuses `lsq` ("LSQ kernels ... are not simulated") and
# dyn_export.py has no LSQ generator (Dynamatic's rtl-config names tools/backend/lsq-generator-python, which the vendored
# tree does not carry). README "Joining the suite" says what each side needs.
set -uo pipefail
grep -q "_check_deps_on_chain" bdc/emit.py || { echo "status=FLOW-FAILED (bdc/emit.py has no deps rule: filed before it was committed)" > "$OUT/result.txt"; exit 0; }
rm -rf research/data/eventgraph/graphs/su_*   # flow v17: no committed graph files under a flow route's name
NT=$SHARED/research_tc/npnr_a18
[ -x "$NT/openxc7/bin/nextpnr-xilinx" ] || { echo "status=FLOW-FAILED (no nextpnr at \$SHARED/research_tc/npnr_a18)" > "$OUT/result.txt"; exit 0; }
[ "$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "status=FLOW-FAILED (npnr_a18 is not the binary v19 was filed for, 8eb763d9512916cd)" > "$OUT/result.txt"; exit 0; }
grep -aq "re-place: attempt" "$NT/openxc7/bin/nextpnr-xilinx" || { echo "status=FLOW-FAILED (npnr_a18 lacks the in-process re-place)" > "$OUT/result.txt"; exit 0; }
grep -aq NEXTPNR_SIZER_DIR "$NT/openxc7/bin/nextpnr-xilinx" || { echo "status=FLOW-FAILED (npnr_a18 lacks the sizer)" > "$OUT/result.txt"; exit 0; }
export TC=$NT
TC=$NT BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "status=FLOW-FAILED (toolchain.sh on npnr_a18)" > "$OUT/result.txt"; exit 0; }
unset NEXTPNR_ASYNC_GRAPH
KS=(atax divergent_paths loop_array test_memory_9 test_smallbound while_loop_1)
K=${KS[$(( (TASK - 1) / 4 ))]}; S=$(( (TASK - 1) % 4 + 1 ))
# the force-mc fixture, in this checkout only (header)
FXS=research/data/memorder/fixtures/$K.mlir
grep -q "handshake.deps" "$FXS" || { echo "status=FLOW-FAILED ($FXS carries no deps list: not the force-mc fixture)" > "$OUT/result.txt"; exit 0; }
mkdir -p build/frontend/$K/comp && cp "$FXS" build/frontend/$K/comp/handshake_transformed.mlir
python3 bdc/emit.py "$FXS" --no-top --host-mem -o /dev/null > "$OUT/deps_rule.txt" 2>&1 || { echo "status=DOES-NOT-COMPILE (bdc's deps rule refused $K: $(tail -1 "$OUT/deps_rule.txt" | cut -c1-200))" > "$OUT/result.txt"; exit 0; }
grep "^emit: deps:" "$OUT/deps_rule.txt" > "$OUT/deps.txt"; rm -f "$OUT/deps_rule.txt"
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
unset AUTO_PROVED_RW AUTO_PROVED_RW_CACHE   # header: no memo for the force-mc fixtures
echo "memorder_cov kernel $K seed $S (flow v19, force-mc fixture $(md5sum < "$FXS" | cut -c1-12), rw=none; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
mkdir -p "$OUT/auto"
ST=$SHARED/state_memorder/${K}_$S
if [ -f "$ST/sizes_1.vh" ]; then
  mkdir -p "$RUNS/state" && cp "$ST"/* "$RUNS/state/" 2>/dev/null
  for f in "$RUNS/state"/*; do b=${f##*/}
    case $b in it_*_untrimmed.txt) mv "$f" "$RUNS/state/${b%_untrimmed.txt}.txt";; trim_*|sizes_*_trim*|snap_*) rm -f "$f";; esac
  done
  export AUTO_RESUME=$RUNS/state; how="the loop goes on"
  if grep -qE '^(CLEAN|NOT CLEAN)' "$RUNS/state/result.txt" 2>/dev/null; then export AUTO_TRIM_ONLY=1; how="the loop had finished: trim-only"; fi
  echo "resumed from SHARED/state_memorder/${K}_$S ($(ls "$RUNS/state" | wc -l) files; $how)" >> "$OUT/task.txt"
fi
mkdir -p "$ST"
save() { cp "$RUNS/auto/su_${K}_$S/"*.txt "$RUNS/auto/su_${K}_$S/"*.vh "$OUT/auto/" 2>/dev/null
  rm -f "$OUT/auto/"stk_*.txt "$OUT/auto/"rck_*.txt "$OUT/auto/"dck_*.txt
  local f; for f in "$RUNS/auto/su_${K}_$S/"*.txt "$RUNS/auto/su_${K}_$S/"*.vh; do
    [ -s "$f" ] && cp "$f" "$ST/.part" 2>/dev/null && mv "$ST/.part" "$ST/${f##*/}"; done; }
( while sleep 300; do save; done ) & BG=$!
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!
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
