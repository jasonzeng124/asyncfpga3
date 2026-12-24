# Item 79c: flow v32 seeds 2-4, the second memory-heavy half: 9 PASS, 3 NOT RUN (stopped at 14 h) (2026-12-24 05:43 - 19:50 UTC)

BOARD-QUEUE item 79c (queue blob 43381e2b), tree 01d84d31d0, `PART2C.txt`, BQ_NRUNS=64. Command: `stage79c.sh` (the item's command, under `nice -n 10`); toolchain `toolchain.txt` (x34, exit 0), vector files OK, BUILD commit OK.

## Outcome
**9 of 12 routes judged PASS (872 calls, 55808 transactions); no FAIL or HANG. 3 NOT RUN.** The suite was still running after 14 h, so as the item says it was stopped (19:44:37 UTC, `stop_suite.sh`: the suite and its children only; `exit 143`). It therefore never printed its summary lines, neither "kernels PASS" nor "rebuild sample". Predicted: 12 of 12 PASS in ~11 h. The 3 unjudged routes are for research to re-file.

The routes are in `table.md`:
- PASS: `single_loop` s2-4, `fir` s2-4, `share_test_1` s3-4, `sumi3_mem` s2.
- NOT RUN: `sumi3_mem_s3` (stopped mid-route: partial board.log, no judge.txt), `sumi3_mem_s4` and `video_filter_s2` (not started).

## Rebuild sample
The suite's closing line about it was not printed. `kernels/fir_s3/rebuild.txt` shows the rebuild at BUILD 66ac848bb2 gave sdf b3ee9364, trimmed fasm 622d048d and BITCFG 50aa1fca, the item's three values, and `bitcheck.txt` shows the shipped bit has that BITCFG.

## Time
The 9 routes took 13.5 h (the item estimated ~11.1 h for all 12). Per route: `fir` 4974-7009 s and `share_test_1` 6775-6861 s, against estimates of about 3500 and 3400 s. Why they are slower than estimated was not measured.

## Rings
August ring: **0.9250 before, 0.9250 after**. FCLK0 ring, host / FCLK0 median: 1.000037 (p2c1), 1.000028 (p2c2), 32 windows each.
