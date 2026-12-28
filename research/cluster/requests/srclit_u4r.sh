#!/bin/bash
#CLUSTER array=1-36 cores=2 mem=16G time=720
# srclit_u4r (FILED 2026-12-08 by research): the ROUTED A/B of bdc's literal links (2026-12-08): a link on a value that a
# bare source fires (source -> constant -> fork; bdc/emit.py source_literals) is emitted at W=1 on 1'b0 and its readers
# take the literal's net directly, so its C-element no longer drives a 32 / 64-bit LUT-latch array. Why
# (research/data/ceret/srcfork/README.md): with that array on its output (36 / 68 readers) the router reached the
# C-element's own feedback pin last (loops 906 / 1124 ps), while the source answers in three LUTs; ce_return.py found
# the input changing before the cell's own feedback on sl_raw s1 (-28 ps FAST_MIN; a 12 ps enable dip in the GLS) and
# covariance s1 (-100 ps). No knob (a fix is just fixed). Emission: 57 + 57 of 214 fixtures change (plain / flow), the
# rest byte-identical; RTL of every changed fixture in the flow's form against the C: research/data/ceret/srcfork/rtl_new.txt.
# The A/B: suite13t_s5a_v24u4r re-run, task for task, on the 9 of its 12 arms whose netlist the change touches
# (countloop x2, lfsrfind x2 / x4 have no literal link): the same seeds 5-8, env, nextpnr and fixtures; HEAD's bdc
# without the change emits v24u4r's netlists byte for byte on all 12 (checked against 9106b433d0's). Control = v24u4r's
# own results (48 / 48 PASS). Tasks: 1-4 countloop x4, 5-8 xorshift x4, 9-12 twoloops x4, 13-16 quadrec x4, 17-20
# varshift x4, 21-24 xorshift x2, 25-28 twoloops x2, 29-32 quadrec x2, 33-36 varshift x2. State dir state_srclit.
# Latch bits the change removes (flow-form emission): countloop x4 62 (2 links), xorshift x4 372 (12), x2 186 (6),
# twoloops x4 434 (14), x2 186 (6), quadrec x4 124 (4), x2 62 (2), varshift x4 310 (10), x2 124 (4).
# LOCAL CHECK before filing: see the journal 12-08.
# PREDICTION (written before filing): (1) 36 / 36 PASS 4/4 rule-clean EQUIVALENT, as the control. (2) luts (SLICE_LUTX in
# udut) per arm, mean over seeds, below the control's mean by 60-110 % of the latch bits removed (one LUT cell per bit,
# give or take the sizer's own scatter of about +-30 cells). (3) No literal link in ceret_low.txt below +100 ps at
# FAST_MIN; worst internal (ceret_int_ps) >= 0 on at least 34 / 36. (4) lat_call_sum_ns per arm, mean over seeds, within
# -8 .. +5 % of the control's (the literal's latch is on no data path; its C-element is faster with 5 readers).
# A miss on (2) or (3) means the latch was not what made the loop long; a miss on (4) above +5 % is a cost to explain.
KS=(countloop countloop countloop countloop xorshift xorshift xorshift xorshift twoloops twoloops twoloops twoloops quadrec quadrec quadrec quadrec varshift varshift varshift varshift xorshift xorshift xorshift xorshift twoloops twoloops twoloops twoloops quadrec quadrec quadrec quadrec varshift varshift varshift varshift)
SS=(5 6 7 8 5 6 7 8 5 6 7 8 5 6 7 8 5 6 7 8 5 6 7 8 5 6 7 8 5 6 7 8 5 6 7 8)
AS=(x4 x4 x4 x4 x4 x4 x4 x4 x4 x4 x4 x4 x4 x4 x4 x4 x4 x4 x4 x4 x2 x2 x2 x2 x2 x2 x2 x2 x2 x2 x2 x2 x2 x2 x2 x2)
CT=(1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 21 22 23 24 29 30 31 32 33 34 35 36 37 38 39 40 45 46 47 48)   # the control's task
RQ=srclit_u4r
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
NK=${#KS[@]}
K=${KS[$(( TASK - 1 ))]}; S=${SS[$(( TASK - 1 ))]}
A=${AS[$(( TASK - 1 ))]}
grep -q "^def source_literals" bdc/emit.py || { echo "status=FLOW-FAILED (bdc/emit.py has no literal links: filed before they were committed)" > "$OUT/result.txt"; exit 0; }
grep -q "BDC_STORE_LOOPTOKEN_MC" bdc/emit.py && grep -qF '"$I" -ge 3' research/tools/inplace/size_step.sh || { echo "status=FLOW-FAILED (not flow v24's code)" > "$OUT/result.txt"; exit 0; }
FXD=build/frontend/$K/comp
[ -d "$FXD" ] || { echo "status=FLOW-FAILED (no $FXD to replace)" > "$OUT/result.txt"; exit 0; }
if [ "$A" = x4 ]; then
  FX=research/data/unroll4/fixtures/$K.mlir
  want=$(grep " $K.mlir\$" research/data/unroll4/fixtures/md5.txt | cut -c1-32)
  cp "$FX" "$FXD/handshake_transformed.mlir" || { echo "status=FLOW-FAILED (fixture copy)" > "$OUT/result.txt"; exit 0; }
  [ -n "$want" ] && [ "$(md5sum < "$FXD/handshake_transformed.mlir" | cut -c1-32)" = "$want" ] || { echo "status=FLOW-FAILED (fixture md5)" > "$OUT/result.txt"; exit 0; }
  printf '%s\t%s\tnone\t-\t-\tunroll4\n' "$want" "$K" >> research/data/autorw/cache_v11.tsv
else
  cmp -s cloud/fixtures/frontend/$K/comp/handshake_transformed.mlir "$FXD/handshake_transformed.mlir" || { echo "status=FLOW-FAILED (build/frontend/$K is not the flow's x2 fixture)" > "$OUT/result.txt"; exit 0; }
fi
# the proved-rewrite memo (AUTO_PROVED_RW=cache) knows only the flow's fixtures: the unrolled one gets a row "none", as every
# control route of these kernels had (rw=none, 48 / 48)
export CA_JOBS=2 DRAW_JOBS=2 PNR_TIMEOUT=21600 BDC_AUTO_REWRITES=0 CA_BENCHCAP=1 AUTO_TRIM=1 AUTO_TRIM_SCOPE=cycle AUTO_RACE_Z=4.5 AUTO_PROVED_RW=cache AUTO_OVERBUILD=3 AUTO_OVERBUILD_LATE=4 TRIM_STAGEFIX=1 AUTO_RACE_KEEP=1 AUTO_PROVED_RW_CACHE=research/data/autorw/cache_v11.tsv AUTO_LATE_AFTER_SEARCH=1 AUTO_GUARD_E=0.90,1.10 AUTO_RACE_KAPPA=0.13 BDC_MEM_FASTFALL=2 AUTO_TRIM_PORTS=1 AUTO_CKPT=1 AUTO_SEARCH_KEEPDEPTH=1 AUTO_SEARCH_OVERBUILD=4 BDC_SHIFT_MASK=1 DRAW_MODEL=m50 SUITE_CORNERS="slowmax meas" CA_CELL_BAND=m36 AUTO_PNR_RETRY=1 BDC_STORE_LOOPTOKEN=2 BDC_MEM_TOKLINK=1 BDC_STORE_LOOPTOKEN_FIFO=3 BDC_MEM_2PORT=1 BDC_STORE_OPLINK=2 BDC_MEM_TOKLINK_DEPTH=2 CA_PAD_STALL_PS=10 SUITE_NRUNS_NONDEGEN=1 AUTO_SEED_TRIES=1
export BDC_STORE_LOOPTOKEN_MC=1   # flow v24 (no effect on these scalar kernels)
echo "$RQ kernel $K seed $S arm $A (flow v24 + literal links, the $A fixture; control suite13t_s5a_v24u4r task ${CT[$(( TASK - 1 ))]}; nextpnr $(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16))" > "$OUT/task.txt"
mkdir -p "$OUT/auto"
ST=$SHARED/state_srclit/${K}_${S}_$A
if [ -f "$ST/sizes_1.vh" ]; then
  mkdir -p "$RUNS/state" && cp "$ST"/* "$RUNS/state/" 2>/dev/null
  for f in "$RUNS/state"/*; do b=${f##*/}
    case $b in it_*_untrimmed.txt) mv "$f" "$RUNS/state/${b%_untrimmed.txt}.txt";; trim_*|sizes_*_trim*|snap_*) rm -f "$f";; esac
  done
  export AUTO_RESUME=$RUNS/state; how="the loop goes on"
  if grep -qE '^(CLEAN|NOT CLEAN)' "$RUNS/state/result.txt" 2>/dev/null; then export AUTO_TRIM_ONLY=1; how="the loop had finished: trim-only"; fi
  echo "resumed from SHARED/state_srclit/${K}_${S}_$A ($(ls "$RUNS/state" | wc -l) files; $how)" >> "$OUT/task.txt"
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
