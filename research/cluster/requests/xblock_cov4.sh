#!/bin/bash
#CLUSTER array=1-8 cores=4 mem=32G time=720
# xblock_cov4 (FILED 2026-12-08 by research): xblock_cov3's cnn and covariance routes (seeds 1-4 each), re-judged at a batch
# bound that fits their calls. xblock_cov3 failed all 8 as HANGs at bench_gate.sh's GATE_TBATCH 1.2 ms, not as wrong values:
# covariance's loops are compile-time 30^3, one run 824 us (68681 bench cycles), two runs ~1.7 ms; cnn's RTL call is ~6 ms
# (memtb X plain 12.3 ms for 2 runs, slow RAM 16.3 ms; research/data/memorder/xblock/results.txt, README "xblock_cov3: two
# tests the harness cannot judge as filed"). So: GATE_TBATCH 24 ms for cnn, 4 ms for covariance (>= 1.5x the slow-RAM call
# x 2 runs; GATE_NRUNS stays 2, the bench's repeatability check).
# NO NEW LOOP: each task resumes from xblock_cov3's own FINISHED loop (its auto/ state, copied to SHARED/state_xbcov4/K_S
# when the loop wrote CLEAN, before the task removed it), AUTO_TRIM_ONLY=1: the sizer rebuilds the loop's route in place and
# auto_size.sh refuses if the sdf is not the loop's ("TRIM-ONLY FAILED (DIFFERENT ROUTE)"). Expected sdf (xblock_cov3 tasks
# 17-20 / 33-36): cnn 914bab1e 5e32b836 d9d997c1 33e03c8e; covariance 468e8092 e9022a5a 5a2d1cbf 3c8e267d.
# Corners off (SUITE_CORNERS unset; xblock_cov3 wrote P_slowmax / P_meas for covariance s1-s3 already), DRAW_JOBS=4.
# Body otherwise xblock_cov3's (environment, fixture, guards, save loop), state dir state_xbcov4.
# LOCAL CHECK (12-08 13:11, the first draft of this request, lost with /tmp at the job's requeue): the trim-only resume rebuilt
#   cnn s1's route byte for byte (sdf 914bab1e, in place in 5 evaluations, nextpnr 8eb763d9512916cd). This rewrite, local
#   TASK=5 (covariance s1) in a worktree at 6e94a6d640 + this file, 19:07-20:09 UTC: task.txt names nextpnr 8eb763d9512916cd
#   and "the loop had finished: trim-only"; "trim-only: route su_covariance_1_0 rebuilt, sdf 468e8092 (the loop's)" after
#   5 in-place evaluations (612 s); it runs on to its trim and draws here.
# PREDICTION (written before filing): 8 / 8 rebuild to the sdf above; 8 / 8 PASS 4/4 draws with every array right after every
# call (xblock_cov3's failures were the batch bound); at most 2 lost to the 720-min limit on cnn (a cnn draw is ~1000 s of vvp
# per simulated ms). A wrong array is a finding against the token: stop and look.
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
KS=(cnn covariance)
K=${KS[$(( (TASK - 1) / 4 ))]}; S=$(( (TASK - 1) % 4 + 1 ))
grep -q "def mem_xblock_rewrite" bdc/emit.py || { echo "status=FLOW-FAILED (bdc/emit.py has no BDC_MEM_XBLOCK: filed before it was committed)" > "$OUT/result.txt"; exit 0; }
grep -qF '"$I" -ge 3' research/tools/inplace/size_step.sh || { echo "status=FLOW-FAILED (size_step.sh is not v23's: no race_every_round)" > "$OUT/result.txt"; exit 0; }
# the kernel's force-mc fixture (Dynamatic's deps lists kept), in this checkout only (header)
FXS=research/data/memorder/xblock/fixtures/$K.mlir
grep -q "handshake.deps" "$FXS" || { echo "status=FLOW-FAILED ($FXS carries no deps list: not the force-mc fixture)" > "$OUT/result.txt"; exit 0; }
mkdir -p build/frontend/$K/comp && cp "$FXS" build/frontend/$K/comp/handshake_transformed.mlir
BDC_MEM_XBLOCK=1 python3 bdc/emit.py "$FXS" --no-top --host-mem -o /dev/null > "$OUT/deps_rule.txt" 2>&1 || { echo "status=DOES-NOT-COMPILE (bdc refused $K: $(tail -1 "$OUT/deps_rule.txt" | cut -c1-200))" > "$OUT/result.txt"; exit 0; }
grep "^emit: deps:" "$OUT/deps_rule.txt" > "$OUT/deps.txt"; rm -f "$OUT/deps_rule.txt"
export CA_JOBS=2 DRAW_JOBS=4 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
export BDC_MEM_XBLOCK=1
unset SUITE_CORNERS
case $K in cnn) export GATE_TBATCH=24000000;; covariance) export GATE_TBATCH=4000000;; esac   # ns per batch (header)
unset AUTO_PROVED_RW AUTO_PROVED_RW_CACHE   # header: no memo rows for the force-mc fixtures
echo "xblock_cov4 kernel $K seed $S (GATE_TBATCH=$GATE_TBATCH, trim-only from xblock_cov3's loop) (flow v23 + BDC_MEM_XBLOCK=1, fixture $(md5sum < "$FXS" | cut -c1-12), rw=none; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
mkdir -p "$OUT/auto"
ST=$SHARED/state_xbcov4/${K}_$S
grep -qE '^(CLEAN|NOT CLEAN)' "$ST/result.txt" 2>/dev/null || { echo "status=FLOW-FAILED (no finished loop in SHARED/state_xbcov4/${K}_$S: this request only re-judges xblock_cov3's routes)" > "$OUT/result.txt"; exit 0; }
if [ -f "$ST/sizes_1.vh" ]; then
  mkdir -p "$RUNS/state" && cp "$ST"/* "$RUNS/state/" 2>/dev/null
  for f in "$RUNS/state"/*; do b=${f##*/}
    case $b in it_*_untrimmed.txt) mv "$f" "$RUNS/state/${b%_untrimmed.txt}.txt";; trim_*|sizes_*_trim*|snap_*) rm -f "$f";; esac
  done
  export AUTO_RESUME=$RUNS/state; how="the loop goes on"
  if grep -qE '^(CLEAN|NOT CLEAN)' "$RUNS/state/result.txt" 2>/dev/null; then export AUTO_TRIM_ONLY=1; how="the loop had finished: trim-only"; fi
  echo "resumed from SHARED/state_xbcov4/${K}_$S ($(ls "$RUNS/state" | wc -l) files; $how)" >> "$OUT/task.txt"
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
