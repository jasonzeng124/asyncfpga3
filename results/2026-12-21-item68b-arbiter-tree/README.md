# Item 68b: the arbiter tree on silicon, 2026-12-20 20:45 UTC - 12-21 12:46 UTC: 32 of 32 PASS, 132 of 132 calls

BOARD-QUEUE item 68b (run tree 4314124f89, a18 nextpnr with the sizer, `TC=$HOME/dev2/proj/afpga-npnr/tc/x34`), 8 kernels x seeds 1-4.
An earlier attempt (12-07) was killed by a host reboot with no verdict; this is a clean re-run from scratch, and nothing of the
first attempt is used. A second restart at 15:42 EST on 12-20 also cost a restart (the run here is the one after it).
Run beside item 68a (separate tree and lanes; the board lock serialised the measurements). The exact sequence is `stage68b.sh`:

    TC=<x34> cells/verify/toolchain.sh
    TC=<x34> BQ_OUT=$HOME/runs/bq_tree research/tools/suite/board_suite.sh research/data/suite/board/tree $(ls research/data/suite/board/tree/*.spec | xargs -n1 basename | sed 's/\.spec$//')

## Verdict
`board_suite: 32 of 32 kernels PASS`, exit 0, **132 of 132 calls** (`board_suite.log`; `kernels/K/{rebuild,board,judge,exp,memexp}.txt`).
`cells/verify/toolchain.sh` with the x34 tree: sha256 21819bff7136bf7c, every fingerprint ok (`toolchain.txt`).
Every rebuild printed `OK` at its spec's sdf and trimmed fasm md5, so each is the route the farm judged. Every `oracle.err` is empty.

## Against the prediction (32 of 32 PASS, 132 of 132 calls): exactly that
This is the first silicon result for the arbiter tree: no counterexample.

## Ring ratio (August ring route, `RO_FORCE=1`)
0.9240 before (`ring-before/`), **0.9244** after (`ring-after/`).

## Notes
- Wall time about 16 h; the host also ran item 68a's rebuilds, so the rebuilds (not the calls) set the pace.
