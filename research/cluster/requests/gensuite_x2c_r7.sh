#!/bin/bash
#CLUSTER array=7 cores=2 mem=32G time=720
# FILED by research 2026-12-23 00:24 UTC at the SWITCHED head (chain 1-7 landed, ea374ddf62): it runs the LANDED generator against the stored vvp reference, i.e. the bar on the generator that now ships. Checked here: bash -n, the route row and the reference resolve at HEAD; not start-tested locally (one task, ran on the farm before).
# gensuite_x2c_r7 (DRAFT by helper genbar 2026-12-22, NOT FILED): a rerun of gensuite_x2c task 7 ONLY -- quadrec s1 u8, split A
# (GS_RUNSEL ship_m0,ke_m0,ke1_m0,d1_m0,d2_m0,d3_m0,d4_m0,d6_m0,d4_m1,d4_m2; split B = gensuite_x2c task 8). gensuite_x2c's task 7
# FAILED at 16:29Z after 58 min with NO exit code and no result.txt (results/gensuite_x2c/7: log.txt / phases.txt only; the
# farm's preemption pattern, journal 12-22 17:13). Body = gensuite_x2c.sh's, byte for byte below the header (checked: the x2c
# rows of routes_x2.tsv, the body, gs_task.sh, edge_from.py, mkref.py, cut_short.tsv, ref/quadrec_s1_u8.ref and
# research/tools/ouredge are unchanged between x2c's checkout 80387e3b99 and d8b4c087c4, and the generator is the same
# gen_md5 195dfdd5). NAME stays gensuite_x2c: the body looks its route up in routes_x2.tsv by NAME and TASK (array=7 -> line 7).
# Results land in results/gensuite_x2c_r7/7/; merge with task 8: x2/gs_merge.py research/data/speed/gen/suite/ref/quadrec_s1_u8.ref
# OUTDIR results/gensuite_x2c_r7/7 results/gensuite_x2c/8.
# time 720 (cap): no completed history for this split; routes_x2.tsv prices it at 420 min (2 cores), x3 > 720. mem 32G as x2c.
# PREDICTION: SAME (10 runs against a fresh vvp each, d6_m0 an x-field run gen_x7 listed; edge replayed after the merge).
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
