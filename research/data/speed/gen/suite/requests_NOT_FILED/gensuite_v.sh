#!/bin/bash
#CLUSTER array=1-60 cores=2 mem=16G time=720
# gensuite_v (prepared 2026-12-22 by a helper of research, NAME=gen_suite; FILED <UTC> by research): the generated
# simulator (research/data/speed/gen/ AT THIS COMMIT, no pinned copy: result.txt gives gen= gen_mode= gen_md5= gen_path=
# opt=; built through gen_flow's gensim.sh, applied into the task's tree from
# research/data/speed/gen/flow/gensim_flow_ours.patch while the switch commit has not landed) against vvp, our side of
# the owner's bar (PROGRAM 2026-12-21 21:20 / 22:37, glsval_61's: the same verdicts, per-call lines and edges as vvp on
# every suite kernel), on the validation kernels' shipped routes (research/data/validation/edge_tasks.txt, whose edges
# ran as val_edge_a1 / a2 / b1 / b2 / c1; owner 2026-12-22 02:05 UTC: they join the suite once their table is recorded).
# The body first copies the validation fixtures and vectors as vedge.sh does (60 routes). Task i = route i of part v in
# research/data/speed/gen/suite/routes.tsv (mkroutes.py at this commit; the longest edge task first). Body
# research/data/speed/gen/suite/gs_task.sh (its header says each step): the route rebuilt as edge_task.sh does (sdf md5
# = the spec's, else NO-CHECK REBUILD-FAILED); each judged rung's bits by mkrung.sh from the reference's trims (fasm md5
# = the reference's); the GLS environment as margin_gate.sh meas builds it, without iverilog; gen_sim.py + gcc -O2, one
# binary per generated code; every judged (rung, META) run with bench_gate.sh's plusargs (TBATCH as edge_task.sh sets
# it); the verdict by bench_gate.sh's own code, kept as edge_task.sh keeps it (the last line of stdout + stderr: 52
# reference verdicts are bench_gate's ValueError on an x output); the edge replayed from the generator's verdicts
# (edge_from.py) against the reference's; a FRESH vvp net-trace window (3 us, the depth-1 nets of tb_ps.dut,
# cmp_trace.py) on ship and on the first failing rung, compared twice: the binary as the runs used it on the cell-output
# n nets (its collapsed ICBUF wire nets keep no values) and the same binary with -faithful on every net. Compared as in
# gensuite_a.sh (research/data/speed/gen/suite/ref/val_K_sS_FORM.ref). vvp does not run the searches again. Status per
# route: SAME (every compared run, the edge and both traces the same, nothing unchecked) / DIFFERS (anything compared
# differs) / NO-CHECK (the reason quoted; a generator refusal as it printed it). Routes that
# research/data/speed/gen/census.tsv says the generator refuses are not filed (routes.tsv part R: 28 RAMB18 PORTB=1, 8
# DSP48E1 BCASC=1 at this commit; mkroutes.py moves them back when the census changes). Known refusal at run time, not
# in the census: an x in the bench's DONE / HANG string merge (lfsrfind s1's d4, whose reference verdict is bench_gate's
# ValueError on an x output; 43 of the filed routes have such a run, most at the first failing rung, which the edge
# needs). gcc on the farm: /usr/bin/gcc 13.3.0 (results/np_np_probe_walkc/1/summary.txt; oracle_mem.sh compiles there
# too), the bot node's version; the generated code needs libc and libm only. TC = $SHARED/research_tc/npnr_a18 (nextpnr
# 8eb763d9512916cd), as every reference edge.
# time: 720 (the cap; 3x is more). Model (research/data/speed/gen/suite/cost/cost3.py: the reference edge task's own
# phase profile minus vvp and the knife-edge rule, plus gcc -O2 per judged rung, 70 s measured, the generated runs and
# two trace windows; 2 cores): longest ns_search s3 x2 ~257 min; val_edge_a1 / a2 / b1 / b2 / c1 ran 7-540 min. Local
# wall: test_memory_12 s4 1315-1580 s (with its rebuild), lfsrfind s1 1245-2049 s (rebuild reused).
# LOCAL CHECK: bot node, 2026-12-22, J=1, load 80-100 on 16 CPUs; outputs research/data/speed/gen/suite/local/.
# GENERATOR: the body runs the generator of the checkout it runs from (no pinned copy); result.txt records gen=
# (commit), gen_mode= (collapse or faithful, read from rt.c) and gen_md5= (gen_sim.py + the C runtime). The checks below
# ran the committed stage-4 generator (collapse default, the body's own recipe at -O2) unless marked; with gen_prim's
# patches the default is faithful and the trace step compares the default run on every net: test_memory_12 s4 x2 on
# stage 4 + fix_vvp_functor_order + fix_collapse_default_off (gen_md5 fc0f9d57, an approximation of
# gen_prim_combined.patch, which was not delivered yet), built through gen_flow's gensim.sh at -O1 as these requests
# build: SAME (5/5 runs, edge, traces 2/2 IDENTICAL on every net). Generator stage 4 (this tree at 7df5a771a7):
# test_memory_12 s4 x2 (part v) SAME (5/5 runs by md5, edge, traces 2/2 IDENTICAL in both modes); lfsrfind s1 x2 NO-
# CHECK (8/9 runs SAME; d4_m0 refused at run time, an x in the DONE/HANG merge, so the edge is incomplete; ship trace
# IDENTICAL); dot2 s4 x2 (part a; 2 RAMB18, a DSP48E1 multiply) SAME (5/5 runs, edge, traces 2/2); branchloop s4 p8 in
# part c's mode SAME (9/9 runs: 8 verdict lines + ship against a fresh vvp judge; the 6 rungs remade with rows.tsv's
# fasm md5s; edge; traces 2/2; 3619 CPU s, rebuild 2007, ke_iter 483). Stage 3: test_memory_12 s4 SAME; negative control
# lfsrfind s1 with GS_NEG=1 (+1 ps on one ICBUF in ship's table) DIFFERS: every run and the n-net trace stayed the same,
# only the -faithful trace saw it (w9997 at 862 vs 861 ps).
# PREDICTION (written before filing): SAME on the 51 validation routes with no x-output run (no validation route has
# RAMB18 port B), NO-CHECK on the 9 with one and on any DSP48E1 configuration the generator refuses (census.tsv does not
# cover validation); DIFFERS on none. These hold for the generator with gen_prim's combined patch (faithful default;
# runs ~10-40 % slower, under 1 % of a task). Filed on the stage-4 generator without it, a DIFFERS at a same-ps RAMB18
# CLK/EN or FF tie would be one of gen_prim's bugs 1-3, not a new finding.
set -uo pipefail
PART=v; NAME=gensuite_$PART
IFS=$'\t' read -r N PT K S F SPEC REF SRC TCS GSS RN < <(grep -v '^#' research/data/speed/gen/suite/routes.tsv | awk -F'\t' -v p="$PART" -v t="$TASK" '$2 == p && $1 == t')
[ -n "${SPEC:-}" ] || { echo "status=NO-CHECK reason=no-route-$TASK-in-part-$PART" > "$OUT/result.txt"; exit 0; }
export BQ_FASM_REPORT=1 TC=$SHARED/research_tc/npnr_a18
unset NEXTPNR_ASYNC_GRAPH
TC=$TC BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 || { echo "status=NO-CHECK reason=toolchain.sh-FAILED spec=$SPEC" > "$OUT/result.txt"; exit 0; }
# the generator's path in the flow (gen_flow, research/data/speed/gen/flow/): research/tools/eventgraph/gensim.sh, taken
# into THIS task's tree from the committed patch when the checkout does not have it yet (after the switch commit it
# does); gs_task.sh builds through it when present (gen_path=gensim.sh in result.txt), else by the same recipe (own)
GFP=research/data/speed/gen/flow/gensim_flow_ours.patch
if [ ! -f research/tools/eventgraph/gensim.sh ] && [ -f $GFP ]; then
  git apply --include=research/tools/eventgraph/gensim.sh $GFP > "$OUT/gensim_apply.txt" 2>&1 \
    && echo "gensim.sh applied from $GFP (sha256 $(sha256sum < $GFP | cut -c1-16))" >> "$OUT/gensim_apply.txt" \
    || echo "gensim.sh NOT applied: gs_task.sh builds by its own recipe (gen_path=own)" >> "$OUT/gensim_apply.txt"
