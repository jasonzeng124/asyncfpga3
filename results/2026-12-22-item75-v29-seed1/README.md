# Item 75: the v29 candidate's 35 seed-1 routes on silicon, 2026-12-22 08:15 - 18:19 UTC: 35 of 35 PASS, 277 of 277 calls

BOARD-QUEUE item 75 (run tree 3d9e578be3, a18 nextpnr with the sizer, `TC=$HOME/dev2/proj/afpga-npnr/tc/x34`), `research/data/suite/board/v29`.
The exact sequence is `stage75.sh` (with `common_n.sh`): toolchain check, ring route, `board_suite.sh`, ring route. It ran beside items 74 and 73b (own lanes via `BQ_RUNS`).

## Verdict
`board_suite: 35 of 35 kernels PASS`, **277 of 277 calls** (`board_suite.log`; `kernels/K_s1/{rebuild,board,judge,exp,memexp}.txt`).
`cells/verify/toolchain.sh` with the x34 tree: sha256 21819bff7136bf7c, fingerprints ok (`toolchain.txt`).
All 35 rebuilds printed `OK` at their spec's sdf and trimmed fasm md5; every `oracle.err` is empty. No FAIL, HANG or NOT RUN.

## Against the prediction (35 of 35 PASS, 277 of 277 calls): as predicted
NOT computed here: per call time against the routed GLS (predicted 0.93-0.98), and the board's latency sum v29 / v28 per kernel against the GLS's (predicted within 0.05). Research can do both from `kernels/*/board.log` here and in item 73's folder.

## Ring ratio (August ring route, `RO_FORCE=1`)
Before: **0.9253** (`ring-before/`), after: **0.9247** (`ring-after/`).
