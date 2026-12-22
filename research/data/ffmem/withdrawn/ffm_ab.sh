#!/bin/bash
#CLUSTER array=1-85 cores=2 mem=16G time=720
# ffm_ab (research, 2026-12-22 02:29 UTC): the memory fast-fall A/B (research/data/ffmem/README.md: the change, why it is
# right in principle, which kernels it changes, the sample chosen by kind and the PREDICTION, all committed before any arm
# result). Owner 02:05: the validation set's findings are flow work; 02:00: time only the kernels a change changes (here
# every kernel with a memory port), a sample by kind when many change.
# Task N = line N of research/data/ffmem/tasks.txt ("kernel seed set arm"): 1-68 the arm (flow v30's suite_x4.sh step with
# research/data/ffmem/ffm.patch applied inside the task's checkout; 11 headline kernels and 6 validation kernels x seeds 1-4),
# 69-85 one ctl task per kernel (seed 1, no patch: does today's checkout rebuild v30's recorded route?).
# Body research/data/ffmem/ffm_ab.sh = u8_v30.sh's / vbuild.sh's (the same toolchain checks, v30 code checks and export
# line), with suite_x4.sh in place of suite_one.sh so each kernel's forms are tried as the flow tries them.
# cores=2 mem=16G as val_build / the v27 suite; time=720: val_build's longest tasks took 5.1 h, 3x is above the cap.
# PREDICTION: research/data/ffmem/README.md (if_loop_3 0.55, the 37's 0.99, test_memory 0.92; no PASS / EQUIVALENT /
# clean rule lost).
# LOCAL CHECK: tasks 53 (test_memory_12 s1, set v, arm ffm: patch applied, u4 fixture placed, bdc "link fast fall 1")
# and 69 (fill s1, set h, arm ctl: "link fast fall 0") through this body in worktrees at the filing head, both into
# suite_x4.sh's first route; their results go into the journal when they finish.
# READ: result.txt per task (suite_x4.sh's shipped line with form=), against ours_v30.tsv / ours_val.tsv lat_ship.
exec bash research/data/ffmem/ffm_ab.sh
