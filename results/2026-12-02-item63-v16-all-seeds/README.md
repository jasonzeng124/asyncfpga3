# Item 63: flow v16 on silicon, all four seeds, 2026-12-02 23:56 - 12-03 13:06 UTC: 219 of 219 PASS (57 / 56 / 55 / 51), 1847 of 1847 calls

BOARD-QUEUE item 63 (claude/research 649b0799b2): four unattended runs in one board session, seeds 1, 2, 3, 4 in
that order, with the a13 nextpnr (`TC=~/dev2/proj/afpga-npnr/tc/a13`), commands as written there (`XRAY_DB` set, from
the repo root):

    TC=<a13> cells/verify/toolchain.sh
    S=$S; TC=<a13> BQ_OUT=$HOME/runs/bq_v16s$S research/tools/suite/board_suite.sh research/data/suite/board/v16 $(ls research/data/suite/board/v16/*_s$S.spec | xargs -n1 basename | sed 's/\.spec$//') 2>&1 | tee ~/board_suite_v16s$S.log

`stage63.sh` is the exact sequence; `stage63.log` is its output.

## Verdicts
| seed | last line | exit | calls (judge's n/n summed) | run, UTC | toolchain |
|---|---|---|---|---|---|
| 1 | `board_suite: 57 of 57 kernels PASS` | 0 | 490 of 490 | 12-02 23:59 - 12-03 02:42 | exit 0 |
| 2 | `board_suite: 56 of 56 kernels PASS` | 0 | 476 of 476 | 02:45 - 06:01 | exit 0 |
| 3 | `board_suite: 55 of 55 kernels PASS` | 0 | 464 of 464 | 06:04 - 09:45 | exit 0 |
| 4 | `board_suite: 51 of 51 kernels PASS` | 0 | 417 of 417 | 09:48 - 13:02 | exit 0 |

`cells/verify/toolchain.sh` with `TC` set to the a13 tree printed sha256 8f2034454667923f and "ok" on all ten
fingerprint lines, before each seed (`seedS/toolchain.txt`).

Every one of the 219 rebuilds printed `OK` at its spec's sdf and trimmed fasm md5 (`seedS/kernels/*/rebuild.txt`; the
pairs are in `routes.tsv`). Since `board_rebuild.sh` refuses a route whose md5s differ, no route was judged on a
different route than the one the farm judged. Every `oracle.err` is empty.

## Against the prediction (written 2026-12-02 23:52 UTC before any run): 219 of 219 PASS, 490 / 476 / 464 / 417 calls -- exactly that
No route failed, hung or was not run. So there is no silicon counterexample to the patched nextpnr's routes: every
judged flow v16 route passes, as did every judged v14 route (items 53-53d, 62).

**22 routes under 83 MHz on nextpnr's pin-inclusive report** (the item's list: divmods_s1 ... while_loop_3_s4): all 22
PASS, the same as the other 197. On silicon the pin-inclusive STA's worst path was not one the bench exercises, for
these 22 either. Their judge lines are in `routes.tsv`.

**Ring ratio** (August ring route, `RO_FORCE=1`, this die against August), before the first run and after each: **0.9243**
(23:56), **0.9241** (02:42), **0.9245** (06:01), **0.9247** (09:45), **0.9242** (13:02). The die stayed inside 0.9241-0.9247
over 13 hours.

The per-call latencies against the measured-band GLS are research's step (farm request mb_v16). Every board.log is here
for it.

## Notes
- **Build-log lane names.** For six routes the rebuild's lane is not `bq_<kernel>_<seed>` but the spec's seed plus
  100: horner_s2, spmv_s2, while_loop_3_s2 (lanes `bq_*_102`) and ipow_s4, single_loop_s4, while_loop_3_s4 (lanes
  `bq_*_104`); each `rebuild.txt` names its lane. My first copy of their `build.log` and `build.txt` took the
  `_s2` / `_s4` lanes, which hold item 62's older v14 builds. I found it from the file dates and re-copied all 219
  from the lane each `rebuild.txt` names; every `build.log` here is from this session. Nothing the judge read was
  affected.
- 47 routes have no `trim.log`: their specs record no trims, so `board_rebuild.sh` skips its trim step for them.

Files:
- `seedS/board_suite.log` is `~/board_suite_v16sS.log`.
- `seedS/toolchain.txt`.
- `seedS/kernels/<route>/`: board_suite's own output (`board.log` the xsdb run, `judge.txt`, `exp.txt`,
  `memexp.txt`, `rebuild.txt`, `oracle.err`) and the rebuild's `build.txt`, `build.log` and `trim.log`.
- `routes.tsv`: route, judge line, sdf md5, trimmed fasm md5.
- `ring-<when>/`: `measured.tsv`, `measure.log`, `ratio.txt`, `raw/`.
- `stage63.sh`, `stage63.log`, `common.sh`.
