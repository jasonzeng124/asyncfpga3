#!/bin/bash
#CLUSTER array=1-10 cores=2 mem=16G time=120
# mt_ab (prepared by helper memtree, filed by research 2026-12-22 05:1x UTC): the tree port's decoupling (valslow M3) and pre-loop stores in
# the loop token (valslow M2), research/data/memtree/README.md: the change, why it is right in principle, its guards
# (HYPOTHESES until formal answers research/ONCALL/formal.md 2026-12-22 03:48), the emission diff (exactly
# test_memory_10 / 12 / 18 change), RTL, and the PREDICTION, all written before any result of this request.
# Task N = line N of research/data/memtree/tasks.txt ("kernel seed set arm"): 1-8 the M3 arm (flow v30's suite_x4.sh step
# with research/data/memtree/mt3.patch committed in a private worktree of the task; test_memory_10 / 18 x seeds 1-4),
# 9-10 one ctl task per kernel (seed 1, no patch: does today's checkout rebuild v30's recorded build?). Lines 11-15
# (test_memory_12, M2) are held.
# Body research/data/memtree/mt_ab.sh = research/data/ffmem/ffm_ab.sh with the patch, the arm checks and built_from.txt
# changed (lane head, shipped netlist's toklink / slt_ counts).
# cores=2 mem=16G as val_build; time (180 in the draft, 120 after the local check below): val_build_s1's tasks for these kernels took 7-17 min (x2), the local u4 run of
# test_memory_12 (ffm_ab2 task 53) ~35 min with both forms; 3x the longest form-inclusive run, rounded up.
# PREDICTION: research/data/memtree/README.md (M3: test_memory_10 / 18 ratio 0.95 each; no PASS / EQUIVALENT / clean rule lost).
# LOCAL CHECK (2026-12-22 05:07 UTC): task 1 (test_memory_10 s1, arm mt, MT_PATCH=mt3.patch) run as the farm runs it (fresh
# worktree at b0f9e812bf, no build/frontend, TASK / OUT / RUNS set): PASS 4/4, EQUIVALENT, rule clean, ships x2, sdf
# 60491e29, lat_call_sum_ns 990 vs v30 1014 (0.976); lane head 577f734a3a = HEAD^ + mt3.patch (local only); every route
# netlist 1 toklink, 93 slt_; wall 23.2 min. time=120 = ~3x the slowest form-inclusive run seen (tm12 u4 ~35 min).
# READ: result.txt per task (suite_x4.sh's shipped line with form=) and built_from.txt, against the build task each
# research/data/validation/specs/x2/K_sN.spec header names.
# PILOT RESULT before filing (research/data/memtree/README.md "Local pilots"): test_memory_12 s1 under M2 regressed
# (432 vs 378 ns, one seed), so file M3 alone first: export MT_PATCH=mt3.patch and keep only the test_memory_10 / 18
# lines of tasks.txt (and their ctl lines); M2 waits for a GLS trace of that route.
export MT_PATCH=${MT_PATCH:-mt3.patch}
exec bash research/data/memtree/mt_ab.sh
