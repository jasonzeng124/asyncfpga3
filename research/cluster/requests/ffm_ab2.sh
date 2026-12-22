#!/bin/bash
#CLUSTER array=1-85 cores=2 mem=16G time=720
# ffm_ab2 (research, 2026-12-22 03:04 UTC; ffm_ab withdrawn unrun, see below): the memory fast-fall A/B (research/data/ffmem/README.md: the change, why it is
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
# WHY ffm_ab2: ffm_ab (filed 02:29, withdrawn unrun at 03:04 while "waiting") applied ffm.patch to the task's checkout
# without committing it. The flow builds every route in a lane worktree checked out at HEAD (research/tools/fifteen/
# lane2.sh), so its routes would have been v30's: its local pilot (test_memory_10 s1, the patched tree) built v30's sdf
# 0fbdbc2d byte for byte. ffm_ab2's body commits the patch in a private worktree first (as rebuild_prefix.sh) and writes
# built_from.txt (the lane's head, bdc's line, the shipped netlist's RFAST count) so an arm that did not build the arm
# shows it.
# LOCAL CHECK: task 53 (test_memory_12 s1, set v, arm ffm) through this body at the filing head: the lane's head is the
# local ffm.patch commit and its netlist carries RFAST (see the filing commit's journal entry); task 69 (fill s1, ctl)
# ran through the first body (same ctl path) in a worktree.
# READ: result.txt per task (suite_x4.sh's shipped line with form=), against ours_v30.tsv / ours_val.tsv lat_ship.
exec bash research/data/ffmem/ffm_ab.sh
