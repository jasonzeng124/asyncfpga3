# v18s1: flow v18's seed-1 routes of all 61 kernels as board_rebuild.sh specs (in place)

Made 2026-12-05 by `research/tools/suite/mk_board_specs.py research/data/suite/board/v18s1 <farm results of
suite13t_s5a_v18_1a, _1b, _1b_r1> --all --inplace --stagefix --part-env research/cluster/requests/suite13t_s5a_v18_1a.sh
--cache research/data/autorw/cache_v11.tsv` (a later part supersedes an earlier one for the same seed). Every route
PASSED 4 / 4 m50 draws rule-CLEAN, bits EQUIVALENT, ffmux-clean, on nextpnr a18 (8eb763d9512916cd), after bdc/mem.py's
memory-port fix (4051a2b05b). INPLACE=1: board_rebuild.sh synthesises from the iteration's start_I.vh and runs nextpnr's
sizer (research/tools/inplace/size_step.sh), as auto_size.sh's build() does; it needs a sizer nextpnr ($TC with
NEXTPNR_SIZER_DIR: a18, or the desktop's tc/x34 from the same source).

MLIR: 11 kernels whose cloud/fixtures/frontend handshake_transformed.mlir flow v19 (counted-loop unrolling) or v20 (the
predicated form) changed, and which had no proved-rewrite MLIR, rebuild from the fixture v18 ran on:
research/data/suite/board/fixtures_pre_v19/K.mlir (`git show 0b57fd3642^:cloud/fixtures/frontend/K/comp/
handshake_transformed.mlir`): branchloop fold64 gcd ipow isprime iterative_division iterative_sqrt lfsrfind nest3 sqrtsub
while_loop_3. The others carry their autorw MLIR (rw=PASS) or none (MLIR=-, the fixture unchanged since v18).

FASM: filled 2026-12-05 with `mk_board_specs.py --fill` from rebuilds that matched the SDF: 57 from lutval_61's first
filing (each task's board_rebuild.sh matched the sdf, then refused the 00000000 placeholder -- which also stopped every
task before its GLS: glsval.sh needs a filled spec, as the board does), video_filter from ../v18mem, nest3 from a local
rebuild. 33 kernels were rebuilt both here (bc6ae9838d, npnr_a18) and on the farm: the same trimmed fasm on all 33.
The 31 memory kernels' specs are also in ../v18mem.
