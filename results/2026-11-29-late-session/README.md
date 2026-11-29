# The late session, 2026-11-29 18:41-19:23 UTC: the August ring route around items 50 (third build), 51, 37, 38 and 40

BOARD-QUEUE at claude/research 58cacb8250, run as written there, on the board agent's native toolchain (nextpnr sha256
6460a0773a673b7d, every patch fingerprint ok). First session of the separate board agent. The board had last run at
18:19 UTC (the evening session).

**The August ring route (bit md5 8ca7e9c6), measured fresh each time (`RO_FORCE=1`, ~179 s per run):**

| when (UTC) | folder | tonight / August period, median of 128 | p05 - p95 | min - max |
|---|---|---|---|---|
| 18:41 | ring-start/ | **0.9237** | 0.9232 - 0.9245 | 0.9219 - 0.9248 |
| 18:52 | ring-mid/ | **0.9237** | 0.9232 - 0.9244 | 0.9222 - 0.9248 |
| 19:01 | ring-after37/ | **0.9237** | 0.9233 - 0.9243 | 0.9220 - 0.9245 |
| 19:11 | ring-after38/ | **0.9240** | 0.9235 - 0.9245 | 0.9234 - 0.9248 |
| 19:20 | ring-end/ | **0.9239** | 0.9235 - 0.9245 | 0.9229 - 0.9249 |
| evening session, 18:06 / 18:16 (for reference) | | 0.9238 / 0.9237 | | |
| last night, 04:12 (for reference) | | 0.9229 | | |

Every ring length (7 / 15 / 31 / 63 links) sits at the same factor in every run (within 0.0005 of the median).
The die held within 0.03 % over the 42 minutes, rebuilds included.

## Stage A, 18:41-18:55 (`stageA.sh`, `stageA.log`)
ring, item 50 third build (`../2026-11-29-item50-ram-ff-band-build3/`), item 51
(`../2026-11-29-item51-store-token/`), ring. No fault. Both of item 51's rebuilds came out byte for byte.

`common.sh` is the setup both stages source; `ring_ratio.py` makes the ratio lines.

## Stage B, 18:54-19:23 (`stageB.sh`, `stageB.log`, `toolchainB.txt`)
Items 37, 38 and 40, each with research's 3d full-vector check and its judge's base (items 33, 19, 26), and a ring
after each: `../2026-11-29-item37-xorshift-x55a10/`, `../2026-11-29-item38-ipow-auto/`,
`../2026-11-29-item40-collatz64-auto/`. No fault. All six builds gave the sdf their items name.

| item | 3d vectors | loop_cost_judge | ns per iteration (item / base) | base / item, board (simulated) | item against simulation |
|---|---|---|---|---|---|
| 37 xorshift x55a10 | PASS 19/19 | PASS | 15.89 / 18.22 (item 33) | 1.147 (1.135) | -3.6 % |
| 38 ipow automatic | PASS 17/17 | PASS | 21.66 / 37.93 (item 19) | 1.751 (1.752) | -4.6 % |
| 40 collatz64 automatic | PASS 18/18 | PASS | 22.88 / 35.51 (item 26) | 1.552 (1.530) | -3.5 % |

## For the queue's scripts
- **Item 50's command needs `RO_FORCE=1`.** `toggle_measure.py` (like `carry_measure.py` and `ro_many_measure.py`)
  reuses the raw logs in its output folder, and a rebuilt pair writes to the same folder name. Run as written after
  the second pair, the third build would have been judged on the second pair's readbacks without touching the board.
  Keying the cache on the bit's md5 would close it.
- The old items' commands park the original MLIR in `/tmp/..._hs_orig.mlir`, a name any other session on this host
  can overwrite; this session used its own scratch folder.
- `hw/loop_cost.sh` now has its execute bit and `hw/board.sh` no longer hides the wrapped command's stderr (both
  noted in item 42's README): confirmed here.
