# Item 47: quadrec, the storage search built as modelled, 2026-11-29 ~07:20 UTC: both PASS; latency ratio 0.582

BOARD-QUEUE item 47 (claude/research at 8333509189), run as written. Native toolchain (nextpnr sha256 6460a0773a673b7d).

| route | rebuild (sdf / trimmed fasm) | outcome | summed latency, 10 calls |
|---|---|---|---|
| flow v10, seed 3 | 20d29647 / 61902cb9 | **PASS 10/10** | 15060 ns |
| v13 (the search's storage, local) | 961c94c6 / b175420d | **PASS 10/10** | 8760 ns |

`board_lat_cmp.py ... 0.75`: **B / A = 0.582 (<= 0.75: PASS)**, exit 0. GLS on the same draw point predicted 0.588
(9288 / 15792 ns); the item expected 0.55-0.65. Reading, per the item: **both correct and the ratio holds: the search's
gain is real on silicon.** The absolute latencies are each ~4.6 % below GLS's, the same direction as items 42 / 43.
