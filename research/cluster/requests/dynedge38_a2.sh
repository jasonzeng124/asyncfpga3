#!/bin/bash
#CLUSTER array=21-40 cores=4 mem=16G time=90
# dynedge38_a2 (SPLIT 2026-12-05 from dynedge38_a, which waited from 2026-12-03 22:30 UTC: at 4 cores x 50 at a time it
# needed all 200 farm cores free at once and never got them). Tasks 21-40 of dynedge38_a, the same body and task
# numbering (results/dynedge38_a2/TASK); collect38.sh takes the parts as sources.
# dynedge38_a (FILED 2026-12-03 22:45 UTC by research, built by helper dyn38; part a of 3: the 15 SCALAR kernels of research/data/dynsil/k38.txt x
# placer seeds 1-4; part b = dynedge38_b.sh, the 21 memory kernels; part c = dynedge38_c.sh, digitdiv and digitsum).
# WHAT IT MEASURES (PROGRAM 2026-12-03 20:30, "the Dynamatic comparison"): Dynamatic's GLS edge on each kernel of the
# v16 headline's 38 -- the shortest clock period at which every call of the kernel's call set is right, in the same
# back-annotated GLS our routes are judged in (prjxray delays, the measured band: LUT / routing 0.2305, CARRY4 0.365,
# MUXF7/F8 0.32, slice FF 0.40, RAMB18 0.30; the netlist decoded from the bitstream, fasm_equiv EQUIVALENT,
# ANNOTATE_DONE with 0 SDF warnings, the name-sanitize step and its delay gate) -- and, on the same route, dyn_sta.py's
# period at that band and at the headline's column method (dyn_corner.sh `meas`), nextpnr's own period.
# METHOD (research/tools/dyn38/, README research/data/dynsil/k38/README.md): research/data/dynsil/README.md's pipeline
# generalized. Per task = one (kernel, seed): build38.sh from Dynamatic's export STAGED at $SHARED/dyn38/front/K/ (made
# locally by research/tools/dyn38/front.sh with dynamatic-opt, hw.mlir md5 = the headline's record, dyn_vsim.py clean;
# checked here against research/data/dynsil/k38/front_manifest.sha256 before use), exp38.py (the calls = the suite's
# vectors for K, dyn_all.sh's choice; results and arrays from the kernel's C, cycles from dynamatic_est.py, which
# dyn_vsim.py matched call for call), wrap38.py (dynsil_wrap.py's functional wrapper; memories as RAMB18 pairs in
# bd_mem's configuration), zero-delay RTL of wrapper + export + host judged first (must PASS), yosys / nextpnr-xilinx
# --ignore-loops --freq 250 --timing-allow-fail --seed S (dyn_route.sh's flags), fasm_audit, bitstream; gls38.sh
# (gls_build.sh + the memory backdoor); edge38.sh: edge.sh's grid (STA x {1.5 .. 1.0, 0.98 .. 0.60, 0.55, 0.50},
# META_SEED 0) run JOBS periods at a time from the top and stopped after the first batch with a failure, then edge.sh's
# 25 ps refinement loop at META_SEED 0-2 (EDGE passed at all three, every tested period above it passed; FIRST_FAIL
# <= 25 ps below), skipping a step's later META_SEEDs once it has failed -- the same EDGE / FIRST_FAIL as edge.sh
# (edge38.sh's header; research/tools/dyn38/edge38_eqtest.py: 0 of 60000 random pass maps differ, the earlier
# draft's loop differed on 14016 of 20000);
# negative controls on every task: 0.5 x STA must FAIL and judge38.py --flip on EDGE's run must fail exactly that call.
# Status CONTROL-FAILED if either control does not.
# PREDICTION (written 2026-12-03 21:10 UTC, before any local run of this pipeline had finished): edge / STA(GLS band)
#   scalar loop kernels 0.70-0.90, mean ~0.80 (collatz 0.77, xorshift 0.805 measured: STA's critical path starts at a
#   TEHB full flag that never fills with the output always ready; on-merges places such buffers in every loop);
#   kernels with the 35-cycle divider or 4-cycle multipliers (digitdiv, digitsum, iterative_division, horner, ipow, ...)
#   in the same range; memory kernels (part b) 0.80-0.95 (the RAMB18 read path is exercised on every load, so less of
#   STA's bound is false); geomean over the 38 of the per-kernel mean 0.83 (0.75-0.90); no route with edge > 1.02 x STA;
#   every negative control fails as it must. Model caveats in the README (one band, no scatter, no jitter).
# HOW THE RESULTS ARE READ: research/tools/dyn38/collect38.sh origin/claude/cluster:results/dynedge38_a \
#   origin/claude/cluster:results/dynedge38_b origin/claude/cluster:results/dynedge38_c > dynedge38.tsv
#   (kernel, seed, status, sta_ps, edge_ps, first_fail_ps,
#   ratio, cycles, nextpnr_ps, sta_dyncorner_ps, negctl, flipctl, runs, sim_wall_s; per-kernel mean / range on stderr).
#   Dynamatic's figure for the headline = the kernel's mean GLS edge x the estimator's cycles per iteration (or per
#   call), against ours at our GLS edge (research/data/ouredge/'s method), both at the measured band.
# TIME (estimated 2026-12-03 from the local runs, on a node loaded ~2x): a task = build38 + gls38 (1-2 min; 3.5 for
#   digitdiv / digitsum) + ~14 sequential sweep batches of JOBS GLS runs (11-14 on the three local proofs replayed at
#   JOBS=4; p90 21 on random pass maps with 30-150 ps META noise). A GLS run costs ~2-4e-5 s x cycles x LUTs: collatz 17 s,
#   mul_example 25 s, iterative_sqrt 29 s, sumi3_mem 282 s, digitdiv 722 s. Part a: longest collatz64 ~21 min, 60 tasks
#   ~29 core-h; part b: longest sumi3_mem ~71 min, 84 tasks ~100 core-h; part c: ~170 min per task, 8 tasks ~90 core-h.
#   Total ~220 core-h (~450 with every run 1.5 x slower and 21 batches). time = ~3 x the longest: 90 / 240 / 540.
# LOCAL PROOF through these files (seed 1, $TC nextpnr 6e5d224472232d5d, toolchain.sh ok): collatz EDGE 7455 / STA 10323 = 0.722
#   (same FASM 7bc070d2 and SDF d69c1436 as dynsil), iterative_sqrt 10915 / 13486 = 0.809, mul_example 4945 / 5293 = 0.934;
#   both negative controls failed as required on all three. Farm results must report the same nextpnr.
set -uo pipefail
# (2026-12-05) the GLS code dynedge38_c ran (8acc13adfc): flow v19 will change cells/gls (glsfast, gsplit), checked exact on OUR
# benches only. A part submitted after that lands fails here at once instead of mixing two GLS versions in one column.
[ "$(git rev-parse HEAD:cells/gls)" = 509229e060058417fcd0e720ebab87cd9bd599b7 ] && [ "$(git rev-parse HEAD:research/tools/dyn38)" = 931a6cd90692866b4d36fc1dc87ac31b0b688b50 ] \
  || { echo "status=FLOW-FAILED task=$TASK (cells/gls or research/tools/dyn38 is not dynedge38_c's 8acc13adfc)" > "$OUT/result.txt"; exit 0; }
