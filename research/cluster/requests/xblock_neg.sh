#!/bin/bash
#CLUSTER array=1-16 cores=2 mem=16G time=480
# xblock_neg (FILED 2026-12-08 by research): a ROUTED negative control for the cross-block memory-order token
# (BDC_MEM_XBLOCK, on by default since 2d1b88e2a7). Audit T259 (claude/audit audit/REPORT.md, ON CALL 2026-12-08) found the
# briefed control (BDC_MEM_XBLOCK_NEG=1: each block's first accessor takes no token, the per-block joins kept) cannot fail
# on the 24 force-mc tests -- other orderings cover them -- and gave shapes where only the token orders: au_dw (a do-while's
# exit load, address through a data cond_br alone) and au_it (a then-block loading what its predecessor block just stored).
# They are kernels/au_dw and kernels/au_it here (au_it in unsigned arithmetic: the audit's int form overflows), force-mc
# fixtures by dyn_forcemc.sh (research/data/memorder/xblock/fixtures), vectors research/data/suite/vec/au_{dw,it}.hex
# (UB check clean at 1 and 2 runs per call; written arrays filled with -900000 .. -800000, which the kernels never write).
# RTL in the flow's exact form (research/data/memorder/xblock/neg/rtl.txt): default 8 / 8 PASS, NEGJ 8 / 8 FAIL with wrong
# values (plain, ram-slow 40, jitter 1 / 2).
# Tasks: 1-4 au_dw X s1-4, 5-8 au_dw NEGJ s1-4, 9-12 au_it X s1-4, 13-16 au_it NEGJ s1-4. xblock_cov2's body and
# environment (flow v23's env + BDC_MEM_XBLOCK=1 = flow v24's form for these, mc_identity.txt) but for the list, the arm
# and the state dir (state_xbneg).
# LOCAL CHECK before filing: TASK=1 (au_dw X s1) and TASK=5 (au_dw NEGJ s1) in a worktree at 929fd90c28 + these files, 08:20 UTC:
#   the deps rule accepted the access, nextpnr 8eb763d9512916cd, auto_size started (X 82 lines, NEGJ 78: the token's links
#   are gone in NEGJ; both 255 elements); both run on here.
# PREDICTION (written before filing): X 8 / 8 PASS 4/4 rule-clean EQUIVALENT with every array right after every call; NEGJ
# 8 / 8 not PASS, each with a wrong result or array (not a timeout or a build failure): a NEGJ task that PASSES means the
# routed circuit orders the access by something else, and is a finding against this control, not for the token.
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
KS=(au_dw au_dw au_it au_it); ARMS=(X NEGJ X NEGJ)
K=${KS[$(( (TASK - 1) / 4 ))]}; ARM=${ARMS[$(( (TASK - 1) / 4 ))]}; S=$(( (TASK - 1) % 4 + 1 ))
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
[ "$ARM" = NEGJ ] && export BDC_MEM_XBLOCK_NEG=1   # the negative control (header)
unset AUTO_PROVED_RW AUTO_PROVED_RW_CACHE   # header: no memo rows for the force-mc fixtures
echo "xblock_neg kernel $K seed $S arm $ARM (flow v23 + BDC_MEM_XBLOCK=1, fixture $(md5sum < "$FXS" | cut -c1-12), rw=none; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
mkdir -p "$OUT/auto"
ST=$SHARED/state_xbneg/${K}_${ARM}_$S
if [ -f "$ST/sizes_1.vh" ]; then
  mkdir -p "$RUNS/state" && cp "$ST"/* "$RUNS/state/" 2>/dev/null
  for f in "$RUNS/state"/*; do b=${f##*/}
    case $b in it_*_untrimmed.txt) mv "$f" "$RUNS/state/${b%_untrimmed.txt}.txt";; trim_*|sizes_*_trim*|snap_*) rm -f "$f";; esac
  done
  export AUTO_RESUME=$RUNS/state; how="the loop goes on"
  if grep -qE '^(CLEAN|NOT CLEAN)' "$RUNS/state/result.txt" 2>/dev/null; then export AUTO_TRIM_ONLY=1; how="the loop had finished: trim-only"; fi
  echo "resumed from SHARED/state_xbneg/${K}_${ARM}_$S ($(ls "$RUNS/state" | wc -l) files; $how)" >> "$OUT/task.txt"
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
