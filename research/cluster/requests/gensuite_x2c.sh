#!/bin/bash
#CLUSTER array=1-40 cores=2 mem=32G time=720
# gensuite_x2c (prepared 2026-12-22 by a helper of research, NAME=gsx; FILED 2026-12-22T15:09Z by research): the generated simulator
# (research/data/speed/gen/ AT THIS COMMIT: after gen stage 6 + gen_dyn_*, and gen_x7, i.e. HEAD e6eaf83335 or later) against vvp
# with gs_task.sh v2 (audit T268 Q4 4a-4c fixed: an rc other than 0 or the generator's NAMED refusal = FAILED, never SAME;
# the lines before a refusal compared; cut-short references refused as REF-CUT-SHORT, gen_x7's suite/cut_short.tsv
# included; a harness failure -- a fresh vvp that fails, cmp_trace.py OOM-killed as on gensuite_c/6 -- = TOOL-FAILED, not
# DIFFERS; trace windows capped at GS_TRACE_MAXCH=40 M vvp-side changes, ~9 GB for cmp_trace.py), our side of the owner's bar (PROGRAM 2026-12-21 21:20 / 22:37: the same verdicts, per-call lines
# and edges as vvp on every suite kernel).  Tasks: part c's 38 routes AT FULL LEVEL (GS_LADDER=1: the rungs remade by ke_iter.sh / ladder.py with rows.tsv's fasm md5s, and
# EVERY judged (rung, META) run ALSO run by a FRESH vvp exactly as edge_task.sh's judge() runs it -- margin_gate.sh meas,
# its TBATCH / META_SEED: that whole log is the reference; the generator's run.log must equal it byte for byte, and its
# verdict and benchres too; the edge replayed on both engines' verdicts must agree) + part b's NO-CHECK route (b/5
# iterative_sqrt s2 u8, file reference, its @ANE refusal now modelled).  quadrec s1 u8 is split in two tasks (A: 10 runs;
# B: d5_m0 alone, GS_TB=36384 = the stored search's TBATCH, GS_TRACE_PS=300000 because the 3 us d5 window OOMed
# gensuite_c/6); merge A + B with x2/gs_merge.py.  GS_NOREF (no vvp started, REF-CUT-SHORT by name): horner s2 u8 d8_m0
# (~715 h of vvp by the model; the route's first failing rung) and digitdiv s1 x2 d6_m0 (~51 h; below the first failure).
# Covers gen_x7's 18 part-c x-field runs compared on the verdict line only by gensuite_c: 17 at full level here (x2/xruns_x2.tsv
# names each run's task); horner s2 d8_m0 cannot be (GS_NOREF).
# Task i = line i of request gensuite_x2c in research/data/speed/gen/suite/routes_x2.tsv (x2/mkroutes_x2.py; columns req task part
# kernel seed form spec ref mode runsel xenv est_min source).  Status per route (result.txt): SAME / DIFFERS / FAILED /
# TOOL-FAILED / REF-CUT-SHORT / NO-CHECK (gs_task.sh v2's header).  TC = $SHARED/research_tc/npnr_a18 (nextpnr 8eb763d9512916cd), as
# every reference edge; toolchain.sh first.  gcc on the farm: /usr/bin/gcc 13.3.0.
# time: 720 (the cap): gensuite_c's longest task took 6 h 18 (horner s2), x3 > 720; the fresh vvp adds to it.  GS_DEADLINE = start + (time - 45) min: no fresh vvp runs past it (cut = REF-CUT-SHORT), no trace window starts
# 20 min after it (not run = NO-CHECK); the task still writes its result.  Model wall per task (2 cores): sum 5547 min
# over 37 priced tasks, max 880 min: ~180 core-h.
# PREDICTION (written before filing): REF-CUT-SHORT on horner s2 u8 and digitdiv s1 x2 (GS_NOREF, by name) and on any run the deadline cuts; c/6
# quadrec s1 only after gs_merge.py; fold64 s1 x4 (gensuite_c DIFFERS on the verdict of d6_m0, whose STORED row is a
# cut-short vvp: suite/cut_short.tsv, gen_x7) SAME against the fresh vvp only if its vvp (5.4 h by the model; gen_x7: 8-13 h locally) ends within the ~8.6 h the deadline leaves, else REF-CUT-SHORT on d6_m0 alone (gen_x7's local full vvp, due ~19:30-20:00 UTC 12-22, answers it separately); the rest SAME (per-call lines below ship never compared on
# part c before: any DIFFERS there is new information, not a regression).
# LOCAL CHECK: FARM-LIKE TASKS (2026-12-22, bot node, load ~60 on 16 CPUs; clones at b685d00778 + the v2 files, build/frontend
# from cloud/fixtures/frontend as the farm fills it, cwd the clone's root, TASK / JOBS / OUT / RUNS / SHARED set, TMPDIR on /tmp;
# nextpnr 8eb763d9512916cd, npnr_a18, toolchain.sh passed; gen_md5 195dfdd5 = HEAD's generator; x2/evidence/local/):
# collatz s1 p8 (part c, GS_LADDER=1, JOBS=2): SAME, 11/11 whole run.logs byte-identical to a fresh vvp's (d6_m0's x run
# included), edge d4 / first fail d5 the same three ways, traces 2/2 IDENTICAL, 6212 s wall; mul_example s1 x2 (part R,
# port B, JOBS=1): SAME 5/5, edge same, traces 2/2, 1145 s; the same route with GS_NEG=1 through THIS body (gensuite_x2r
# task 36) and the final gs_task.sh: DIFFERS (ship trace: w9630 861 vs 862 ps), 1840 s.  Negative controls of v2's own
# compare code (x2/tools/negctl_v2.sh): 38/38 as expected (x2/evidence/negctl_v2/summary.tsv).
NAME=gensuite_x2c; TLIM=720
set -uo pipefail
T0S=$(date +%s)
IFS=$'\t' read -r RQ N PT K S F SPEC REF MODE RSEL XENV EST SRC < <(grep -v '^#' research/data/speed/gen/suite/routes_x2.tsv | awk -F'\t' -v q="$NAME" -v t="$TASK" '$1 == q && $2 == t')
[ -n "${SPEC:-}" ] || { echo "status=NO-CHECK reason=no-route-$TASK-in-$NAME" > "$OUT/result.txt"; exit 0; }
export BQ_FASM_REPORT=1 TC=$SHARED/research_tc/npnr_a18
unset NEXTPNR_ASYNC_GRAPH
TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "status=NO-CHECK reason=toolchain.sh-FAILED spec=$SPEC" > "$OUT/result.txt"; exit 0; }
# the generator's path in the flow: research/tools/eventgraph/gensim.sh, taken into THIS task's tree from the committed
# patch when the checkout does not have it yet (after the switch commit it does)
GFP=research/data/speed/gen/flow/gensim_flow_ours.patch
if [ ! -f research/tools/eventgraph/gensim.sh ] && [ -f $GFP ]; then
  git apply --include=research/tools/eventgraph/gensim.sh $GFP > "$OUT/gensim_apply.txt" 2>&1 \
    && echo "gensim.sh applied from $GFP (sha256 $(sha256sum < $GFP | cut -c1-16))" >> "$OUT/gensim_apply.txt" \
    || echo "gensim.sh NOT applied: gs_task.sh builds by its own recipe (gen_path=own)" >> "$OUT/gensim_apply.txt"
