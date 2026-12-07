# Item 67, seed 2: flow v20 on silicon, 2026-12-06 16:33 - 12-07 20:45 UTC: 62 of 62 PASS, 527 of 527 calls

BOARD-QUEUE item 67 (run tree 663de931cf, a18 nextpnr with the sizer, `TC=~/dev2/proj/afpga-npnr/tc/x34`), seed 2 of four. Same
commands as seed 1 (`results/2026-12-05-item67-v20-seed1`; `stage67.sh` is the exact sequence, `stage67_so_far.log` its output
up to the start of seed 3):

    TC=<x34> cells/verify/toolchain.sh
    S=2; TC=<x34> BQ_OUT=$HOME/runs/bq_v20s2 research/tools/suite/board_suite.sh research/data/suite/board/v20 $(ls research/data/suite/board/v20/*_s2.spec | xargs -n1 basename | sed 's/\.spec$//')

## Verdict
`board_suite: 62 of 62 kernels PASS`, exit 0, **527 of 527 calls** (`board_suite.log`; `kernels/K/{rebuild,board.log,judge,exp,memexp}.txt`).
`cells/verify/toolchain.sh` with the x34 tree: sha256 21819bff7136bf7c, all ten fingerprint lines ok (`toolchain.txt`).
All 62 rebuilds printed `OK` at their spec's sdf and trimmed fasm md5, so each is the route the farm judged. Every `oracle.err` is empty.

## Against the prediction (62 of 62 PASS, 527 of 527 calls): exactly that

## Ring ratio (August ring route, `RO_FORCE=1`)
0.9241 after seed 1 (the starting point of this run), **0.9246** after seed 2 (`ring-s2_after/`).

## Notes
- The run took 28 h 12 m, against 17 h 23 m for seed 1: from 05:59 UTC on 12-07 the desktop also ran item 68b's and 68a's
  rebuilds, and the board lock serialised the measurements. The rebuilds are what slowed; the calls do not depend on the host.
- The ring after seed 2 was measured while 68a and 68b were also using the board; the board lock serialises them, so
  the ring ran alone on the board.
