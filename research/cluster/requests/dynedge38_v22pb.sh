#!/bin/bash
#CLUSTER array=1-5 cores=4 mem=16G time=360
# dynedge38_v22pb (FILED 2026-12-07 by research): Dynamatic's GLS edge on the SAME input as ours for image_resize (flow v22's
# unrolled in-place form), placer seeds 1-4 (tasks 1-4), with the stores on the RAM's port B; task 5 checks the GLS version.
# Why: dynedge38_v22s could not give this column. research/tools/dyn38/wrap38.py put Dynamatic's load and store ports on ONE
# RAMB18 port, and v22's image_resize has cycles with a load and a store on one memref (RTL judge COLLISION, 450 / 900
# elements wrong, all 4 seeds), so the v22 row used Dynamatic's rolled column for image_resize.
# METHOD: run38.sh as dynedge38_v22s ran it (the staged export $SHARED/dyn38/front_v22/K checked against its manifest), with
# WRAP38_PORTB=1 (wrap38.py: loads on port A, stores on port B in cells/rtl/optin/bd_mem2p.v's TDP x18 configuration;
# host38.py's zero-delay RAM model writes from port B). Unset, both files' output is byte for byte as before (wrap38.py
# checked on image_resize, fill, fir, vector_rescale), so no published column changes. COLLISION now means a load and a
# store to the SAME word in one cycle. It runs at THIS checkout, not in dynedge38_v22s's worktree at 8acc13adfc:
# 8acc13adfc's cells/gls has no port B (prims.v "port B disabled", fasm2net.py refuses READ_WIDTH_B_18); port B came with
# the two-port memory work after it. **Task 5 = fill s1 WITHOUT port B at this checkout**, the same task as dynedge38_v22s
# task 1 (at 8acc13adfc): if its edge sweep (sweep_sorted.tsv) is byte-identical to that one's, this GLS version gives the
# Dynamatic harness the same answers, and the column stays one pipeline; if not, the image_resize tasks are reported
# with the difference and not used.
# Not like for like with the other store kernels' Dynamatic rows: those keep the shared port, whose address mux / EN OR
# is one LUT on Dynamatic's store and load paths (wrap38.py's header). This column has no such LUT.
# PREDICTION (written 2026-12-07 06:2x UTC, before any run): tasks 1-4 EDGE, RTL judge with no COLLISION, both negative
# controls as required. Dynamatic's call time at its GLS edge, same input / rolled (dyn.tsv: 5680-6165 ps x 3666 cycles):
# 0.80 (0.70-0.92) -- cycles 2706 / 3666 = 0.74 (front_v22.txt), the edge up 0-15 % (the unrolled copies chain into its
# stages; the dropped address mux gives a little back). Our v22 image_resize at about 21.3 us (v21bk's -45.9 % on v20's
# edge 39366 ns; ouredge38_v22 measures it) would then be about 1.2x Dynamatic (1.1-1.4), not the 0.98x the rolled
# column gives. Task 5: sweep_sorted.tsv identical to dynedge38_v22s task 1's (edge 9605 ps, 66 runs).
# LOCAL CHECK before filing (this file, a worktree at 32761eff7b + these wrap38.py / host38.py, JOBS=4, 2026-12-07 06:3x UTC,
#   after the prediction above): task 5 (fill s1, no port B, at HEAD's GLS): EDGE 9605 ps, first fail 9580, 66 runs, STA and
#   nextpnr period as dynedge38_v22s task 1, and sweep_sorted.tsv identical to that task's in every column but the wall
#   seconds (66 / 66 rows). Task 1 (image_resize s1, port B): RTL judge 2 / 2 right, no COLLISION; EDGE 6315 ps (first fail
#   6290) x 2706 cycles, negctl FAIL, flip ok, ANNOTATE_DONE with 0 SDF warnings; same input / rolled (6025 ps x 3666) =
#   0.774. A first try had port B's enable driven by storeEn: fasm2net.py refuses that ("port B is on but its enable is
#   drv, not a constant 1"), so ENBWREN is tied to 1 as in bd_mem2p.v and WEBWE alone gates the write.
# HOW THE RESULTS ARE READ: research/tools/dyn38/collect38.sh origin/claude/cluster:results/dynedge38_v22pb > dynedge38_v22pb.tsv
set -uo pipefail
NAME=dynedge38_v22pb
if [ "$TASK" -le 4 ]; then K=image_resize; S=$TASK; export WRAP38_PORTB=1; else K=fill; S=1; unset WRAP38_PORTB; fi
echo "$NAME task $TASK: kernel $K seed $S WRAP38_PORTB=${WRAP38_PORTB:-unset}" > "$OUT/task.txt"
FR=$SHARED/dyn38/front_v22
grep " \./$K/" research/data/dynsame/front_v22_manifest.sha256 > "$RUNS/manifest_$K.sha256"
( cd "$FR" && sha256sum -c --quiet "$RUNS/manifest_$K.sha256" ) > "$OUT/manifest.txt" 2>&1 \
  || { echo "status=FLOW-FAILED kernel=$K seed=$S (staged export at \$SHARED/dyn38/front_v22/$K differs from the manifest)" > "$OUT/result.txt"; exit 0; }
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
