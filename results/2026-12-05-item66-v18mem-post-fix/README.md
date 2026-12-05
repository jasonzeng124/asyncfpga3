# Item 66: the memory-port fix on silicon, 2026-12-05 11:37-19:28 UTC: 32 of 32 PASS, 127 of 127 calls

BOARD-QUEUE item 66 (claude/research 0fedae16b5 queue, run tree 7fcc81ea05): flow v18's 32 post-fix memory routes
(31 kernels at seed 1, sobel at seed 3), one unattended run on the a18 nextpnr (`TC=~/dev2/proj/afpga-npnr/tc/x34`), commands
as written there (`XRAY_DB` set, from the repo root; `stage66.sh` is the exact sequence, `stage66.log` its output):

    TC=<x34> cells/verify/toolchain.sh
    TC=<x34> BQ_OUT=$HOME/runs/bq_v18mem research/tools/suite/board_suite.sh research/data/suite/board/v18mem

## Verdict
`board_suite: 32 of 32 kernels PASS`, exit 0, 127 of 127 calls (`board_suite.log`; `kernels/K/{rebuild,board.log,judge,exp,memexp}.txt`).
The owner's examples: test_memory_1_s1 PASS 6/6, test_memory_2_s1 PASS 7/7, spmv_s1 PASS 4/4; sobel_s3 PASS 3/3.
`cells/verify/toolchain.sh` with the x34 tree: sha256 21819bff7136bf7c, all ten fingerprint lines ok, exit 0.
All 32 rebuilds printed `OK` at their spec's sdf and trimmed fasm md5, so each is the route the farm judged. Every
`oracle.err` is empty.

## Against the prediction (written 2026-12-05 before any run): 32 of 32 PASS, 127 of 127 calls -- exactly that
No silicon counterexample to the memory port as fixed, nor to v18's in-place routes (the first on silicon of flow v18's
sizing inside nextpnr, and of nextpnr a18).

## Ring ratio (August ring route, `RO_FORCE=1`)
0.9244 before (11:35), 0.9238 after (19:28).

## Notes
- The I2 rerun before it used a tree at cf306a4941; this session used a tree at 7fcc81ea05 with `build/frontend` copied from
  that checkout's `cloud/fixtures/frontend`, as the item says. No build logs for the lanes are included beyond what the suite
  wrote to `kernels/K/` (`rebuild.txt` names each lane).
- Total run 7 h 53 m including both ring runs, against the item's ~4-5 h; the desktop load was 7.9 at the start (the rebuilds are the slow part).
