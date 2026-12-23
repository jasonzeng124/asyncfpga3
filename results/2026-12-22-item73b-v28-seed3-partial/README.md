# Item 73b, seed 3: flow v28's seed-3 routes on silicon, 2026-12-22 18:59 - 2026-12-23 00:15 UTC: PARTIAL, 21 of 38 kernels PASS, the rest not run

BOARD-QUEUE item 73b, run tree 9e62c53afa, a18 nextpnr with the sizer (x34), `research/data/suite/board/v28/*_s3.spec`.

**Stopped on purpose:** the queue of 2026-12-23 00:10 UTC marked 73b seeds 3 and 4 superseded (flow v29 replaced v28's routes). Seed 4 was not run.

## Verdict
21 kernels PASS, 213 of 213 calls (`kernels/`, `board_suite_v28s3.log`). The other 17: NOT RUN (the one rebuilding at the stop has no verdict). No FAIL or HANG. Every included rebuild printed `OK` at its spec's md5s.
The item's prediction (38 of 38) is not decided for this seed. Per call time against the farm GLS was NOT computed.

## Ring ratio (August ring route, `RO_FORCE=1`)
**0.9253** before, **0.9253** after.
