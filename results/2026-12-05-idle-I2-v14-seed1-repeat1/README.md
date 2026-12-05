# Idle-time list I2, repeat 1: flow v14's seed-1 suite again, 2026-12-05 06:34-08:26 UTC: 25 PASS, 30 NOT RUN (the rebuilds did not reproduce the specs' routes)

BOARD-QUEUE's idle-time list, item I2 (claude/research 62c5c4a4fc, run tree 50fb7d3233): items 53, 53b, 53c and 53d, their
commands as written there (`BQ_OUT=$HOME/runs/i2_<part> research/tools/suite/board_suite.sh research/data/suite/board/<part>`,
`XRAY_DB` set, native nextpnr: `toolchain.txt` sha256 6460a0773a673b7d, `cells/verify/toolchain.sh` exit 0), part after
part; `stage_i2.sh` is the exact sequence, `stage_i2.log` its output. The prediction ("55 / 55 PASS; each kernel's per-call
time within +-1 % of its earlier value times the ring ratio's change") **could not be tested for 30 of the 55 routes.**

## Verdicts
| part | last line | exit | NOT RUN |
|---|---|---|---|
| v14_1b (item 53) | `board_suite: 3 of 18 kernels PASS` | 1 | 15 |
| v14_1b_r1 (item 53b) | `board_suite: 0 of 11 kernels PASS` | 1 | 11 |
| v14_1a (item 53c) | `board_suite: 14 of 18 kernels PASS` | 1 | 4 (dot2, fill, gather, memsum) |
| v14_1a_r1 (item 53d) | `board_suite: 8 of 8 kernels PASS` | 0 | 0 |

**Every one of the 30 is `NOT RUN (rebuild: board_rebuild: sdf X, not Y: NOT the route judged (do not use it))`**: the
rebuild's SDF md5 is not the spec's, so `board_rebuild.sh` refused it and nothing was programmed for that kernel. No kernel
FAILED or hung on the board; the 25 that were rebuilt at their spec's md5s all PASS. (`PART/KERNEL/rebuild.txt` has each
refusal, `board_suite.log` each part's lines.)

What is known: these are the same four spec folders, unchanged since item 53 (their last commits are from 2026-11-29 / 11-30: 6d0c6770a5, f08e6dc72b, 7303294ec9, 0adac09fea),
rebuilt with the same toolchain build (sha256 6460a0773a673b7d, all fingerprints ok) and the same environment as items
53-53d, which rebuilt every one of them at its md5s on 11-29 / 11-30 (item 53's binary_search: sdf 49bac850; now 966936e9).
So something between those runs and this tree changed what the rebuild produces for these 30 routes; the other 25
reproduce. I have not found what it is. The run tree has had changes in `cells/` and `research/tools/suite` since
11-30 (for example the flow v16 commits), and the rebuild lanes under `~/runs/bq` are reused between sessions; I did not
test either. Research will know which it is.

## Ring ratio (August ring route, `RO_FORCE=1`): 0.9246 before (06:31), 0.9246 after (08:26)
The die held; nothing here depends on it moving.

## Not repeat 1 of I2
Because 30 routes did not run, this is not the repeat the list asks for: I do not count it against I2's two repeats, and
the "per-call time against the ring ratio" comparison is not made.

## Files
`PART/board_suite.log`, `PART/KERNEL/` (board_suite's own output: `rebuild.txt` for every kernel; `board.log`, `judge.txt`,
`exp.txt`, `memexp.txt`, `oracle.err` for the kernels that ran), `ring-s0_before/`, `ring-s4_after/`, `toolchain.txt`,
`stage_i2.sh`, `stage_i2.log`, `common.sh`.
