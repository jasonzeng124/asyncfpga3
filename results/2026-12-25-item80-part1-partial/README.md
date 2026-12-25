# Item 80 part 1, partial: 125 of 158 routes PASS, 33 NOT RUN (cut by a memory kill, then stopped on Jason's park order) (2026-12-25 17:20 - 21:38 UTC)

BOARD-QUEUE item 80 (queue blob 430b5db6), tree a9aadd377b, `PART1.txt` (158 routes), BQ_NRUNS=64, TC = the desk's m13 (`BD_NPNR_REQUIRE=a21`, toolchain.sh exit 0 in `rings_resume/toolchain.txt`), vector files OK, BUILD 31767cc1c3 commit OK. Commands: `stage80.sh 1 collatz_s2` (first run), `stage80b.sh` (resume of the unjudged routes, list in `p1b_routes.txt`).

## Outcome
**125 of the 158 routes judged PASS (13948 calls, 892672 transactions); no FAIL, no HANG. 33 NOT RUN.** The suite never printed its closing lines ("rebuild sample", "N of N kernels PASS") in either run, so the item's pass line was not reached. Predicted: 158 of 158 PASS in ~5.8 h (range 194-196 of 196 over the whole item).
- **First run (17:20 - ~18:42 UTC):** killed by the system's memory reaper (the desktop ran low on memory because of other projects' processes) after 118 routes were judged and while `gather_s4` was running. Log: `board_suite_v34c_p1_first.log`, `stage80_p1_first.out`. The killed `gather_s4` is in `killed_partial/gather_s4_first_run/`. No closing ring was run for this run.
- **Resume (20:59 - 21:38 UTC):** the 40 routes without a judge.txt (`p1b_routes.txt`), same BQ_OUT. `gather_s4` was rerun from scratch and PASSED 109/109. After 7 routes (gather_s4, if_loop_1 s1-4, if_loop_2 s1-2) it was stopped (21:32, `stop_suite.sh`: the suite and its children only, `exit 143`) because Jason parked this agent. `if_loop_2_s3` was running then: `killed_partial/if_loop_2_s3/` (no judge.txt).
- **NOT RUN: 33 routes** (the last 32 of `p1b_routes.txt` after `if_loop_2_s2`, plus `if_loop_2_s3`, which was cut). For research to re-file.
- All 125 PASS lines are in `kernels/*/judge.txt`.

## Rebuild sample
`collatz_s2` (first run): `kernels/collatz_s2/rebuild.txt`: sdf c7f3f57c, trimmed fasm 8f6b8c41, BITCFG 62c42b51, the item's three values (REPRODUCED). Every route ran the shipped bits (`bitcheck.txt`).

## Rings
August ring: **0.9248 before the first run** (`rings_first_run/`), **0.9252 before and 0.9248 after the resume** (`rings_resume/`). FCLK0 ring, host / FCLK0 median: 1.000025 (p1a), 1.000032 (p1c), 1.000031 (p1d), 32 windows each; p1d's range is wider (0.999379-1.000482).
