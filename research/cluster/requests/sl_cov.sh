#!/bin/bash
#CLUSTER array=1-12 cores=2 mem=16G time=480
# sl_cov (FILED 2026-12-08 by research): the ROUTED check of bdc's store-before-load fork (2026-12-08): a 2-way arbitrated
# memory port whose first accessor is a store with a completion channel and whose second is a load. bdc refused it ("a store
# chained before a load on an arbitrated port"); now the store's completion is forked to the load's program-order token and
# to its block's join (ss_fork, as for two stores, and as the arbiter tree's chains already do), and the store's address and
# data operands are links of 2 stages, always (sl_oplink: without them test_memory_4's ring deadlocks in RTL -- the store
# holds its operands until the load has given its token back, and the load's word feeds the next trip's store).
# Kernels: Dynamatic's test_memory_4 (the one force-mc test the refusal blocked; its load never reads the word its store
# writes, so it cannot show the order) and kernels/sl_raw (a[b[i]] = s + i; s += 3 * a[c[i]], c[i] in {b[0..i]}: a load that
# reads its own trip's store whenever c[i] == b[i]). BDC_MEM_SL_NEG=1 is the negative control: two plain stations, no token.
# Fixtures: dyn_forcemc.sh, research/data/memorder/sl/fixtures. Vectors: research/data/memorder/sl/tools/vecs.sh (runstable ok
# at 2 and 5 runs; oracle UB check clean). bdc: 171 + 171 fixtures byte-identical plain / flow, 43 refused by both, only these
# two newly emit (research/data/memorder/sl/ident.txt).
# RTL in the flow's exact form (research/data/memorder/sl/rtl.txt): test_memory_4 X 6 / 6 PASS, plain emit 6 / 6; sl_raw X 6 / 6
# PASS, plain emit 6 / 6, NEG 6 / 6 FAIL (13 of 14 call-runs wrong) -- plain, ram-slow 40 / 200, store-late, jitter 1 / 2.
# Tasks: 1-4 test_memory_4 X s1-4, 5-8 sl_raw X s1-4, 9-12 sl_raw NEG s1-4. xblock_neg's body; environment flow v24 / v25's
# (xblock_neg's + BDC_STORE_LOOPTOKEN_MC=1, as suite13t_s5a_v24u4r); state dir state_slcov.
# LOCAL CHECK before filing: see the journal 12-08 (tasks 1, 5, 9 in a worktree at this commit).
# PREDICTION (written before filing): X 8 / 8 PASS 4/4 rule-clean EQUIVALENT with every array right after every call; NEG
# 4 / 4 not PASS, each with a wrong result or array (not a timeout or a build failure). A NEG task that PASSES means the
# routed circuit orders the access by something else: a finding against this control, not for the fork.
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
KS=(test_memory_4 sl_raw sl_raw); ARMS=(X X NEG)
K=${KS[$(( (TASK - 1) / 4 ))]}; ARM=${ARMS[$(( (TASK - 1) / 4 ))]}; S=$(( (TASK - 1) % 4 + 1 ))
grep -q "self.sl_oplink = set()" bdc/emit.py || { echo "status=FLOW-FAILED (bdc/emit.py has no store-before-load fork: filed before it was committed)" > "$OUT/result.txt"; exit 0; }
grep -qF '"$I" -ge 3' research/tools/inplace/size_step.sh || { echo "status=FLOW-FAILED (size_step.sh is not v23's: no race_every_round)" > "$OUT/result.txt"; exit 0; }
# the kernel's force-mc fixture (Dynamatic's deps lists kept), in this checkout only (header)
FXS=research/data/memorder/sl/fixtures/$K.mlir
grep -q "handshake.deps" "$FXS" || { echo "status=FLOW-FAILED ($FXS carries no deps list: not the force-mc fixture)" > "$OUT/result.txt"; exit 0; }
mkdir -p build/frontend/$K/comp && cp "$FXS" build/frontend/$K/comp/handshake_transformed.mlir
BDC_MEM_XBLOCK=1 python3 bdc/emit.py "$FXS" --no-top --host-mem -o /dev/null > "$OUT/deps_rule.txt" 2>&1 || { echo "status=DOES-NOT-COMPILE (bdc refused $K: $(tail -1 "$OUT/deps_rule.txt" | cut -c1-200))" > "$OUT/result.txt"; exit 0; }
grep "^emit: deps:" "$OUT/deps_rule.txt" > "$OUT/deps.txt"; rm -f "$OUT/deps_rule.txt"
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 BDC_STORE_LOOPTOKEN_MC=1 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
export BDC_MEM_XBLOCK=1
[ "$ARM" = NEG ] && export BDC_MEM_SL_NEG=1   # the negative control (header)
unset AUTO_PROVED_RW AUTO_PROVED_RW_CACHE   # header: no memo rows for the force-mc fixtures
echo "sl_cov kernel $K seed $S arm $ARM (flow v24 / v25, fixture $(md5sum < "$FXS" | cut -c1-12), rw=none; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
mkdir -p "$OUT/auto"
ST=$SHARED/state_slcov/${K}_${ARM}_$S
if [ -f "$ST/sizes_1.vh" ]; then
  mkdir -p "$RUNS/state" && cp "$ST"/* "$RUNS/state/" 2>/dev/null
  for f in "$RUNS/state"/*; do b=${f##*/}
    case $b in it_*_untrimmed.txt) mv "$f" "$RUNS/state/${b%_untrimmed.txt}.txt";; trim_*|sizes_*_trim*|snap_*) rm -f "$f";; esac
  done
  export AUTO_RESUME=$RUNS/state; how="the loop goes on"
  if grep -qE '^(CLEAN|NOT CLEAN)' "$RUNS/state/result.txt" 2>/dev/null; then export AUTO_TRIM_ONLY=1; how="the loop had finished: trim-only"; fi
  echo "resumed from SHARED/state_slcov/${K}_${ARM}_$S ($(ls "$RUNS/state" | wc -l) files; $how)" >> "$OUT/task.txt"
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