fi
V=research/data/validation
# no "is a suite kernel" guard: once research/data/validation/merge/suitejoin.patch is applied the 21 are suite kernels
# and cloud/fixtures holds the same files (its emission check: 24/24 byte-identical); this copies the fixture the
# validation edge was routed from, before or after the merge
FXD=build/frontend/$K/comp; rm -rf "$FXD" && mkdir -p "$FXD" && cp $V/fixtures/frontend/$K/comp/* "$FXD/" \
  && { [ "$F" = x2 ] || cp $V/fixtures/frontend_$F/$K/comp/handshake_transformed.mlir "$FXD/handshake_transformed.mlir"; } \
  || { echo "status=NO-CHECK reason=fixture-copy-$K-$F spec=$SPEC" > "$OUT/result.txt"; exit 0; }
if [ -f $V/vec/$K.hex ]; then
  [ ! -e kernels/$K ] && cp $V/vec/$K.hex research/data/suite/vec/$K.hex || { echo "status=NO-CHECK reason=vec-copy spec=$SPEC" > "$OUT/result.txt"; exit 0; }
fi
echo "$NAME task $TASK: $K s$S $F $SPEC ref $REF from $SRC (TC npnr_a18; nextpnr $(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16); $(gcc --version | head -1))" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!
GS_J=${JOBS:-2} research/data/speed/gen/suite/gs_task.sh "$SPEC" "$REF" "$RUNS/gs" > "$OUT/gs.log" 2>&1
kill $PP 2>/dev/null; wait $PP 2>/dev/null
E=$RUNS/gs
cp "$E/result.txt" "$OUT/result.txt" 2>/dev/null || echo "status=NO-CHECK reason=gs_task.sh-left-no-result spec=$SPEC" > "$OUT/result.txt"
for f in rows.tsv edge.txt notes.txt cost.tsv log.txt exp.txt ladder.txt ke_iter.out; do [ -f "$E/$f" ] && cp "$E/$f" "$OUT/"; done
tail -3 "$E/rebuild.txt" > "$OUT/rebuild.txt" 2>/dev/null
[ -d "$E/vvp_ship" ] && { mkdir -p "$OUT/vvp_ship"; cp "$E"/vvp_ship/verdict.txt "$E"/vvp_ship/benchres.txt "$OUT/vvp_ship/" 2>/dev/null; }
mkdir -p "$OUT/g"
for d in "$E"/g/*/; do n=$(basename "$d"); mkdir -p "$OUT/g/$n"
  for f in verdict.txt benchres.txt gensim.err nocheck.txt gen.log mkrung.txt key.txt trace/cmp.txt; do [ -f "$d/$f" ] && cp "$d/$f" "$OUT/g/$n/$(basename "$f")"; done
done
# the generator's whole log of a run that differs (the reference's is on claude/cluster), at most 6, 400 kB each
awk -F'\t' '$3 == "DIFFERS" {print $1 "_m" $2}' "$E/rows.tsv" 2>/dev/null | head -6 | while read -r n; do head -c 400000 "$E/g/$n/run.log" > "$OUT/g/$n/run.log"; done
cat "$OUT/result.txt" >> "$OUT/task.txt"
exit 0
