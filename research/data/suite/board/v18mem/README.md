# v18mem: BOARD-QUEUE item 66 -- the memory-port fix (4051a2b05b) on silicon

32 board_rebuild.sh specs: every memory kernel of research/data/hostsplit/fx_changed.txt at seed 1 from flow v18's farm
parts suite13t_s5a_v18_1a / _1b, and sobel at seed 3 (suite13t_s5a_v18_3b_r1; sobel s1 has no v18 route). All PASSED
4 / 4 m50 draws rule-CLEAN, EQUIVALENT, ffmux-clean on nextpnr a18 (8eb763d9512916cd).
Made by `research/tools/suite/mk_board_specs.py research/data/suite/board/v18mem <part results> --all --inplace
--stagefix --part-env research/cluster/requests/suite13t_s5a_v18_1a.sh --cache research/data/autorw/cache_v11.tsv`, kept
to fx_changed.txt's kernels. while_loop_3_s1: MLIR=while_loop_3_rolled.mlir (the fixture v18 ran on; v20 changed it).
Each rebuilt at bc6ae9838d on npnr_a18 with board_rebuild.sh (BQ_FASM_REPORT=1) to its farm SDF, 32 of 32; FASM filled
with `mk_board_specs.py --fill`. Dry run (board_suite.sh BQ_MOCK=1 BQ_SKIP_REBUILD=1): 32 of 32 PASS, 127 calls;
MOCK_CORRUPT=1 on sobel_s3 + spmv_s1: 0 of 2. The same seed-1 routes (and the other 30 kernels') are in ../v18s1.
