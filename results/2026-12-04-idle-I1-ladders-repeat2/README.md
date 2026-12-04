# Idle-time list I1, repeat 2: the two margin ladders again, 2026-12-04 22:41-23:07 UTC: neither edge moved (collatz passes at 4, fails at 3; collatz64 passes at 7, fails at 6)

BOARD-QUEUE's idle-time list, item I1 (claude/research 62c5c4a4fc, run tree 50fb7d3233): items 54 and 55, their commands as
written there and rebuilt the same way, `XRAY_DB` set; `stage_i1.sh` is the exact sequence (repeat 1's script with this
session's folder), `stage_i1.log` its output. This is repeat 2 of at most 3; repeat 1 ran 2026-11-30 18:45-19:11 UTC (4 days
earlier). `toolchain.txt`: native nextpnr sha256 6460a0773a673b7d, `cells/verify/toolchain.sh` exit 0. The queue was
empty for about a day, so the idle list ran.

Both base rebuilds exit 0 at their specs' routes (collatz v14 s1: sdf 2a5c5247, trimmed fasm 90341a4b; collatz64 v10 s1:
sdf de88e329, trimmed fasm 9b93469d), the same as repeat 1; every `margin_step.sh` line printed the fasm md5 its item lists.

## The STEP lines (exit 0 = PASS on all calls)
- **Item 54** (flow v14 collatz s1, UCMPI2), 22:41-22:52 UTC: 9 / 7 / 5 / 4 PASS 17/17; **3 / 2 / 1 FAIL 2/17**. The judged bits
  once more (step 9 again) PASS 17/17. Edge: last passing step **4**, first failing step **3**. At 64 transactions per call
  step 4 PASSes 17/17; at 8 per call step 3 FAILs 2/17.
- **Item 55** (flow v10 collatz64 s1, UCMPI2), 22:55-23:07 UTC: 13 / 11 / 9 / 8 / 7 PASS 18/18; **6 / 5 / 3 FAIL 2/18**. Step 13
  again PASS 18/18. Edge: last passing step **7**, first failing step **6**. At 64 per call step 7 PASSes 18/18; at 8 per call
  step 6 FAILs 2/18.

## Against the prediction ("the edges do not move"): right, again
All 15 steps give the same verdicts as the first runs and repeat 1, and the same last-pass / first-fail steps on both
ladders. The die was at a slightly different operating point: ring ratio **0.9246** (start), **0.9244** (between the
ladders), **0.9242** (end), against 0.9237 / 0.9236 / 0.9237 in repeat 1 (about +0.1 %). That is a small move, so this
repeat says the edges do not move across about 0.1 % of ring ratio; it does not test a large move.

## Files
`item54/`, `item55/` (per step: `board_*.log`, `judge_*.txt`, `margin_step_*.txt`, `md5_*.txt`, `trim_*.log`; the base rebuild's
`rebuild_base.txt`, `base_build.txt`, `base_build.log`, `base_trim.log`), `ring-start/`, `ring-mid/`, `ring-end/` (measured.tsv,
measure.log, ratio.txt, raw/), `toolchain.txt`, `stage_i1.sh`, `stage_i1.log`, `common.sh`.
