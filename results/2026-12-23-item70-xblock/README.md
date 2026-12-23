# Item 70: the cross-block memory-order token on silicon, 2026-12-23 00:26 - 06:15 UTC: 60 of 60 PASS, 228 of 228 calls

BOARD-QUEUE item 70, tree 17bcc39a35, a18 nextpnr with the sizer (x34), `research/data/suite/board/xblock` (15 Dynamatic tests x 4 seeds).
Run in two halves side by side, as the item allows: seeds 1-2 (`board_suite_xblock_a.log`) and seeds 3-4 (`_b.log`), rebuilds at nice 10 (`stage70.sh`).

## Verdict
Both halves end `board_suite: 30 of 30 kernels PASS`, exit 0. 228 of 228 calls. All 60 rebuilds printed `OK` at their spec's md5s; every `oracle.err` is empty. No FAIL, HANG or NOT RUN.

## Against the prediction (60 of 60, 228 calls): as predicted
Per call time against the farm GLS (predicted 0.93-0.98 x) was NOT computed here.

## Ring ratio (August ring route, `RO_FORCE=1`)
**0.9251** before, **0.9256** after.
