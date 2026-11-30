# Item 59: the second RAM port on 26 more routes, 2026-11-30 19:19-20:27 UTC: 26 of 26 PASS, every array right

BOARD-QUEUE item 59 (claude/research 835a70b5aa), run as written, `XRAY_DB` set:

    cells/verify/toolchain.sh
    BQ_OUT=$HOME/runs/bq_v14tp research/tools/suite/board_suite.sh research/data/suite/board/v14tp iir_s1 iir_s2 iir_s4 mul_example_s1 ... vector_rescale_s4

(the 26 routes the item names, in its order; `stage59.sh` has the line in full). `toolchain.sh` exit 0 (native
nextpnr sha256 6460a0773a673b7d, every patch fingerprint ok). `board_suite.sh` exit 0, last line
**`board_suite: 26 of 26 kernels PASS`**.

No route was NOT RUN: all 26 rebuilds reproduced the sdf and the trimmed fasm their specs name, and all are
ffmux-clean. 101 calls, 202 transactions, no hang, no id mismatch; every call's result and every array after every
call equals the C's.

**Against the prediction (written before any run): 26 of 26 PASS, every array right: yes.** No route failed, so
there is no counterexample to the two-port construction on these 7 kernels x up to 4 seeds. The two anchors repeat
item 56: test_stdint s1 152 152 153 151 cycles per call (item 56: 152 153 152 152), mul_example s1 216 216 215
(item 56: 216 217 217).

**The die:** the August ring route ran 0.9237 of August at 19:16, before the suite, and 0.9240 at 20:28, after it
(`ring-start/`, `ring-end/`; p05-p95 0.9233-0.9243 and 0.9236-0.9244).

| route | calls | host cycles per call (latmin, 12 ns) | sdf | trimmed fasm | bit |
|---|---|---|---|---|---|
| iir s1 | **PASS** 1/1 | 2919 | 8854c258 | bbbf6690 | 704a1177 |
| iir s2 | **PASS** 1/1 | 2863 | af735689 | 79bb0b52 | eb49de20 |
| iir s4 | **PASS** 1/1 | 2910 | 6fdab687 | 1b8e3353 | b4d1a7fd |
| mul_example s1 | **PASS** 3/3 | 216 216 215 | 5285cadc | d25a8808 | 7d78cbc6 |
| mul_example s2 | **PASS** 3/3 | 194 193 195 | 29048893 | 2d787c56 | 48e1d512 |
| mul_example s3 | **PASS** 3/3 | 198 198 199 | 032bb4ae | 4644c526 | 4b7a6b66 |
| mul_example s4 | **PASS** 3/3 | 206 208 206 | 02bbac9a | 46b0a168 | 2f7c6789 |
| share_test_2 s1 | **PASS** 3/3 | 291 291 289 | 16f63084 | ac795600 | d0108326 |
| share_test_2 s2 | **PASS** 3/3 | 278 279 277 | df88ee16 | 8a571dfc | 88725e58 |
| share_test_2 s3 | **PASS** 3/3 | 294 296 297 | b40e9cc4 | 67abd446 | 830e1923 |
| share_test_2 s4 | **PASS** 3/3 | 360 364 364 | 0fe57840 | d0c02b97 | c0c9ca60 |
| test_memory_1 s1 | **PASS** 6/6 | 18 6 6 9 18 15 | f68b2546 | e432e9a6 | 1bd933d0 |
| test_memory_1 s2 | **PASS** 6/6 | 21 6 6 10 21 18 | 21f0b7e8 | b7391f60 | d91d2636 |
| test_memory_1 s3 | **PASS** 6/6 | 18 6 6 9 18 15 | d9e514ba | 151aa870 | 621ea5cd |
| test_memory_1 s4 | **PASS** 6/6 | 17 6 6 9 17 14 | f9373610 | 8b02b998 | d3f4c7d4 |
| test_memory_2 s1 | **PASS** 7/7 | 15 6 6 9 15 6 15 | 98bdc1f2 | 72ee427e | fd02a974 |
| test_memory_2 s2 | **PASS** 7/7 | 16 6 6 9 16 6 16 | d6a85ad5 | abec3ebb | 05c81a62 |
| test_memory_2 s3 | **PASS** 7/7 | 18 6 6 10 18 6 18 | 1876a9be | 4dbc5734 | 55525718 |
| test_memory_2 s4 | **PASS** 7/7 | 17 6 6 9 17 6 17 | 3f4285fd | 8f2cdb52 | 196930c9 |
| test_stdint s1 | **PASS** 4/4 | 152 152 153 151 | 08b2f362 | afd16cff | 4f19a84a |
| test_stdint s2 | **PASS** 4/4 | 161 162 160 160 | 4fab8c89 | d8e06864 | fef63805 |
| test_stdint s3 | **PASS** 4/4 | 155 157 156 157 | 37d20b6b | 7224b6da | 91b0fdc5 |
| test_stdint s4 | **PASS** 4/4 | 163 165 164 164 | f64cbbef | a95b240a | 1989aaa0 |
| vector_rescale s2 | **PASS** 2/2 | 1716 1721 | d76e31ce | 04bd4d5f | e1627d6e |
| vector_rescale s3 | **PASS** 2/2 | 1843 1839 | 9557b54a | bcb4bb63 | c6ba7a17 |
| vector_rescale s4 | **PASS** 2/2 | 1827 1832 | be0cac4b | b793e3c1 | 7bacd757 |

The per-call latencies are there for your GLS predictions (the item says they are added as they finish; none was
in the queue when this ran). The bit's hash changes from build to build; the trimmed fasm is the identity.

Files: `board_suite_v14tp.log` (the whole run); `kernels/K_sS/`: `board.log` (the xsdb run), `judge.txt`,
`exp.txt` and `memexp.txt` (from the C), `rebuild.txt`, `build.txt`, `build.log`, `trim.log` (the rebuild's logs);
`ring-start/`, `ring-end/`; `stage59.sh` (the exact sequence), `stage59.log`, `common.sh`, `toolchain.txt`.
