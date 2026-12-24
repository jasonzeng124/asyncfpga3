# Edge-search replay (owner 2026-12-21 21:20 UTC, "the edge searches: fewer runs for the same edge")

Analysis only, no simulation: both of today's edge searches replayed on every recorded farm task, then alternative
policies replayed on the same recorded outcomes. Made 2026-12-21 21:3x-22:0x UTC by a helper of the research agent;
inputs: origin/claude/cluster at 1577c9f3cf (25197 result files: every dynedge38_* / val_dyn_* task's sweep_sorted.tsv /
edge.txt / result.txt / log.txt, every tfedge_* / ouredge38_* / u8edge_* / val_edge_* task's rows.tsv / result.txt /
ladder.txt). fetch.py pulled them (its path list req.txt -- 1.5 MB, not kept -- was every such path under results/);
replay.py = both searches as coded + every policy; analyze.py -> analyze.out (every number below); dyn_tasks.tsv /
our_tasks.tsv / dyn_scan_pertask.tsv per task; validate*.py check the replay against the record.

## Today's searches replay exactly
- Dynamatic (research/tools/dyn38/edge38.sh at 8acc13adfc; search logic unchanged at HEAD): 350 of 354 tasks (run set,
  EDGE, FIRST_FAIL). Excluded: dynedge38_u8bf/10 (64 ERROR rows = the judge failed; rerun as u8bfm/10). **Not
  reproduced: the 3 RESUMED tasks** (dynedge38_u8r/8 varshift s3, u8rr/6 quadrec s2, u8rt/9 quadrec s3): a restart does
  not continue the interrupted search's iteration (see resume_gap.txt).
- Ours (research/tools/ouredge/edge_task.sh): 966 of 966.

## Cost today
- Dynamatic, 350 tasks: 15031 runs, 646.9 vvp core-h (ladder A 6504 runs / 315.8 core-h; 25 ps refinement META 0 / 1 / 2
  3597 / 2525 / 2055 runs, 327.1 core-h; negative control 350 runs / 4.1 core-h); median 39 runs a task (18-139). Per
  task: v16 1.23 core-h, v20 1.25, u4 1.83, u8 8.25, val 3.15.
- Ours, 966 tasks: 7876 runs (966 ship, 4926 rungs at META 0, 1984 at META 1 / 2, 29 STOPPED); median 7 a task; EDGE at
  ke on 444, within the first 9 rungs on 941.

## Floors: a search that returns today's edge exactly cannot save much
- Dynamatic: any exact policy needs at least 11759 runs / 539.1 core-h (-22 % runs, -17 % core-h).
- Ours: today's 7876 is within 3.4 % of its floor (7611).
- **So the owner's 2-3x must come from the per-run simulation, not from the search.**

## Non-monotone outcomes (why bisection is not exact)
- Dynamatic: 4 tasks have a grid point passing at META 0 below the first failing grid point (iir s2, share_test_1 s2,
  single_loop s1, iterative_sqrt s2 u8bfm); 42 have a META-0 pass below the top-most META-0 failure; 13 pass all three
  METAs at a period just below one that failed. META 1 / 2 move the edge on 192 of 350 tasks (10-185 ps): they cannot
  be dropped. Of 2525 periods passing META 0 that ran META 1 / 2: 470 failed META 1, 202 more failed META 2.
- Ours: 4 tasks with a META-0 pass below the first failing rung; META 1 / 2 moved EDGE up on 19 of 966.

## Policies (Dynamatic; against 15031 runs / 646.9 core-h / 188.1 h search latency)
| policy | exact by construction | edge differs | runs | core-h | latency |
|---|---|---|---|---|---|
| refinement window walked top down, 4 a batch, runs below a failure killed | yes | 0 / 350 | -12 % | -9 % | -15 % |
| the same, 1 at a time | yes | 0 | -16 % | -12 % | +78 % |
| ladder starts at 1.0 x STA (no failure above 1.0 x STA in 1750 recorded runs) | no | 0 | -11 % | -12 % | -10 % |
| 1.0 x STA start + window walk | no | 0 | -23 % | -22 % | -25 % |
| window bisection | no | 2 (quadrec s3 u4s, ipow s3 v20s) | -27..-31 % | | |
| META 1 / 2 on the final candidate only | no | 9-11 (all LOWER edges) | -18 % | | |
| ladder bisection | no | decided on 126 of 350 (rest needs unrecorded runs); diverges on share_test_1 s2 / iir s2 | | | |
| start from the previous flow's edge | no | 0 where decided, 71 undecidable; poor predictor (edge / STA moves by a median 0.068) | -7 % | | |
Window-walk gain by flow: u8 -24 % core-h, u4 -15 %, v20 -12 %, v16 -8 %, val -5 % (narrow windows on the long val tasks).

Ours: chain bisection decided on only 79 of 966 (unknown on the rest); a start at the previous flow's EDGE rung: no
mismatch on 799 decided, -13 % runs but -3 % simulated time (the skipped rungs are cheap passing runs).

## Stopping a run at its first failing call / batch (verdict and edge unchanged; a failing run's per-call lines shorter)
- Dynamatic: failing search runs are 99.7 of 646.9 core-h; on 113 local failing runs with per-call logs, 39-60 % of
  their simulated time came after the first failing call: about 30 core-h saved (bounds 0-60). Needs the host to check
  each call's result and cycles as it goes.
- Ours: failing runs are 16 % of runs but 37 % of simulated time (a hung batch runs to its timeout; the bench does not
  stop at a HANG): stopping at the first failing batch cuts ~17 % of simulated time (~94 of 609 h), at the first HANG ~13 %.
- Ours, outside the policy: META 1 / 2 runs (25 % of runs) rebuild decode / SDF / compile / equivalence for the same
  netlist as META 0's; reusing them could save up to ~4 % of task wall (not measured per run).

## Recommendation (helper's; not adopted yet)
1. Dynamatic: walk the refinement window explicitly top down (exact, -9 % core-h, -15 % latency; x8 -24 / -26 %), written
   so that a resumed task re-derives its order and cannot inherit a half-finished iteration.
2. Both: stop a run at its first failing call / batch, once it is decided whether a failing run's shorter per-call lines
   meet the bar "same per-call lines".
3. A ladder start at 1.0 x STA is exact on the record but not by construction: the owner's call.
4. Not: bisection, META 1 / 2 on the candidate only, a start from the previous flow's edge.