NAME=dynedge38_a2; CLASS='^scalar$'
mapfile -t KS < <(grep -v '^#' research/data/dynsil/k38.txt | awk -v c="$CLASS" '$2 ~ c {print $1}')
i=$(( (TASK - 1) / 4 )); S=$(( (TASK - 1) % 4 + 1 )); K=${KS[$i]:-}
[ -n "$K" ] || { echo "status=FLOW-FAILED task=$TASK (no kernel: ${#KS[@]} in class $CLASS)" > "$OUT/result.txt"; exit 0; }
echo "$NAME task $TASK: kernel $K seed $S" > "$OUT/task.txt"
FR=$SHARED/dyn38/front
grep " \./$K/" research/data/dynsil/k38/front_manifest.sha256 > "$RUNS/manifest_$K.sha256"
( cd "$FR" && sha256sum -c --quiet "$RUNS/manifest_$K.sha256" ) > "$OUT/manifest.txt" 2>&1 \
  || { echo "status=FLOW-FAILED kernel=$K seed=$S (staged export at \$SHARED/dyn38/front/$K differs from the manifest)" > "$OUT/result.txt"; exit 0; }
cells/verify/toolchain.sh > "$OUT/toolchain.txt" 2>&1 \
  || { echo "status=FLOW-FAILED kernel=$K seed=$S (cells/verify/toolchain.sh)" > "$OUT/result.txt"; exit 0; }
export DYN38_J=${JOBS:-4}
research/tools/dyn38/run38.sh "$K" "$S" "$FR" "$RUNS/dyn38" > "$OUT/summary.txt" 2>&1
W=$RUNS/dyn38/${K}_s$S
cp "$W/result.txt" "$W/phases.txt" "$W/toolchain.txt" "$W/exp.log" "$OUT/" 2>/dev/null
cp "$W/rtl/judge.txt" "$OUT/rtl_judge.txt" 2>/dev/null
cp "$W/route/route.txt" "$W/route/fasm_audit.log" "$OUT/" 2>/dev/null
cp "$W/gls/provenance.txt" "$OUT/gls_provenance.txt" 2>/dev/null
cp "$W/edge/edge.txt" "$W/edge/sta.txt" "$W/edge/flip.judge" "$W/edge/sweep/sweep_sorted.tsv" "$OUT/" 2>/dev/null
tail -5 "$W/build.log" "$W/gls.log" "$W/edge.log" > "$OUT/tails.txt" 2>/dev/null
[ -f "$OUT/result.txt" ] || echo "status=FLOW-FAILED kernel=$K seed=$S (run38.sh left no result)" > "$OUT/result.txt"
exit 0
