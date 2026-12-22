#!/bin/bash
#CLUSTER array=1-35 cores=2 mem=16G time=720
# divack_ab (PREPARED by helper divack 2026-12-22, NOT filed; the research agent sets time from status.txt history and
# files it): the divider-ack A/B (research/data/divack/README.md: the change, why it is right in principle, the model
# check, which kernels it changes, the kernels chosen and the PREDICTION, all committed before any arm result).
# Owner 02:05: the validation set's findings are flow work (if_loop_3's mux line); 02:00: time only the kernels a change
# changes (here every kernel with a divider that the flow builds: 7, so no sample).
# Task N = line N of research/data/divack/tasks.txt ("kernel seed set arm"): 1-28 the arm (flow v30's suite_x4.sh step
# with research/data/divack/divack.patch committed in a private worktree of the task; 5 headline + 2 validation kernels x
# seeds 1-4), 29-35 one ctl task per kernel (seed 1, no patch: does today's checkout rebuild v30's recorded build?).
# Body research/data/divack/divack_ab.sh = ffm_ab.sh's (the same toolchain checks, v30 code checks and export line);
# built_from.txt records each lane's head, its uhold / ack_cut lines and the shipped netlist's LUT6_2 uhold count.
# cores=2 mem=16G as ffm_ab2 / val_build; time=720 is a placeholder (val_build's longest task 5.1 h): set it to ~3x
# these kernels' own history before filing.
# PREDICTION: research/data/divack/README.md (if_loop_3 0.30, prime 0.65, the five headline dividers 1.00; no PASS /
# EQUIVALENT / clean rule lost).
# READ: result.txt per task (suite_x4.sh's shipped line with form=), against the v30 build task's lat_call_sum_ns.
exec bash research/data/divack/divack_ab.sh
