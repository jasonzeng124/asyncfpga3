#!/bin/bash
#CLUSTER array=1-43 cores=2 mem=32G time=720
# gensuite_x (prepared 2026-12-22 by a helper of research, NAME=gen_suite; FILED <UTC> by research): the generated
# simulator (research/data/speed/gen/ AT THIS COMMIT, no pinned copy: result.txt gives gen= gen_mode= gen_md5= gen_path=
# opt=; built through gen_flow's gensim.sh, applied into the task's tree from
# research/data/speed/gen/flow/gensim_flow_ours.patch while the switch commit has not landed) against vvp, our side of
# the owner's bar (PROGRAM 2026-12-21 21:20 / 22:37, glsval_61's: the same verdicts, per-call lines and edges as vvp on
# every suite kernel), on the filed routes whose reference has a judged run with an x output
# (research/data/speed/gen/suite/routes_x.tsv: 27 of part a, 1 of b, 6 of c, 9 of v), which gensuite_a / b / c / v can
# only call NO-CHECK while the generator refuses such a run (bench.c: 'bs[1] is x: the DONE/HANG string merge is not
# covered', exit 4). NOT TO BE FILED until the generator covers that case. Task i = line i of routes_x.tsv, run exactly
# as its own part runs it (part v's fixture prelude, part c's GS_LADDER=1); mem 32G for the b / c routes (43 routes).
# Task i = route i of part x in research/data/speed/gen/suite/routes.tsv (mkroutes.py at this commit; the longest edge
# task first). Body research/data/speed/gen/suite/gs_task.sh (its header says each step): the route rebuilt as
# edge_task.sh does (sdf md5 = the spec's, else NO-CHECK REBUILD-FAILED); the rungs as the route's own part makes them;
# the GLS environment as margin_gate.sh meas builds it, without iverilog; gen_flow's gensim.sh build (gen_sim.py, then
# gcc -O1 once per structure hash + code key; GENSIM-REFUSED exit 3 = that rung NO-CHECK); every judged (rung, META) run
# with bench_gate.sh's plusargs (TBATCH as edge_task.sh sets it); the verdict by bench_gate.sh's own code, kept as
# edge_task.sh keeps it (the last line of stdout + stderr: 52 reference verdicts are bench_gate's ValueError on an x
# output); the edge replayed from the generator's verdicts (edge_from.py) against the reference's; a FRESH vvp net-trace
# window (3 us, the depth-1 nets of tb_ps.dut, cmp_trace.py) on ship and on the first failing rung, compared on every
# scalar net with the binary as the runs used it (the generator's default is -faithful at this commit; with a collapse
# default gs_task.sh compares the n nets and adds a -faithful run). Compared as the route's own part compares. Status
# per route: SAME (every compared run, the edge and both traces the same, nothing unchecked) / DIFFERS (anything
# compared differs) / NO-CHECK (the reason quoted; a generator refusal as it printed it). Routes that
# research/data/speed/gen/census.tsv says the generator refuses are not filed (routes.tsv part R: 28 RAMB18 PORTB=1 --
# stage 5 models it only behind GENSIM_PORTB=1, checked on fill x2 s1 -- and 8 DSP48E1 BCASC=1 at this commit;
# mkroutes.py moves them back when the census changes). Known refusal at run time, not in the census: an x in the
# bench's DONE / HANG string merge (lfsrfind s1's d4, whose reference verdict is bench_gate's ValueError on an x output;
# 43 of the filed routes have such a run, most at the first failing rung, which the edge needs; routes_x.tsv lists them
# for gensuite_x.sh). gcc on the farm: /usr/bin/gcc 13.3.0 (results/np_np_probe_walkc/1/summary.txt; oracle_mem.sh
# compiles there too), the bot node's version; the generated code needs libc and libm only. TC =
# $SHARED/research_tc/npnr_a18 (nextpnr 8eb763d9512916cd), as every reference edge.
# time: 720 (the cap): its routes are parts a / b / c / v's, up to an x8 rebuild and part c's ladder.
# LOCAL CHECK: FARM-LIKE TASK AT 9ec2733f40 (2026-12-22, bot node, load ~90 on 16 CPUs): a fresh worktree at 9ec2733f40,
# build/frontend filled from cloud/fixtures/frontend as the farm fills it and nothing else, cwd its root, TASK=86 JOBS=2
# OUT RUNS SHARED set (TMPDIR on /tmp), this request's body as committed
# (research/data/speed/gen/suite/requests_NOT_FILED/gensuite_a.sh): task 86 = dot2 s4 x2 (2 RAMB18 on port A and a
# DSP48E1 multiply: the functor-order fix acts on the RAMB18 CLK / EN arcs): SAME in 772 s wall (JOBS=2; 1446 CPU s:
# rebuild 1010, mkrung 90, env 187, gensim.sh gen 2 + gcc -O1 103 for 3 structures, runs 13, fresh vvp trace windows
# 41): 5/5 runs by verdict and benchres md5, edge ke / ke1 the same, traces 2/2 IDENTICAL on every net (10029 nets,
# 130814 and 129541 changes); result.txt gen=9ec2733f40 gen_mode=faithful gen_md5=184db0e5 gen_path=gensim.sh opt=-O1;
# gensim_apply.txt: applied from the patch. GENERATOR at 9ec2733f40 = stage 5 + 5b + gen_prim's combined fixes (vvp
# functor order, -faithful default), sha256: gen_sim.py
# 6612355ba546c74f9a68b5a4fd10ad21c7ce63cc3b0e560397eb33e4ef95571b, netparse.py
# a5a31e9e3696795fb944efb6354f1ba9c6ed54ac945347e7bf92ddd3e17d0c0e, ext.py
# 085c9419acf5c12308a74ecec56561e9f17f3918bf956d3e5596cb381060f100, rt.c
# 0244c21a1b49a63cd7380c6c7358d3ec10d7bcdba8cecb8722c488db042078ed, rt_ext.c
# c9d65be22344bb6236d127b6adb15ad2cad73fdb5aef6a4b80e3dc83b7907d3a, bench.c
# bbae2fd4f0d87dfb61b02adb02ddac7bb9abd05e3e2fbcc1bdcbc47edceb3290, bench_dyn.c
# a12172a669122bc2c7f12b9f1a2f1b5eeab11fc28c33ec7697aebb3a4cac4b5f; gensim.sh from gen_flow's gensim_flow_ours.patch
# 57127930d91196d0a3fbc1ffcb4bec65eb440af38443ffaf5ab092d5ade42953 (research/data/speed/gen/suite/gen_sha256.txt).
# EARLIER CHECKS on older generators (research/data/speed/gen/suite/local/): stage 4 + gen_prim's two patches through
# gensim.sh at -O1: test_memory_12 s4 x2 SAME (5/5 runs, edge, traces 2/2 on every net); stage 4 (own build, -O2): dot2
# s4 SAME, test_memory_12 s4 SAME, branchloop s4 p8 in part c's mode SAME (9/9 runs, the 6 rungs remade with rows.tsv's
# fasm md5s, edge, traces 2/2), lfsrfind s1 NO-CHECK (d4_m0 refused at run time: the x refusal); stage 3: negative
# control lfsrfind s1 with GS_NEG=1 (+1 ps on one ICBUF of ship's table) DIFFERS (only the every-net trace saw it),
# mul_example s1 NO-CHECK (RAMB18 PORTB refused).
# PREDICTION (written before filing): filed before the generator covers the x merge: all 43 NO-CHECK (the refusal).
# Filed after: SAME on all 43 (verdicts, per-call lines, the edge, traces), DIFFERS on none; a ValueError reference
# verdict is bench_gate's own output on an x, so the generator must print the same x for the verdict line to match.
set -uo pipefail
NAME=gensuite_x; TASK_X=$TASK
IFS=$'\t' read -r XI PART TASK XK XS XF XR < <(awk -F'\t' -v t="$TASK_X" '!/^#/ && $1 == t' research/data/speed/gen/suite/routes_x.tsv)
[ -n "${PART:-}" ] || { echo "status=NO-CHECK reason=no-route-$TASK_X-in-routes_x.tsv" > "$OUT/result.txt"; exit 0; }
echo "gensuite_x task $TASK_X = part $PART task $TASK ($XK s$XS $XF; the reference's x-output runs: $XR)" > "$OUT/x.txt"
XENV=; [ "$PART" = c ] && XENV="GS_LADDER=1 OE_J=${JOBS:-2} CA_JOBS=${JOBS:-2}"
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
if [ "$PART" = v ]; then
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
fi
echo "$NAME task $TASK: $K s$S $F $SPEC ref $REF from $SRC (TC npnr_a18; nextpnr $(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" | cut -c1-16); $(gcc --version | head -1))" > "$OUT/task.txt"
python3 research/tools/prof/phase_prof.py $$ "$OUT/phases.txt" 2 & PP=$!
env $XENV GS_J=${JOBS:-2} research/data/speed/gen/suite/gs_task.sh "$SPEC" "$REF" "$RUNS/gs" > "$OUT/gs.log" 2>&1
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
