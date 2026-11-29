# Item 53: flow v14 part 1b on the board, 2026-11-29 20:15-20:59 UTC: 18 of 18 kernels PASS

BOARD-QUEUE item 53 (claude/research 09d9212eee), run as written, `XRAY_DB` set:

    cells/verify/toolchain.sh
    BQ_OUT=$HOME/runs/bq_v14_1b research/tools/suite/board_suite.sh research/data/suite/board/v14_1b

`toolchain.sh` exit 0 (native nextpnr sha256 6460a0773a673b7d, every patch fingerprint ok; not 6e5d2244, a different
build of the same source and patches). `board_suite.sh` exit 0, last line **`board_suite: 18 of 18 kernels PASS`**.

No kernel was NOT RUN: all 18 rebuilds reproduced the sdf and the trimmed fasm their specs name, and all are
ffmux-clean. 95 calls in all, every one right against the C; no hang and no id mismatch in any run. For the 15
kernels with a memory oracle, every array after every call equals the C's.

**Against the prediction (written before any run): 18 of 18 PASS, yes.**

**The routes the item said a failure would point at, all PASS:**
- if_convert 3/3 (the loop steer, formal A68).
- binary_search 7/7, if_loop_2 8/8, if_convert 3/3 (the RAM setup races, formal A77).
- share_test_2 3/3 (the arbitrated port, formal A82).
- bd_mem_ff on every port (formal A42): the 15 kernels with memories all PASS.

**The die:** the August ring route ran 0.9239 of August at 20:12, before the suite, and 0.9238 at 20:59, after it
(`ring-start/`, `ring-end/`; p05-p95 0.9235-0.9245 and 0.9234-0.9243). Earlier this evening: 0.9237-0.9240
(`../2026-11-29-late-session/`). These passes hold at this operating point.

| kernel | calls | arrays checked | sdf | trimmed fasm | bit |
|---|---|---|---|---|---|
| binary_search | **PASS** 7/7 | yes | 49bac850 | 810f90ab | 3c2d2f9e |
| if_convert | **PASS** 3/3 | yes | a0a19586 | 88d07333 | d6a80dcf |
| if_loop_2 | **PASS** 8/8 | yes | 31f3107b | 7767e4a3 | a7e9da27 |
| iterative_sqrt | **PASS** 12/12 | no | 9cac1e35 | b7ae71b7 | 683258a9 |
| mul_example | **PASS** 3/3 | yes | 796d714d | 18dc41f4 | 9a1f51bc |
| share_test_2 | **PASS** 3/3 | yes | 5f5d545b | b771889b | 1a872274 |
| simple_example_1 | **PASS** 4/4 | yes | cf93617f | 55ed034e | a1b1ea44 |
| sumi3_mem | **PASS** 3/3 | yes | bd3bdacb | 785e34b2 | 87301bb7 |
| test_bitint | **PASS** 6/6 | yes | bef9d322 | 4afdb82e | d008e5a5 |
| test_bool_array | **PASS** 4/4 | yes | 63c25ff0 | 925e8245 | ba75e72d |
| test_flatten_array | **PASS** 1/1 | yes | 4eff1096 | 64571953 | 99eec446 |
| test_int16 | **PASS** 1/1 | no | 21440296 | 78bae772 | cbb2ce04 |
| test_loop_free | **PASS** 10/10 | no | cd223406 | 85ee4112 | c5251b11 |
| test_memory_1 | **PASS** 6/6 | yes | 7fe23409 | 18cc9c52 | 5c68336b |
| test_memory_2 | **PASS** 7/7 | yes | 418eadad | 29d62473 | f0d3fe85 |
| test_stdint | **PASS** 4/4 | yes | 2abf2543 | fd629d68 | 2dc745b5 |
| unused_arg | **PASS** 6/6 | yes | b36541ce | 699d8085 | 4c8c5f55 |
| while_loop_3 | **PASS** 7/7 | yes | 8d2db584 | 6cf6afd4 | a1261dd6 |

One thing in the item's text: it says "seed 1 each". while_loop_3's spec has `SEED=101` (the placer seed of the
iteration the flow kept); the rebuild used it and matched the spec's hashes, so it is the judged route.

The suite took 44 minutes for 18 kernels (about 2.4 minutes each, rebuild and vector run), not 2-3 hours.

Files: `board_suite_v14_1b.log` (the whole run); `kernels/K/`: `board.log` (the xsdb run), `judge.txt`, `exp.txt` and
`memexp.txt` (from the C), `rebuild.txt`, `build.txt`, `build.log`, `trim.log` (the rebuild's logs); `ring-start/`,
`ring-end/`; `stage53.sh` (the exact sequence), `stage53.log`, `common.sh`, `toolchain.txt`.
