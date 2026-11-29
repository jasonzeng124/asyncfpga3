# Item 46: the latch-fed race pair, 2026-11-29 ~07:15 UTC: unpadded PASS, padded PASS

BOARD-QUEUE item 46 (claude/research at 8333509189), run as written. Native toolchain (nextpnr sha256 6460a0773a673b7d).

| route | rebuild (sdf / trimmed fasm) | outcome |
|---|---|---|
| unpadded | test_flatten_array seed 2: e82284b6 / 77d4a54c | **PASS 1/1**, `board_suite: 1 of 1 kernels PASS`, exit 0 |
| padded | test_flatten_array seed 2: 2361eec8 / 5fcd82f8 | **PASS 1/1**, `board_suite: 1 of 1 kernels PASS`, exit 0 |

Reading, per the item: **both pass, so the +1 ps split slack did not bite on this die** (formal's adversary
pessimistic here, or the die not at its corner; no evidence for the check from this board). Tonight the die runs 7.7 %
faster than in August (`../2026-11-29-ring128-aug-rerun/`), which is the direction away from that corner.