fi
if [ "$PT" = v ]; then
# part v: gensuite_v's fixture prelude (the validation edge's frontend fixture and vector file, as gensuite_v.sh copies them)
V=research/data/validation
FXD=build/frontend/$K/comp; rm -rf "$FXD" && mkdir -p "$FXD" && cp $V/fixtures/frontend/$K/comp/* "$FXD/" \
  && { [ "$F" = x2 ] || cp $V/fixtures/frontend_$F/$K/comp/handshake_transformed.mlir "$FXD/handshake_transformed.mlir"; } \
  || { echo "status=NO-CHECK reason=fixture-copy-$K-$F spec=$SPEC" > "$OUT/result.txt"; exit 0; }
if [ -f $V/vec/$K.hex ]; then
  [ ! -e kernels/$K ] && cp $V/vec/$K.hex research/data/suite/vec/$K.hex || { echo "status=NO-CHECK reason=vec-copy spec=$SPEC" > "$OUT/result.txt"; exit 0; }
fi
fi
echo "$NAME task $TASK: part $PT $K s$S $F $SPEC ref $REF mode $MODE runsel $RSEL env $XENV (TC npnr_a18; nextpnr $(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16); $(gcc --version | head -1)) source $SRC" > "$OUT/task.txt"
XE=(GS_J=${JOBS:-2} GS_DEADLINE=$((T0S + (TLIM - 45) * 60)))   # 45 min: the trace windows (<= 42 min on gensuite_c) + the copy-out
[ "$MODE" = fresh ] && XE+=(GS_LADDER=1 OE_J=${JOBS:-2} CA_JOBS=${JOBS:-2})
[ "$RSEL" != - ] && XE+=("GS_RUNSEL=${RSEL//,/ }")
# per-route settings (routes_x2.tsv column xenv: K=V tokens, commas inside V = spaces): GS_TB, GS_NOREF, GS_TRACE_PS
if [ "$XENV" != - ]; then for kv in $XENV; do XE+=("${kv//,/ }"); done; fi
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!
env "${XE[@]}" research/data/speed/gen/suite/gs_task.sh "$SPEC" "$REF" "$RUNS/gs" > "$OUT/gs.log" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
E=$RUNS/gs
cp "$E/result.txt" "$OUT/result.txt" 2>/dev/null || echo "status=NO-CHECK reason=gs_task.sh-left-no-result spec=$SPEC" > "$OUT/result.txt"
for f in rows.tsv edge.txt edge_gen.txt edge_vvp.txt notes.txt cost.tsv log.txt exp.txt ladder.txt ke_iter.out build_tail.txt; do [ -f "$E/$f" ] && cp "$E/$f" "$OUT/"; done
tail -3 "$E/rebuild.txt" > "$OUT/rebuild.txt" 2>/dev/null
# per run: both engines' verdict / benchres / class (v/ = the fresh vvp reference), and every whole log's md5
for side in g v; do
  for d in "$E"/$side/*/; do [ -d "$d" ] || continue; n=$(basename "$d"); mkdir -p "$OUT/$side/$n"
    for f in verdict.txt verdict.refused.txt verdict.failed.txt verdict.cut.txt benchres.txt class.txt rc.txt gensim.err nocheck.txt failed.txt gen.log mkrung.txt key.txt trace/cmp.txt; do
      [ -f "$d/$f" ] && cp "$d/$f" "$OUT/$side/$n/$(basename "$f")"; done
    [ -f "$d/run.log" ] && printf '%s\t%s\t%s\t%s\n' "$side" "$n" "$(md5sum < "$d/run.log" | cut -c1-32)" "$(wc -l < "$d/run.log")" >> "$OUT/logmd5.tsv"
  done
done
# whole logs of the runs that are not SAME (both engines; at most 8, 400 kB each)
awk -F'\t' '$3 != "SAME" {print $1 "_m" $2}' "$E/rows.tsv" 2>/dev/null | head -8 | while read -r n; do
  for side in g v; do [ -f "$E/$side/$n/run.log" ] && head -c 400000 "$E/$side/$n/run.log" > "$OUT/$side/$n/run.log"; done; done
echo "wall_s $(( $(date +%s) - T0S ))" >> "$OUT/task.txt"
cat "$OUT/result.txt" >> "$OUT/task.txt"
exit 0
