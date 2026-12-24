# Item 79b, rerun of the 12 unjudged routes: PASS 12 of 12 (2026-12-23 18:10 - 12-24 05:42 UTC)

BOARD-QUEUE item 79b, tree 926dc7528f, the first 2-4 seed half of flow v32's memory-heavy routes. The [first session](../2026-12-23-item79b-part1-cable-hang/) judged `nested_loop_s2` (PASS 87/87) and then lost the JTAG cable. This session is the item's command with that one route left out and its own `BQ_OUT` (`stage79b_r2.sh`, under `nice -n 10`); toolchain `toolchain.txt` (x34, exit 0), vector files OK, BUILD commit OK.

## Outcome, as board_suite reports it
    board_suite: rebuild sample: REPRODUCED iir_s3
    board_suite: 12 of 12 kernels PASS
    exit 0

**Over the two sessions all 13 routes of PART2B.txt are judged PASS (1248 calls, 80178 transactions).** The item's own pass line, "13 of 13" from one run, never printed: the run was split by the cable. Predicted: PASS, so nothing came out differently.

| route | calls x runs | seconds, programming to last call | verdict |
|---|---|---|---|
| iir_s2 | 101 x 64 | 3560 | PASS 101/101 |
| iir_s3 | 101 x 64 | 3928 | PASS 101/101 |
| iir_s4 | 101 x 64 | 3680 | PASS 101/101 |
| image_resize_s2 | 102 x 65 | 1806 | PASS 102/102 |
| image_resize_s3 | 102 x 65 | 1877 | PASS 102/102 |
| image_resize_s4 | 102 x 65 | 1743 | PASS 102/102 |
| loop_path_s3 | 87 x 64 | 4805 | PASS 87/87 |
| loop_path_s4 | 87 x 64 | 4571 | PASS 87/87 |
| nested_loop_s3 | 87 x 64 | 5783 | PASS 87/87 |
| nested_loop_s4 | 87 x 64 | 4958 | PASS 87/87 |
| vector_rescale_s2 | 102 x 64 | 1891 | PASS 102/102 |
| vector_rescale_s4 | 102 x 64 | 1828 | PASS 102/102 |

The 12 routes took 11.2 h; the item estimated about 11.2 h for all 13, so 79c's estimate is likely a little low too.

## Rings
August ring: **0.9252 before, 0.9248 after**. FCLK0 ring, host / FCLK0 median: 1.000024 (p2b1), 1.000028 (p2b2), 32 windows each.
