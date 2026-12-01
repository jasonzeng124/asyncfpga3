# Item 62: flow v14 seeds 2 / 3 / 4 on silicon, 2026-12-01 15:50-23:58 UTC: 171 of 171 PASS (56 / 57 / 58), 1431 of 1431 calls

BOARD-QUEUE item 62 (claude/research 573594de76), three unattended runs in one board session, seeds in the order
2, 3, 4, commands as written there (`XRAY_DB` set, from the repo root):

    cells/verify/toolchain.sh
    S=$S; BQ_OUT=$HOME/runs/bq_v14s$S research/tools/suite/board_suite.sh research/data/suite/board/v14s234 $(ls research/data/suite/board/v14s234/*_s$S.spec | xargs -n1 basename | sed 's/\.spec$//') 2>&1 | tee ~/board_suite_v14s$S.log

`stage62.sh` is the exact sequence; `stage62.log` is its output.

## Verdicts
| seed | last line | exit | calls (judge's n/n summed) | run, UTC | toolchain |
|---|---|---|---|---|---|
| 2 | `board_suite: 56 of 56 kernels PASS` | 0 | 472 of 472 | 15:53-18:18 | exit 0 |
| 3 | `board_suite: 57 of 57 kernels PASS` | 0 | 479 of 479 | 18:21-20:47 | exit 0 |
| 4 | `board_suite: 58 of 58 kernels PASS` | 0 | 480 of 480 | 20:50-23:55 | exit 0 |

`cells/verify/toolchain.sh` printed sha256 6460a0773a673b7d (the native build of the farm's 6e5d2244 source and
patches) and "ok" for every patch fingerprint, before each seed.

Every one of the 171 rebuilds printed `OK` at its spec's sdf and trimmed fasm md5 (`seedS/kernels/*/rebuild.txt`;
the pairs are in `routes.tsv`). Every `oracle.err` is empty.

## Against the prediction (written 2026-12-01 before any run): 171 of 171 PASS, 472 / 479 / 480 calls -- exactly that
No route failed, hung or was not run. With items 53-53d (seed 1, 55 of 55), every judged route of flow v14 on
seeds 1-4 has now passed on silicon: 226 of 226.

**Ring ratio** (the August ring route, `RO_FORCE=1`, this die against August), one before the first run and one
after each run: **0.9243** (15:50), **0.9242** (18:18), **0.9244** (20:47), **0.9241** (23:55). The die did not move
over the eight hours.

The per-call latencies against the measured-band GLS are research's step (board_lat_cmp.py). Every board.log is here
for it.

## Notes
- Seed 4 took 3 h 05 m, against 2 h 25 m for seeds 2 and 3. The desktop was busier then: its load was 7.7 at the end
  of seed 4, against about 1 after seeds 2 and 3 (another project's jobs). The rebuilds are what slowed. The board
  measurements themselves do not depend on the host.
- 47 routes have no `trim.log`. Their specs record no trims, so `board_rebuild.sh` skips its trim step for them (as
  for 1 of item 53d's 8 routes).

Files:
- `seedS/board_suite.log` is `~/board_suite_v14sS.log`.
- `seedS/toolchain.txt`.
- `seedS/kernels/<route>/`: board_suite's own output (`board.log` the xsdb run, `judge.txt`, `exp.txt`,
  `memexp.txt`, `rebuild.txt`, `oracle.err`) and the rebuild's `build.txt`, `build.log` and `trim.log`.
- `routes.tsv`: route, judge line, sdf md5, trimmed fasm md5.
- `ring-<when>/`: `measured.tsv`, `measure.log`, `ratio.txt`, `raw/`.
- `stage62.sh`, `stage62.log`, `common.sh`.
