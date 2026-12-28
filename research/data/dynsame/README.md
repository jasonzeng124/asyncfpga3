# Dynamatic on the same input as ours (flow v19 / v20's unrolled and predicated fixtures)

**Why.** PROGRAM 2026-12-04 16:00 item 3 and 2026-12-03 20:30: a frontend change that Dynamatic could take as well is compared
with Dynamatic built from the same rewritten input (or both without it), and the table says which. Flow v19 (counted-loop
unrolling x2, bdc/frontend.sh step 4d) and v20 (the predicated form x4, step 4e, + step 9's const_split where it fired)
changed the frontend fixture of 16 of the headline's 38 kernels (k16.txt; every other headline kernel's
handshake_transformed.mlir is unchanged since 0b57fd3642^). The headline's Dynamatic edges (dynedge38_a* / b* / c) are on
the rolled input; this is the second column.

**Staging (local, 2026-12-05 23:5x UTC):** research/tools/dynsame/front_same.sh = research/tools/dyn38/front.sh without the
hw.mlir record check (it cannot match a changed input; the md5 is written to K/hw_mlir_md5.txt instead), run from this tree
with build/frontend = cloud/fixtures/frontend (flow v20's fixtures; cmp-checked for the 16) and DYN=$HOME/dynamatic. All 16
ok, dyn_vsim.py 0 calls differ (front_v20.txt). Staged at $SHARED/dyn38/front_v20/K; front_v20_manifest.sha256 covers every
file there.

**Dynamatic's cycles per call set, same input / rolled** (estimator sum_cycles over the call set; rolled = $SHARED/dyn38/front):
collatz 0.269, collatz64 0.258, sqrtsub 0.300, iterative_division 0.294, while_loop_3 0.340, xorshift 0.536, countloop 0.593,
fold64 0.593, quadrec 0.590, twoloops 0.603, varshift 0.600, lfsrfind 0.756, ipow 0.859, horner 0.916, branchloop 0.945,
iterative_sqrt 1.000. Its clock (the GLS edge) rises as steps chain in its one stage; the edge search measures by how much.

**The farm part:** research/cluster/requests/dynedge38_v20s.sh (64 tasks): the rolled column's pipeline at 8acc13adfc (a
worktree in the task; cells/gls and research/tools/dyn38 tree ids checked), only the staged export differs. Prediction in its
header.
