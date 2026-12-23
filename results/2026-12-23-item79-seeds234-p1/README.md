# Item 79 part 1: flow v32 seeds 2-4, the farm's judged bits, 65 routes: PASS 65 of 65 (2026-12-23 11:58 - 14:22 UTC)

BOARD-QUEUE item 79 part 1 (queue blob 8ff9e7de), tree exactly bcbb64264c, `PART1.txt`, BQ_NRUNS=64, filed vectors (`MD5SUMS` OK), BUILD commit present. Command: `stage79.sh` (the item's command, under `nice -n 10`); session output `stage79.out`. Toolchain `toolchain.txt` (x34, exit 0).

## Verdict: PASS
    board_suite: rebuild sample: REPRODUCED collatz_s4
    board_suite: 65 of 65 kernels PASS
    exit 0
7187 of 7187 calls, each at nruns 64 (459968 transactions): no wrong value, no disagreeing runs, no hang.
The sample: collatz_s4 rebuilt with its BUILD's code gave sdf b628dd1b, trimmed fasm 3ceb03f8, BITCFG 180c2c68 (the shipped), with x34.

## Against the prediction
65 / 65 and 7187 calls, as written. Per-call time against the measured-band GLS was not computed here (predicted 0.95-1.01).

## Rings, same session
August ring route, ratio to August: **0.9248** before, **0.9247** after (128 rings).
    FCLK0 ring p1a (before): host / FCLK0 median 1.000025 (range 0.999292-1.001184), rings/ring_p1a.log
    FCLK0 ring p1b (after):  host / FCLK0 median 1.000029 (range 1.000010-1.000049), rings/ring_p1b.log

## For part 2 (79b): the access time
Sum of the 65 `time.txt`: **7373 s**. Less 65 x 15 s of programming (the item's figure), over 1145657 accesses: **about 5.6 ms per access**. At that rate part 2's 14.3 M accesses are about **22 h**, over the 12 h the item allows for filing it whole. The 15 s is not measured here.

Files: `board_suite_v32s234_p1.log`, `kernels/K_sS/` (rebuild, bitcheck, time, board.log, judge), `rings/`.
