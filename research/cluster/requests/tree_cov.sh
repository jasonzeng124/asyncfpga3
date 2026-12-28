#!/bin/bash
#CLUSTER array=1-32 cores=2 mem=32G time=720
# tree_cov (FILED 2026-12-06 by research): the routed GLS of the kernels the arbiter tree lets compile and that pass RTL
# (research/data/tree/README.md; PROGRAM, owner 2026-12-06 03:50 UTC "surely you can just chain arbiters"), as memorder
# step 1's memorder_cov did for the two-station chain: 8 kernels x placer seeds 1-4 = 32 tasks, flow v21 (v21ps's body
# and environment without BDC_PSTORE) except:
#   * the kernel's frontend fixture, copied over build/frontend/K/comp/handshake_transformed.mlir in this task's own
#     checkout before anything reads it: the FORCE-MC fixture (research/data/tree/fixtures/K.mlir: dyn_forcemc.sh's,
#     Dynamatic's deps lists kept) for matrix_power, test_memory_5, test_memory_6, triangular and pivot; the flow's own
#     (cloud/fixtures/frontend, MC with no deps) for test_memory_10, test_memory_12 and test_memory_18, which never
#     compiled before (a controller with 3 or 4 accessors);
#   * AUTO_PROVED_RW unset (no memo rows for these fixtures; rw=none on every task), own state dir state_treecov.
# Every controller with more than two accessors gets bdc/mem.py's tree (N - 1 bd_arbiters) and a token chain through
# each block's accessors in program order; under flow v21's knobs a deps-list controller keeps the conservative
# structure (TOKLINK / OPLINK / 2PORT / STORE_LOOPTOKEN=2 refuse it: _mc_marked), and a tree controller takes none of
# them (2PORT is the two-accessor LS port).
# RTL (research/data/tree/rtl.sh): all 8 PASS plain, flow and flow500 with no chain-order, exclusivity or collision
# line; the negative control (BDC_TREE_NEG=nochain) fires the chain-order monitor on 7 of these 8 and leaves pivot's and
# test_memory_6's arrays wrong. All 65 fixtures that emitted before are byte-identical.
# PREDICTION, written before filing: 32 / 32 build; every route EQUIVALENT; every task's 4 draws PASS with every array
# right after every call -- the order is structural (the chain) and the exclusivity is the arbiters', not a timing
# margin; at most 2 tasks lose to the flow's usual non-ordering causes (bench clock, timeouts: pivot holds 2000 host
# words per call). A wrong array on any draw is a finding against the tree or the chain, not scatter: stop and look.
# Also read from these routes (README): what a tree level adds to an access (the arbiters' arcs on the request path).
# Local check before filing (this file, TASK=1 = matrix_power s1, a worktree at ef0f44b73e, npnr_a18, 2026-12-06
# 04:15-04:45 UTC): deps.txt names every access on its block's chain; iteration 0 routed, full stack P = 73275 ps,
# VERDICT EQUIVALENT, ffmux-clean. Not yet: the draws (the request's verdict).
set -uo pipefail
rm -rf research/data/eventgraph/graphs/su_*   # flow v17: no committed graph files under a flow route's name (header)
NT=$SHARED/research_tc/npnr_a18
[ -x "$NT/openxc7/bin/nextpnr-xilinx" ] || { echo "status=FLOW-FAILED (no nextpnr at \$SHARED/research_tc/npnr_a18)" > "$OUT/result.txt"; exit 0; }
[ "$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = "8eb763d9512916cd" ] || { echo "status=FLOW-FAILED (npnr_a18 is not the binary v19 was filed for, 8eb763d9512916cd)" > "$OUT/result.txt"; exit 0; }
grep -aq "re-place: attempt" "$NT/openxc7/bin/nextpnr-xilinx" || { echo "status=FLOW-FAILED (npnr_a18 lacks the in-process re-place)" > "$OUT/result.txt"; exit 0; }
grep -aq NEXTPNR_SIZER_DIR "$NT/openxc7/bin/nextpnr-xilinx" || { echo "status=FLOW-FAILED (npnr_a18 lacks the sizer)" > "$OUT/result.txt"; exit 0; }
export TC=$NT
TC=$NT BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "status=FLOW-FAILED (toolchain.sh on npnr_a18)" > "$OUT/result.txt"; exit 0; }
unset NEXTPNR_ASYNC_GRAPH
KS=(matrix_power test_memory_5 test_memory_6 triangular pivot test_memory_10 test_memory_12 test_memory_18)
K=${KS[$(( (TASK - 1) / 4 ))]}; S=$(( (TASK - 1) % 4 + 1 ))
grep -q "_emit_port_arb_tree" bdc/mem.py || { echo "status=FLOW-FAILED (bdc/mem.py has no arbiter tree: filed before it was committed)" > "$OUT/result.txt"; exit 0; }
# the kernel's fixture, in this checkout only (header): the force-mc one for the five LSQ tests, the flow's own for the rest
FXS=research/data/tree/fixtures/$K.mlir
if [ -f "$FXS" ]; then
  grep -q "handshake.deps" "$FXS" || { echo "status=FLOW-FAILED ($FXS carries no deps list: not the force-mc fixture)" > "$OUT/result.txt"; exit 0; }
