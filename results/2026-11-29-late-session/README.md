# The late session, 2026-11-29 from 18:41 UTC: the August ring route around items 50 (third build), 51, 37, 38 and 40

BOARD-QUEUE at claude/research 58cacb8250, run as written there, on the board agent's native toolchain (nextpnr sha256
6460a0773a673b7d, every patch fingerprint ok). First session of the separate board agent. The board had last run at
18:19 UTC (the evening session).

**The August ring route (bit md5 8ca7e9c6), measured fresh each time (`RO_FORCE=1`, ~179 s per run):**

| when (UTC) | folder | tonight / August period, median of 128 | p05 - p95 | min - max |
|---|---|---|---|---|
| 18:41 | ring-start/ | **0.9237** | 0.9232 - 0.9245 | 0.9219 - 0.9248 |
| 18:52 | ring-mid/ | **0.9237** | 0.9232 - 0.9244 | 0.9222 - 0.9248 |
| evening session, 18:06 / 18:16 (for reference) | | 0.9238 / 0.9237 | | |
| last night, 04:12 (for reference) | | 0.9229 | | |

Every ring length (7 / 15 / 31 / 63 links) sits at the same factor (0.9236 - 0.9241).

## Stage A, 18:41-18:55 (`stageA.sh`, `stageA.log`)
ring, item 50 third build (`../2026-11-29-item50-ram-ff-band-build3/`), item 51
(`../2026-11-29-item51-store-token/`), ring. No fault. Both of item 51's rebuilds came out byte for byte.

`common.sh` is the setup both stages source; `ring_ratio.py` makes the ratio lines.
