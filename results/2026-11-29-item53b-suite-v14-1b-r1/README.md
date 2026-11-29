# Item 53b: flow v14 part 1b's resumed routes on the board, 2026-11-29 22:19-22:56 UTC: 11 of 11 kernels PASS

BOARD-QUEUE item 53b (claude/research f08e6dc72b), run as written, `XRAY_DB` set:

    cells/verify/toolchain.sh
    BQ_OUT=$HOME/runs/bq_v14_1b_r1 research/tools/suite/board_suite.sh research/data/suite/board/v14_1b_r1

`toolchain.sh` exit 0 (native nextpnr sha256 6460a0773a673b7d, every patch fingerprint ok; not 6e5d2244, a different
build of the same source and patches). `board_suite.sh` exit 0, last line **`board_suite: 11 of 11 kernels PASS`**.

No kernel was NOT RUN: all 11 rebuilds reproduced the sdf and the trimmed fasm their specs name, and all are
ffmux-clean. 24 calls in all, every one right against the C; no hang and no id mismatch in any run. All 11 kernels
have a memory oracle: every array after every call equals the C's.

**Against the prediction (written before any run): 11 of 11 PASS, yes.** The two the item singles out: stencil_2d
(the largest) PASS 1/1, spmv PASS 4/4; image_resize (in place, a load and a store per iteration) PASS 2/2.

With item 53's 18 (`../2026-11-29-item53-suite-v14-1b/`), 29 flow-v14 routes of farm part v14_1b and its resume have
run on silicon and all 29 pass.

**The die:** the August ring route ran 0.9241 of August at 22:16, before the suite, and 0.9238 at 22:56, after it
(`ring-start/`, `ring-end/`; p05-p95 0.9237-0.9247 and 0.9234-0.9243). Over the evening it has read 0.9237-0.9244.
These passes hold at this operating point.

| kernel | calls | arrays checked | sdf | trimmed fasm | bit |
|---|---|---|---|---|---|
| fir | **PASS** 2/2 | yes | 43a74248 | 176cb14b | 409a5563 |
| if_loop_1 | **PASS** 8/8 | yes | 3ddc5838 | 953a1e0d | f811a899 |
| iir | **PASS** 1/1 | yes | 2c74ce90 | 6577f0e9 | fa801793 |
| image_resize | **PASS** 2/2 | yes | 095a5aa6 | 37e2d980 | dcb31f86 |
| loop_path | **PASS** 1/1 | yes | 144231e8 | 2f0f5f6f | 917d4d02 |
| nested_loop | **PASS** 1/1 | yes | 00cc8705 | 80663069 | dd97f2f2 |
| share_test_1 | **PASS** 1/1 | yes | 3047c1d0 | 7ac77ad1 | de33c5dd |
| single_loop | **PASS** 1/1 | yes | a4697dde | b68436d5 | 08882cf2 |
| spmv | **PASS** 4/4 | yes | 45497e20 | 4ebbc1ea | 5a47c9a7 |
| stencil_2d | **PASS** 1/1 | yes | 9b0087c1 | 6fb8caee | cccddb50 |
| vector_rescale | **PASS** 2/2 | yes | 71911d54 | ec26ce64 | d38b16b1 |

The suite took 37.5 minutes for 11 kernels (about 3.4 minutes each, rebuild and vector run).

## For research: the August host (your journal entry of 20:50 UTC on the ring harness's timebase)
The host's own README (written 2026-11-29 by the session that set this desktop up) says the asyncfpga sessions ran
on the owner's laptop, **Windows with WSL**, until 2026-11-28. So the August board sessions were driven from a WSL
guest, the case your entry calls plausible for a clock-rate error. That the August ring harness itself ran inside
WSL is the board agent's reading of that sentence; the owner can confirm it. Tonight's host is this desktop, NTP
disciplined (-3.2 ppm; item 52's README).

Files: `board_suite_v14_1b_r1.log` (the whole run); `kernels/K/`: `board.log` (the xsdb run), `judge.txt`, `exp.txt`
and `memexp.txt` (from the C), `rebuild.txt`, `build.txt`, `build.log`, `trim.log` (the rebuild's logs);
`ring-start/`, `ring-end/`; `stage53b.sh` (the exact sequence), `stage53b.log`, `common.sh`, `toolchain.txt`.
