# Item 79d: the 3 routes item 79c left NOT RUN: 3 of 3 PASS (2026-12-25 12:38 - 15:39 UTC)

BOARD-QUEUE item 79d (queue blob 2599a939), tree 14f78d8389, `PART2D.txt`, BQ_NRUNS=64. Command: `stage79d.sh` (the item's command, under `nice -n 10`, with the rings before and after); toolchain `toolchain.txt` (x34, exit 0), vector files OK, BUILD commit OK.

## Outcome
**PASS. The suite's last lines: `board_suite: rebuild sample: REPRODUCED sumi3_mem_s3`, `board_suite: 3 of 3 kernels PASS`, exit 0.** 303 calls, 19392 transactions.

Predicted: 3 of 3 PASS in ~3-4 h. Got 3 of 3 in 3 h 1 min, rings included. Per route see `table.md`.

With 79b (13 PASS) and 79c (9 PASS), **all 25 memory-heavy routes of item 79 part 2 have now passed on the board.**

## Rebuild sample
`kernels/sumi3_mem_s3/rebuild.txt`: at BUILD 66ac848bb2, sdf a78a5715, trimmed fasm 17ab43c6, BITCFG d8a5febd, the item's three values. Every route ran the shipped bits (`bitcheck.txt`).

## Rings
August ring: **0.9251 before, 0.9252 after**. FCLK0 ring, host / FCLK0 median: 1.000034 (p2d1), 1.000030 (p2d2), 32 windows each.

My first start of the session script failed with exit 126 (the file was not executable); nothing ran and the board was not touched. The run above is the second start, with `bash`.
