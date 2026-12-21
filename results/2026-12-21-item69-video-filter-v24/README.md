# Item 69: flow v24's video_filter on silicon, 2026-12-21 13:16 - 20:42 UTC: 4 of 4 PASS, 4 of 4 calls

BOARD-QUEUE item 69 (run tree 0f8e12ddef, a18 nextpnr with the sizer, `TC=$HOME/dev2/proj/afpga-npnr/tc/x34`), video_filter seeds 1-4,
with `BQ_RUNS` pointing at its own lane folder because item 68a was running beside it. The exact sequence is `stage69.sh`:

    TC=<x34> cells/verify/toolchain.sh
    TC=<x34> BQ_OUT=$HOME/runs/bq_v24 research/tools/suite/board_suite.sh research/data/suite/board/v24 video_filter_s1 video_filter_s2 video_filter_s3 video_filter_s4

## Verdict
`board_suite: 4 of 4 kernels PASS`, exit 0, **4 of 4 calls** (`board_suite.log`; `kernels/K/{rebuild,board,judge,exp,memexp}.txt`).
`cells/verify/toolchain.sh` with the x34 tree: sha256 21819bff7136bf7c, every fingerprint ok (`toolchain.txt`).
All four rebuilds printed `OK` at their spec's sdf and trimmed fasm md5 (sdf a61b0305 / 871394de / 95a17bcd / 2e5cd71c), so each is
the route the farm judged. Every `oracle.err` is empty.

## Against the prediction (4 of 4 PASS, 4 of 4 calls): exactly that
This is the first silicon result for a loop-carried store token across controllers (BDC_STORE_LOOPTOKEN_MC=1): no counterexample.
The second part of the prediction, per call 0.93-0.98 x the farm GLS, was NOT computed here: the board logs hold the raw runs but I did not
run the board-against-GLS comparison script. Research can do it from `kernels/*/board.log`.

## Ring ratio (August ring route, `RO_FORCE=1`)
0.9246 before (`ring-before/`), **0.9248** after (`ring-after/`).

## Notes
- The run took about 7.4 h, mostly the four in-place rebuilds (routes of 1-3 h each on a loaded host, item 68a rebuilding beside it); the board lock serialised the measurements.