else
  FXS=cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir
fi
mkdir -p build/frontend/$K/comp && cp "$FXS" build/frontend/$K/comp/handshake_transformed.mlir
python3 bdc/emit.py "$FXS" --no-top --host-mem -o /dev/null > "$OUT/deps_rule.txt" 2>&1 || { echo "status=DOES-NOT-COMPILE (bdc refused $K: $(tail -1 "$OUT/deps_rule.txt" | cut -c1-200))" > "$OUT/result.txt"; exit 0; }
grep "^emit: deps:" "$OUT/deps_rule.txt" > "$OUT/deps.txt"; rm -f "$OUT/deps_rule.txt"
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
unset AUTO_PROVED_RW AUTO_PROVED_RW_CACHE   # header: no memo for the force-mc fixtures (nor for the three that never compiled)
echo "tree_cov kernel $K seed $S (flow v21, the arbiter tree, fixture $(md5sum < "$FXS" | cut -c1-12), rw=none; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
mkdir -p "$OUT/auto"
ST=$SHARED/state_treecov/${K}_$S
if [ -f "$ST/sizes_1.vh" ]; then
  mkdir -p "$RUNS/state" && cp "$ST"/* "$RUNS/state/" 2>/dev/null
  for f in "$RUNS/state"/*; do b=${f##*/}
    case $b in it_*_untrimmed.txt) mv "$f" "$RUNS/state/${b%_untrimmed.txt}.txt";; trim_*|sizes_*_trim*|snap_*) rm -f "$f";; esac
  done
  export AUTO_RESUME=$RUNS/state; how="the loop goes on"
  if grep -qE '^(CLEAN|NOT CLEAN)' "$RUNS/state/result.txt" 2>/dev/null; then export AUTO_TRIM_ONLY=1; how="the loop had finished: trim-only"; fi
  echo "resumed from SHARED/state_treecov/${K}_$S ($(ls "$RUNS/state" | wc -l) files; $how)" >> "$OUT/task.txt"
fi
mkdir -p "$ST"
save() { cp "$RUNS/auto/su_${K}_$S/"*.txt "$RUNS/auto/su_${K}_$S/"*.vh "$OUT/auto/" 2>/dev/null
  rm -f "$OUT/auto/"stk_*.txt "$OUT/auto/"rck_*.txt "$OUT/auto/"dck_*.txt
  local f; for f in "$RUNS/auto/su_${K}_$S/"*.txt "$RUNS/auto/su_${K}_$S/"*.vh; do
    [ -s "$f" ] && cp "$f" "$ST/.part" 2>/dev/null && mv "$ST/.part" "$ST/${f##*/}"; done; }
( while sleep 300; do save; done ) & BG=$!
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!   # the task's time by phase (flow v18 on)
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
