#!/bin/bash
#CLUSTER array=1-56 cores=2 mem=16G time=720
# divack_ab (prepared by helper divack 2026-12-22, FILED by research 2026-12-22 ~10:4x UTC; time 720: prime's control alone
# took 5:05 on the farm and suite_x4 may build two forms; earlier wording follows:
# files it): the divider-ack A/B (research/data/divack/README.md: the change, why it is right in principle, the model
# check, which kernels it changes, the kernels chosen and the PREDICTION, all committed before any arm result).
# Owner 02:05: the validation set's findings are flow work (if_loop_3's mux line); 02:00: time only the kernels a change
# changes (here every kernel with a divider that the flow builds: 7, so no sample).
# Task N = line N of research/data/divack/tasks.txt ("kernel seed set arm"): 1-28 the arm (flow v30's suite_x4.sh step
# with research/data/divack/divack.patch committed in a private worktree of the task; 5 suite + 2 validation kernels x
# seeds 1-4), 29-56 the ctl arm (the same checkout, no patch) on every (kernel, seed): 29-35 seed 1, 36-44 seeds 2-4 of
# divmods / divmodu / test_divui, 45-56 seeds 2-4 of digitdiv / digitsum / if_loop_3 / prime.  The ratio is dvk / ctl of
# THIS request (HEAD has M3 and will likely have ffm, which alone takes if_loop_3 to ~0.55 of v30).
# Body research/data/divack/divack_ab.sh = ffm_ab.sh's (the same toolchain checks, v30 code checks and export line);
# built_from.txt records each lane's head, its uhold / ack_cut lines and the shipped netlist's LUT6_2 uhold count.
# cores=2 mem=16G as ffm_ab2 / val_build; time=720: prime's v30 build took 5:05 on the farm (3x > 720); the local
# pilot of task 17 (test_divui s1 dvk, run as the farm would) took 24 min.
# PREDICTION (dvk / ctl, research/data/divack/README.md): if_loop_3 0.30 with ffm landed, 0.17 without (restated 08:2x
# after the s1 pilot); prime 0.55 (amended 06:4x from 0.65, before any build with the corrected patch); the five suite
# dividers 1.00; no PASS / EQUIVALENT / clean rule lost.
# READ: result.txt per task (suite_x4.sh's shipped line with form=), dvk against ctl of the same (kernel, seed).
exec bash research/data/divack/divack_ab.sh
