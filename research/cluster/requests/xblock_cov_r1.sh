#!/bin/bash
#CLUSTER array=14-15 cores=2 mem=32G time=720
# xblock_cov_r1 (FILED 2026-12-08 by research): xblock_cov's tasks 14 and 15 (test_memory_8 seeds 2 and 3) again. On the farm both
# FAILED in 2 / 7 s with empty logs (results/xblock_cov/status.txt), an infrastructure failure, not a flow result. The body
# below is xblock_cov.sh's, byte for byte from its first non-header line; bdc / cells / research/tools have not changed
# since its commit 4da4e86436 but for research/tools/headline38 (git diff --stat), so this is the same flow.
# PREDICTION: both PASS 4/4 rule-clean EQUIVALENT ffmux-clean, as test_memory_8 s1 / s4 did.
# xblock_cov (FILED 2026-12-07 by research): the routed GLS of 8 of the 24 force-mc LSQ tests that BDC_MEM_XBLOCK (bdc/emit.py,
# opt-in: one program-order token per controller, threaded along the control flow) lets emit, as tree_cov did for the
# arbiter tree and memorder_cov for the two-station chain (PROGRAM, owner 2026-12-03 23:00 UTC and 2026-12-06 03:50
# UTC: RTL against the C, routed GLS with every array checked, a negative control that is shown to fail). 8 kernels
# x placer seeds 1-4 = 32 tasks, flow v23 (suite13t_s5a_v23mc's environment, its flow arm) + BDC_MEM_XBLOCK=1, except:
#   * the kernel's FORCE-MC fixture (research/data/memorder/xblock/fixtures/K.mlir, dyn_forcemc.sh's, Dynamatic's deps
#     lists kept), copied over build/frontend/K/comp/handshake_transformed.mlir in this task's own checkout;
#   * AUTO_PROVED_RW unset (no memo rows for these fixtures; rw=none on every task), own state dir state_xbcov.
# The 8: the tests with arrays small enough that the gate gets every call (a[4], A[30], a[100]); kmp, threshold,
# while_loop_2 (1000-word arrays) and the polybench ones (polyn_mult, gemver, 2mm, 3mm, covariance, cnn) are left out
# for the gate's cost, not for a reason found against them. Vectors and C: research/data/memorder/xblock/cov_vecs.sh
# (research/data/suite/vec/K.hex, research/data/suite/dynsrc/K/), UB check clean at 1 and 2 runs per call.
# RTL (research/data/memorder/xblock/README.md): in this flow's exact emit form (auto.py, BDC_AUTO=1, the switches
# below) the knob at 148d7c371f passes 89 / 89 memtb runs over the 24 tests (plain, slow RAM, late stores, jitter).
# Before 148d7c371f, 8 of them (test_memory_13, nested_conditionals_1 and wrap_if among these 8) deadlocked at their
# first trip in this form (a station's hold reaching both inputs of a loop header's merge: README). The negative control that can fail removes bdc's per-block store
# join as well (NEGD / NEGD32: 4 kernels fail, test_memory_8 and test_memory_11 among these 8). Under this flow's knobs
# the joins are kept, so these routes check the token's channels (mux, steer, link storage) on silicon timing and every
# array after every call; they cannot show that the token alone orders anything.
# Local check before filing (this file, TASK=1 = insertion_sort s1, a worktree at 148d7c371f + these files, npnr_a18,
#   2026-12-07 21:48-22:2x UTC): status=PASS draws=4/4 rule=clean it=1 bits=EQUIVALENT ffmux-clean, sdf a9a2d640, P 64270 ps,
#   5 calls, lat_call_med_ns 1122; the emit log names the token's station links (ulink_n_xb_mux_mem_controller1, ...).
# PREDICTION, written before filing: 32 / 32 build; every route EQUIVALENT; every task's 4 draws PASS with every array
# right after every call; at most 2 tasks lose to the flow's usual non-ordering causes (bench clock, timeouts). A wrong
# array on any draw is a finding against the token, not scatter: stop and look.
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
KS=(insertion_sort test_memory_3 test_memory_7 test_memory_8 test_memory_11 test_memory_13 nested_conditionals_1 wrap_if)
K=${KS[$(( (TASK - 1) / 4 ))]}; S=$(( (TASK - 1) % 4 + 1 ))
grep -q "def mem_xblock_rewrite" bdc/emit.py || { echo "status=FLOW-FAILED (bdc/emit.py has no BDC_MEM_XBLOCK: filed before it was committed)" > "$OUT/result.txt"; exit 0; }
grep -qF '"$I" -ge 3' research/tools/inplace/size_step.sh || { echo "status=FLOW-FAILED (size_step.sh is not v23's: no race_every_round)" > "$OUT/result.txt"; exit 0; }
# the kernel's force-mc fixture (Dynamatic's deps lists kept), in this checkout only (header)
FXS=research/data/memorder/xblock/fixtures/$K.mlir
grep -q "handshake.deps" "$FXS" || { echo "status=FLOW-FAILED ($FXS carries no deps list: not the force-mc fixture)" > "$OUT/result.txt"; exit 0; }
mkdir -p build/frontend/$K/comp && cp "$FXS" build/frontend/$K/comp/handshake_transformed.mlir
BDC_MEM_XBLOCK=1 python3 bdc/emit.py "$FXS" --no-top --host-mem -o /dev/null > "$OUT/deps_rule.txt" 2>&1 || { echo "status=DOES-NOT-COMPILE (bdc refused $K: $(tail -1 "$OUT/deps_rule.txt" | cut -c1-200))" > "$OUT/result.txt"; exit 0; }
grep "^emit: deps:" "$OUT/deps_rule.txt" > "$OUT/deps.txt"; rm -f "$OUT/deps_rule.txt"
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
export BDC_MEM_XBLOCK=1
unset AUTO_PROVED_RW AUTO_PROVED_RW_CACHE   # header: no memo rows for the force-mc fixtures
echo "xblock_cov kernel $K seed $S (flow v23 + BDC_MEM_XBLOCK=1, fixture $(md5sum < "$FXS" | cut -c1-12), rw=none; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
mkdir -p "$OUT/auto"
ST=$SHARED/state_xbcov/${K}_$S
if [ -f "$ST/sizes_1.vh" ]; then
  mkdir -p "$RUNS/state" && cp "$ST"/* "$RUNS/state/" 2>/dev/null
  for f in "$RUNS/state"/*; do b=${f##*/}
    case $b in it_*_untrimmed.txt) mv "$f" "$RUNS/state/${b%_untrimmed.txt}.txt";; trim_*|sizes_*_trim*|snap_*) rm -f "$f";; esac
  done
  export AUTO_RESUME=$RUNS/state; how="the loop goes on"
  if grep -qE '^(CLEAN|NOT CLEAN)' "$RUNS/state/result.txt" 2>/dev/null; then export AUTO_TRIM_ONLY=1; how="the loop had finished: trim-only"; fi
  echo "resumed from SHARED/state_xbcov/${K}_$S ($(ls "$RUNS/state" | wc -l) files; $how)" >> "$OUT/task.txt"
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
