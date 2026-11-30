# Item 53d: flow v14 part 1a's resumed routes on the board, 2026-11-30 11:59-12:20 UTC: 8 of 8 kernels PASS

BOARD-QUEUE item 53d (claude/research 0adac09fea), run as written, `XRAY_DB` set:

    cells/verify/toolchain.sh
    BQ_OUT=$HOME/runs/bq_v14_1a_r1 research/tools/suite/board_suite.sh research/data/suite/board/v14_1a_r1

`toolchain.sh` exit 0 (native nextpnr sha256 6460a0773a673b7d, every patch fingerprint ok; not 6e5d2244, a different
build of the same source and patches). `board_suite.sh` exit 0, last line **`board_suite: 8 of 8 kernels PASS`**.

No kernel was NOT RUN: all 8 rebuilds reproduced the sdf and the trimmed fasm their specs name, and all are
ffmux-clean. 115 calls, 230 transactions, every one right against the C; no hang and no id mismatch in any run. None
of the 8 has a memory.

**Against the prediction (written before any run): 8 of 8 PASS, yes.**

With items 53, 53b and 53c, 55 seed-1 routes of flow v14 have run on silicon and all 55 pass.

**The die:** the August ring route ran 0.9238 of August at 11:57, before the suite, and 0.9239 at 12:20, after it
(`ring-start/`, `ring-end/`; p05-p95 0.9233-0.9244 and 0.9235-0.9244). These passes hold at this operating point.

| kernel | calls | latency summed over its calls (ns, latmin x 12) | sdf | trimmed fasm | bit |
|---|---|---|---|---|---|
| branchloop | **PASS** 14/14 | 8016 | a3cf7096 | 938fbcf7 | 6a9d63d1 |
| countloop | **PASS** 10/10 | 7212 | be237940 | 4ba9ef96 | a25be2c5 |
| divmods | **PASS** 24/24 | 6336 | ae09819f | 2d4813b6 | 41ad5836 |
| factorial | **PASS** 12/12 | 1668 | 3e3f6344 | 3242c1a1 | 325fa1d7 |
| fold64 | **PASS** 10/10 | 9612 | 91fb6e92 | 08b4cce4 | 11ae3db9 |
| isprime | **PASS** 18/18 | 79968 | efdae778 | d2f261c2 | 47de7b37 |
| iterative_division | **PASS** 15/15 | 24084 | bd588d97 | 655b410c | 6d79d46c |
| nest3 | **PASS** 12/12 | 14604 | eb4761f4 | 79401226 | 798a8d34 |

The summed latencies are there for `board_lat_cmp.py` against your gate runs; the item gives no timing prediction.
The bit's hash changes from build to build; the trimmed fasm is the identity.

The host was quiet this time (load 0.05 at the start, 1.2 at the end): the suite took 20 minutes for 8 kernels and
each ring run 177 s.

Files: `board_suite_v14_1a_r1.log` (the whole run); `kernels/K/`: `board.log` (the xsdb run), `judge.txt`, `exp.txt`
(from the C), `rebuild.txt`, `build.txt`, `build.log`, `trim.log` (the rebuild's logs; divmods has no trim.log, its
spec has `TRIMS=-`); `ring-start/`, `ring-end/`; `stage53d.sh` (the exact sequence), `stage53d.log`, `common.sh`,
`toolchain.txt`.
