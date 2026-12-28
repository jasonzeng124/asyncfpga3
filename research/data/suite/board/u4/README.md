# u4: the x4 routes of the kernels the x4 criterion selects, as board_rebuild.sh specs (4 kernels x seeds 5-8)

The routes are suite13t_s5a_v24u4r's x4 arm, tasks 1-16 (countloop, xorshift, twoloops, quadrec x seeds 5-8). Every one
PASSED 4 / 4 m50 draws rule-CLEAN, bits EQUIVALENT, ffmux-clean on nextpnr a18 (8eb763d9512916cd), sized in place.
The criterion and its replication are in research/data/unroll4/README.md (RESULT). These routes are on seeds 5-8, not 1-4:
seeds 5-8 are the only x4 routes at flow v24, and a new seed set is as good a sample as the old one.

Made with `mk_board_specs.py OUT PART --all --inplace --stagefix --part-env ENV` (PART = tasks 1-16 only; ENV = the
request's two export lines, the second `export BDC_STORE_LOOPTOKEN_MC=1`). Then **MLIR=research/data/unroll4/fixtures/K.mlir
was written into each spec by hand**: the routes were built from the x4 fixture copied over build/frontend/K (the result
line's rw=none(memo@unroll4)), which mk_board_specs.py reads as "no override" (MLIR=-). board_rebuild.sh hands MLIR to
lane2.sh as MLIR_OVERRIDE, which copies it over the build worktree's build/frontend/K: the same bytes the farm built from.
The sdf check is what says it did.

FASM: countloop_s5 2c6563cb, from a local rebuild at e1ee8fe87c (board_rebuild OK -- sdf 6a953394, the farm's; 2026-12-08 05:5x UTC). 14 more from ouredge38_u4's own rebuilds (BQ_FASM_REPORT=1; each board_rebuild OK at the spec's sdf, read from the
farm's out dir 2026-12-08 09:4x UTC; each sdf checked against its spec before filling). countloop_s6 stays 00000000
until its edge task reported it; it did (ouredge38_u4 task 2: OK at sdf 292a1200, trimmed fasm face216f). 16 / 16 filled.
