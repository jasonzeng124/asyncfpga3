# Item 73: flow v28's 38 seed-1 routes on silicon, 2026-12-21 20:44 - 12-22 07:36 UTC: 38 of 38 PASS, 314 of 314 calls

BOARD-QUEUE item 73 (run tree e8e561fb7b, a18 nextpnr with the sizer, `TC=$HOME/dev2/proj/afpga-npnr/tc/x34`), one unattended run of the 38 `*_s1.spec`
in `research/data/suite/board/v28` (the split C-element `bd_c2n_split` on every link; dot2, memsum and xorshift on searched routes).
The exact sequence is `stage73.sh` (with `common_k.sh`): toolchain check, ring route, `board_suite.sh` on the 38 specs, ring route. It ran beside item 68a (own lanes via `BQ_RUNS`), so the rebuilds were slower than the queue's estimate.

## Verdict
`board_suite: 38 of 38 kernels PASS`, **314 of 314 calls** (`board_suite.log`; `kernels/K_s1/{rebuild,board,judge,exp,memexp}.txt`).
`cells/verify/toolchain.sh` with the x34 tree: sha256 21819bff7136bf7c, every fingerprint ok (`toolchain.txt`).
All 38 rebuilds printed `OK` at their spec's sdf and trimmed fasm md5 (none "NOT the route judged"); every `oracle.err` is empty. No FAIL, HANG or NOT RUN.

## Against the prediction (38 of 38 PASS, 314 of 314 calls): exactly that
This is the first silicon result for the split C-element's hold half (`bd_c2n_split`, one fractured LUT6_2) and for the three searched routes (dot2, memsum, xorshift): no counterexample.
The per-call time against the farm GLS (predicted 0.93-0.98) was NOT computed here; research can do it from `kernels/*/board.log`.

## Ring ratio (August ring route, `RO_FORCE=1`)
Before: **0.9248** (`ring-before/`), after: **0.9250** (`ring-after/`).
