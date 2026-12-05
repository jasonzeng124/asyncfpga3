# Idle-time list I1, repeat 3: the two margin ladders again, 2026-12-05 19:35-19:59 UTC: neither edge moved (collatz passes at 4, fails at 3; collatz64 passes at 7, fails at 6)

BOARD-QUEUE's idle-time list, item I1: items 54 and 55, their commands as written there and rebuilt the same way, `XRAY_DB`
set; `stage_i1.sh` is the exact sequence (repeat 2's script with this session's folder), `stage_i1.log` its output. Run tree
d5c0ba1580 (claude/research). This is repeat 3 of at most 3 (repeat 2 ran 2026-12-04 22:41-23:07 UTC, about 21 h earlier); I1 is
now used up. `toolchain.txt`: native nextpnr sha256 6460a0773a673b7d, `cells/verify/toolchain.sh` exit 0.

Both base rebuilds exit 0 at their specs' routes (collatz v14 s1: sdf 2a5c5247, trimmed fasm 90341a4b; collatz64 v10 s1:
sdf de88e329, trimmed fasm 9b93469d), the same as repeats 1 and 2; every `margin_step.sh` line printed the fasm md5 its item lists
(a mismatch would have stopped the step as NOT RUN; none did).

## The STEP lines (exit 0 = PASS on all calls)
- **Item 54** (flow v14 collatz s1, UCMPI2): 9 / 7 / 5 / 4 PASS 17/17; **3 / 2 / 1 FAIL 2/17**. The judged bits once more (step 9
  again) PASS 17/17. Edge: last passing step **4**, first failing step **3**. At 64 transactions per call step 4 PASSes 17/17; at
  8 per call step 3 FAILs 2/17 (1 of 8 runs completes).
- **Item 55** (flow v10 collatz64 s1, UCMPI2): 13 / 11 / 9 / 8 / 7 PASS 18/18; **6 / 5 / 3 FAIL 2/18**. Step 13 again PASS 18/18.
  Edge: last passing step **7**, first failing step **6**. At 64 per call step 7 PASSes 18/18; at 8 per call step 6 FAILs 2/18.

## Against the prediction ("the edges do not move"): right, a third time
All 15 steps give the same verdicts as the first run and repeats 1 and 2, with the same last-pass / first-fail steps on both
ladders. Ring ratio (August ring route, `RO_FORCE=1`): **0.9241** (start), **0.9240** (between the ladders), **0.9241** (end),
against 0.9246 / 0.9244 / 0.9242 in repeat 2 and 0.9237 / 0.9236 / 0.9237 in repeat 1. The die moved about 0.1 % across the three
repeats and the edges did not, so this says nothing about a larger move.

## Files
`item54/`, `item55/` (per step: `board_*.log`, `judge_*.txt`, `margin_step_*.txt`, `md5_*.txt`, `trim_*.log`; the base rebuild's
`rebuild_base.txt`, `base_build.txt`, `base_build.log`, `base_trim.log`), `ring-start/`, `ring-mid/`, `ring-end/` (measured.tsv,
measure.log, ratio.txt, raw/), `toolchain.txt`, `stage_i1.sh`, `stage_i1.log`, `common.sh`.
