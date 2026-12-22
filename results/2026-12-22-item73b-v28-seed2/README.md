# Item 73b, seed 2: flow v28's seed-2 routes on silicon, 2026-12-22 08:53 - 18:59 UTC: 38 of 38 PASS, 314 of 314 calls (in two sessions)

BOARD-QUEUE item 73b (run tree 9e62c53afa, a18 nextpnr with the sizer, `TC=$HOME/dev2/proj/afpga-npnr/tc/x34`), `research/data/suite/board/v28/*_s2.spec`.

**This run was interrupted.** The desktop restarted at 13:28 EST (18:28 UTC) while the first session was on its last kernel, `xorshift_s2`.
- Part 1 (`board_suite_part1.log`, `stage73b.sh`): 37 kernels PASS; it never reached its summary line.
- Part 2 (`board_suite_part2.log`, `stage73b_resume.sh`): `xorshift_s2` alone, same tree and toolchain, `board_suite: 1 of 1 kernels PASS`.
So there is no single `38 of 38` line; the 38 per-kernel verdicts are the judge's own.

## Verdict
38 of 38 kernels PASS, 314 of 314 calls (`kernels/K_s2/{rebuild,board,judge,exp,memexp}.txt`). All 38 rebuilds printed `OK` at their spec's sdf and trimmed fasm md5; every `oracle.err` is empty. No FAIL, HANG or NOT RUN.
`cells/verify/toolchain.sh` with the x34 tree: `toolchain.txt`.

## Against the prediction (38 of 38 PASS, 314 calls for this seed): as predicted
Per call time against the farm GLS was NOT computed here.

## Ring ratio (August ring route, `RO_FORCE=1`)
Part 1: **0.9253** before; no ring after (the restart). Part 2: **0.9247** before, **0.9253** after.
