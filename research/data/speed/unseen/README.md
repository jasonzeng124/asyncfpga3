# What the "unseen" CPU is on a trip-type task (owner 2026-12-21 21:20 UTC: "find out what it is first")

A helper of the research agent made this, 2026-12-21 23:28-00:47 UTC (the traced run) and after. The task traced was
u8b_v30/18 (lfsrfind s4 x8, flow v30 at fd16ae50ad), run locally exactly as the farm runs it (JOBS=2,
COMPILE_SLOTS=1), with npnr_a18 8eb763d9512916cd; toolchain.sh passed. **Its result line was byte-identical to the
farm's** (sdf 501e0bb6, P=93237), so the tracer did not change the result. Kept here: tools/ (the tracer and the
analysis), proto/ (the race_find prototypes, phase_prof2.py), an/ (the breakdowns; lives.tsv.gz = every process),
phases_local.txt. Nothing in the tree was changed.

## Tracer
- No ptrace here (yama ptrace_scope=2, no strace), so an LD_PRELOAD logger (tools/proclog.c) records every exec (time,
  pid, ppid, argv), every fork, and each process's exact CPU at exit. It reads only PROCLOG_FILE from the environment.
- On a known workload it saw 132 / 132 processes and 0.947 of the CPU. On the task it saw 7536 processes and 0.981 of
  the reaped-children CPU (6076.8 of 6197.5 s). The rest is exit teardown (~16 ms a fork) and 50 `strings -a` killed
  by SIGPIPE.
- phase_prof's own accounting holds: sampled 3754 + unseen 2433 = 6187 CPU-s against a true 6187.4.
- Locally, CPU was 1.59x and wall 2.25x the farm's (load ~70), so the unseen share was 39 % here against 57 % on the
  farm (slower processes live longer and get sampled). Re-weighted to farm speed: 44-48 %, with the same ranking.

## Breakdown (local trace)
| source | processes | CPU-s | unseen CPU-s (2 s model) | share of unseen | median life |
|---|---|---|---|---|---|
| corner_audit.py's forked children | 4023 | 2314 | 1705 | **74 %** | 0.68 s |
| - under size_step.sh (18 calls) | 2789 | 1559 | 1181 | | |
| - under auto_size.sh rule() (8 calls) | 1234 | 754 | 524 | | |
| race_mc.py, one per race | 560 | 1018 | 483 | **21 %** | 2.00 s |
| other python3 | 192 | 1735 | 72 | 3 % | |
| other binaries | 2218 | 1000 | 30 | 1 % | 0.00 s |

- **Interpreter and exec start-up is negligible:** 752 python3 processes cost 9-25 CPU-s a task (python3 -c pass 12 ms;
  with the usual imports 33 ms); 2218 other execs cost ~3 CPU-s.
- Fork mechanism cost (a replay of round 1's two corner_audit calls, outputs equal to the flow's): the child's system
  time is 11.8 % of fork CPU (median 37k copy-on-write faults, ~145 MB copied), and exit teardown + the parent's fork()
  add ~15-16 ms each (proto/forkbench.py, 766 MB heap). That is ~100 ms a fork, ~15 % of fork CPU.

## The loops
1. corner_audit's forks: research/tools/ca_fast.py:1103 (os.fork) / :1124 (os.wait3) in Pool.run. They come from
   corner_audit.py:1411-1413 (per-line sensitivity runs, CA_JOBS at a time) and :1536 (verify runs via run_worker :1171,
   **one at a time**). corner_audit runs under inplace/size_step.sh:28-34 (both bands, every sizer round) and
   auto_size.sh rule().
2. race_mc per race: research/tools/race_find.py:111 runs one `subprocess.run(race_mc.py)` per race, serially. It is
   called from size_step.sh:39 and auto_size.sh:685. Each run re-reads arcs.tsv and routed.json (~0.31 s) plus imports
   (~0.03 s), and on a 2-core task the second core sits idle.

## What follows
- **The rule is a much bigger share of these tasks than the phase tables show.** Counting its fork CPU back into the rule:
  task 18 ~55 % of CPU (not 15 %), tripfuse_a ~48 % (34 % sampled), tripcut_a ~47 %, u8b_v30 ~67 %. This rests on task
  18's mix; on the farm, unseen correlates with rule CPU at 0.78-0.85 across the trip tasks. So the rule levers
  (research/data/speed/rule/: rulefast7 v3, reuse across rounds, tighten.walk in C) weigh more than estimated there.
- **race_find in-process** (proto/race_find_inproc.py + race_mc_lib.py: load once, run per race), measured on round 3 (80
  races):
  - race.txt and all 80 spec files byte-identical; CPU 143.8 -> 112.9 s (-21.5 %);
  - with 2 forked workers (race_find_par.py), also identical: wall 205 -> 78 s;
  - per task 18 at farm scale ~-150 CPU-s and ~-330 of 2121 s wall (-16 %);
  - per campaign: u8b_v30 -2.4 core-h (-5 %), tripfuse_a -10.8 (-2.9 %), tripcut_a -8.6 (-2.8 %), val_build -2.3 (-1.1 %);
  - race_find.py / race_mc.py are in no memo key (rck_key, stk_key, dck_key checked).
  - Checked on ONE input only: the bar needs every suite kernel and both sides. On race_mc's error path the stderr text
    would differ.
- Rule forks: ~85 % of their CPU is real rule work. Removing the fork mechanism (<= ~15 %) would need ca_fast's
  forked-run memo entries rolled back after each run (ca_fast.py:194-215). Not prototyped; an upper bound of 1-3.5 %
  of campaign core-hours.
- **phase_prof.py has two problems** (proto/phase_prof2.py fixes both; not adopted):
  1. unseen hides the rule's forks. A reaped_s column charges each sampled parent's growth in reaped-children CPU to the
     parent's phase: on a corner_audit replay, 65 of 88 unseen CPU-s went to the rule.
  2. a double count at the end: the final 'live' term re-adds processes that ended after the last sample and were
     already reaped (a 10.1 CPU-s job read as 19). At most 2.6 CPU-s on task 18.

## Not shown
One task, run once on a loaded node; the farm-speed mix is a model, not a farm trace. No tripfuse_a or val_build task was
traced: their figures scale task 18's mix. The unseen model assumes CPU spreads evenly over a process's life.
