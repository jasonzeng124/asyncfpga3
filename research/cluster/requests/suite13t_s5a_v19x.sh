#!/bin/bash
#CLUSTER array=1-8 cores=2 mem=32G time=720
# suite13t_s5a_v19x (FILED 2026-12-05 05:48 UTC): unchanged kernels at seed 1: v19 must reproduce v18's result line (sdf= included) at a shorter wall; gcd is the A/B's rolled check.
# FLOW v19 = flow v18 (suite13t_s5a_v18_1a's header, FILED 2026-12-03 20:49 UTC: v17t8 + in-place sizing as the only path + the
# memory-port LUT6_2 fix + npnr's a18, $SHARED/research_tc/npnr_a18, nextpnr 8eb763d9512916cd) with, in the branch, no task patches:
#   EXACT (no output may change; each checked before it landed):
#   * landing (a), 620f413376 / 46eecdbbc2: npnr's rule speed-ups walkc + rule3 + rule4 + rule5a (research's 61-route checks: every
#     rule output byte for byte at both bands, wall 0.39); bdc's deps rule + the portname fix (111 / 111 fixtures emit identical);
#   * v18's two task patches as code: gls_rule_portb, corner_audit_padstall; then npnr's rule5b (part of the same 61-route check);
#   * glsfast (glsval_61: 61 / 61 identical GLS lines, gate wall 0.849) and the bench harness at the cycle level, gsplit +
#     runt_scalar (gsplitval_61: 61 / 61 identical, draw wall 0.25 of glsfast's), the only GLS path for gen_bench.py benches;
#   CHANGES OUTPUT (the A/B's subject):
#   * counted-loop unrolling with no knob (PROGRAM 2026-12-04 16:00 item 1; research/data/unroll/counted_only.patch): the 12
#     kernels whose innermost loops SCEV can count get v15u2's x2 fixtures (byte-identical to the patched frontend's output) and
#     their proved-rewrite memo rows; data-dependent loops stay rolled (collatz's +23.5 % in v15u2 is avoided).
# Control: flow v18's own (kernel, seed). Own state dir (state_v19).
# PREDICTION, written before filing: v19x -- every result line equal to v18's same (kernel, seed), sdf= included (sobel s1 has none
# in v18 yet: PASS), task wall 0.30-0.60 of v18's at the median (gls-sim at 0.25, the rule at 0.39 of before). v19u -- every task
# PASS rule-clean; call latency geomean over the 12 kernels -20 % (-12 .. -30) against v18's same (kernel, seed), no kernel's mean
# worse than +5 % (v15u2 on flow v15: countloop -35.9, quadrec -33.9, xorshift -29.4, nested -25.0, lfsrfind -22.2, horner -21.4;
# local v19 xorshift s1 -40.0 %). A kernel worse than +10 % is investigated, not switched off (no per-kernel knob).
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
KS=(collatz gcd test_memory_1 spmv digitsum binary_search sobel video_filter)
NK=${#KS[@]}
K=${KS[$(( TASK - 1 + 0 ))]}; S=1
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
echo "suite13t_s5a_v19 kernel $K seed $S (flow v19; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
mkdir -p "$OUT/auto"
ST=$SHARED/state_v19/${K}_$S
if [ -f "$ST/sizes_1.vh" ]; then
  mkdir -p "$RUNS/state" && cp "$ST"/* "$RUNS/state/" 2>/dev/null
  for f in "$RUNS/state"/*; do b=${f##*/}
    case $b in it_*_untrimmed.txt) mv "$f" "$RUNS/state/${b%_untrimmed.txt}.txt";; trim_*|sizes_*_trim*|snap_*) rm -f "$f";; esac
  done
  export AUTO_RESUME=$RUNS/state; how="the loop goes on"
  if grep -qE '^(CLEAN|NOT CLEAN)' "$RUNS/state/result.txt" 2>/dev/null; then export AUTO_TRIM_ONLY=1; how="the loop had finished: trim-only"; fi
  echo "resumed from SHARED/state_v19/${K}_$S ($(ls "$RUNS/state" | wc -l) files; $how)" >> "$OUT/task.txt"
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
