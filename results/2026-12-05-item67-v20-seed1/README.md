# Item 67, seed 1: flow v20 on silicon, 2026-12-05 23:07 - 12-06 16:30 UTC: 62 of 62 PASS, 527 of 527 calls

BOARD-QUEUE item 67 (research queue 8624d11e1a, run tree 663de931cf): flow v20's whole suite, 62 kernels x seeds 1-4, one
unattended `board_suite.sh` run per seed on the a18 nextpnr with the sizer (`TC=~/dev2/proj/afpga-npnr/tc/x34`). This folder is
seed 1; seeds 2-4 follow in their own folders. Commands as written there (`XRAY_DB` set, from the repo root; `stage67.sh` is the
exact sequence for all four seeds, `stage67_so_far.log` its output up to the start of seed 2):

    TC=<x34> cells/verify/toolchain.sh
    S=1; TC=<x34> BQ_OUT=$HOME/runs/bq_v20s1 research/tools/suite/board_suite.sh research/data/suite/board/v20 $(ls research/data/suite/board/v20/*_s1.spec | xargs -n1 basename | sed 's/\.spec$//')

## Verdict
`board_suite: 62 of 62 kernels PASS`, exit 0, **527 of 527 calls** (`board_suite.log`; `kernels/K/{rebuild,board.log,judge,exp,memexp}.txt`).
`cells/verify/toolchain.sh` with the x34 tree: sha256 21819bff7136bf7c, all ten fingerprint lines ok, exit 0 (`toolchain.txt`).
All 62 rebuilds printed `OK` at their spec's sdf and trimmed fasm md5, so each is the route the farm judged. Every
`oracle.err` is empty. The unrolled kernels (brhash, countloop, fold64, horner, iterative_sqrt, lfsrfind, nest3, nested, quadrec,
twoloops, varshift, xorshift) and the predicated ones (gcd, isprime, collatz64, collatz, iterative_division, sqrtsub, ipow,
branchloop, while_loop_3) all PASS at this seed: no silicon counterexample to either transform so far.

## Against the prediction (written 2026-12-05 before any run): 62 of 62 PASS, 527 of 527 calls -- exactly that

## Ring ratio (August ring route, `RO_FORCE=1`)
0.9239 before the session (23:04 UTC), 0.9241 after seed 1 (16:30 UTC).

## Notes
- 31 of seed 1's routes are item 66's, byte for byte (same sdf and fasm), so they are a repeat of item 66 at another operating
  point; this folder does not compare their latencies with item 66's.
- This run took 17 h 23 m for 62 in-place rebuilds, longer than the item's ~15 h.
