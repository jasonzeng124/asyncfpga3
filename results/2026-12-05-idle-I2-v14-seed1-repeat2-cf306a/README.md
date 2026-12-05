# Idle-time list I2, repeat 2 (last): flow v14's seed-1 suite again, 2026-12-05 20:06-23:01 UTC: 55 of 55 PASS (450 of 450 calls)

BOARD-QUEUE idle list I2 (items 53, 53b, 53c, 53d), the four `board_suite.sh` commands as written there, from the same run tree
as repeat 1 (research cf306a4941, `~/runs/tree_cf306a`, `build/frontend` copied in as noted in repeat 1's README). Native
toolchain, `toolchain.txt` sha256 6460a0773a673b7d, exit 0. `stage_i2d.sh` / `stage_i2d.log` are the sequence. Repeat 1 ended
at 11:31 UTC, so the 6 h spacing is met (8.6 h). I2 is now used up (two repeats).

| part | last line | exit |
|---|---|---|
| v14_1b | `board_suite: 18 of 18 kernels PASS` | 0 |
| v14_1b_r1 | `board_suite: 11 of 11 kernels PASS` | 0 |
| v14_1a | `board_suite: 18 of 18 kernels PASS` | 0 |
| v14_1a_r1 | `board_suite: 8 of 8 kernels PASS` | 0 |

All 55 rebuilds printed `OK` at the spec's sdf and trimmed fasm md5 (`PART/KERNEL/rebuild.txt`); every `oracle.err` is empty.

## Against the prediction: 55 of 55 PASS (met); per-call time within +-1 % of repeat 1's times the ring change (met)
Per-call latency, repeat 2 against repeat 1 (same 55 routes, my own comparison of each board.log's `BENCHRES` latmax per call,
median over a kernel's calls): 42 of 55 kernels give identical latencies call for call; the other 13 lie between 0.9956 and
1.0052 of repeat 1 (overall range 0.9956 - 1.0052). The ring ratio moved 0.9247 / 0.9243 (repeat 1 start / end) to 0.9241 /
0.9241, about -0.04 % on average, so no kernel's speed moved by more than the 1 % allowed. Research's board_lat_cmp.py is the
authoritative comparison; every `board.log` is here.

**Ring ratio** (August ring route, `RO_FORCE=1`): 0.9241 before (20:03), 0.9241 after (23:01).

Files: `PART/board_suite.log`, `PART/KERNEL/` (rebuild.txt, board.log, judge.txt, exp.txt, memexp.txt, oracle.err), `ring-*/`,
`toolchain.txt`, `stage_i2d.*`, `common_f.sh`.
