# Item 44: the v10 suite on the board, 2026-11-29 05:06-07:10 UTC: 50 of 50 kernels PASS

BOARD-QUEUE item 44 (claude/research at 8333509189), run as written:

    research/tools/suite/board_suite.sh research/data/suite/board/suite_v10

on the board agent's native toolchain (nextpnr sha256 6460a0773a673b7d, every patch fingerprint ok; not 6e5d2244: a
different build of the same source and patches). Exit 0, last line **`board_suite: 50 of 50 kernels PASS`**. No kernel
was NOT RUN: every rebuild reproduced its recorded route (board_rebuild.sh checks the sdf and the trimmed fasm and
refuses otherwise; each kernel's `rebuild.txt` has its line).

The routes the item said to watch, all PASS:
- collatz64 18/18: formal's steer screen puts its loop-exit steer's tolerance at a path error of 8 %; formal B30's
  race-only adversary gets a wrong answer at kappa 0.10, and B32/B38's feeder race loses at 0.10.
- lfsrfind 10/10: B30 wrong at kappa 0.06 (structural slack -59 ps); B38 feeder race at 0.10.
- sqrtsub 13/13: B30 wrong at kappa 0.10.
- test_bitint (B38 feeder race at 0.10), twoloops (latch-fed race fails at 0.15), fill, if_loop_2 and dot2 (the
  thinnest by rule E, x < 0.07): all PASS.
So, as the item puts it, formal's adversary is pessimistic on this die, tonight, at kappa 0.10 for both race kinds.
That holds at tonight's operating point only: the same night the die runs 7.7 % faster than in August
(`../2026-11-29-ring128-aug-rerun/`), and a slower, warmer die is the direction that thins these races.

Files: `board_suite_v10.log` (the whole run), `kernels/K/{board.log, judge.txt, rebuild.txt}` per kernel.
