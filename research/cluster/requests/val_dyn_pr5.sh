#!/bin/bash
#CLUSTER array=19 cores=8 mem=32G time=180
# val_dyn_pr5 (research, FILED 2026-12-23T17:39:36Z from claude/research, parent 072eff205d): prime s2's Dynamatic GLS edge
# (research/data/validation/tasks_dyn.txt line 19) at the CURRENT tool pin (research/tools/dyn38c/pin38.sh: ea374ddf62, tag
# g0f0c8cdc, the generator). The body is the same as val_dyn_pr..pr4's (vdynr.sh around vdyn.sh). Image nextpnr 6e5d224472232d5d.
# Why: val_dyn_pr3 (the old pin, 8acc13adfc's vvp, ~10000 s per run) stopped at 690 min for the third time, with one run left.
# Its 61 rows cannot be resumed here: the state dir carries the pin tag, and edge38's cache refuses another pin's rows. So this
# task starts fresh in val_prime_s2_x2_g0f0c8cdc.
# Evidence the pins agree on this route: research/data/validation/prime_s2_xpin/ (60 shared rows, the same verdict on every one).
# START-TEST by research at 1aa177f1d4 (the same body; HEAD since then changed only journal / docs / this file):
# /tmp/bot/tmp/st5, VR_TAG=st5, J=4.
#   - The rebuilt route id equals the old state's: fasm 523301d3, sdf 28487198 (build dir -> @W@).
#   - Rows run at 71 s each and are saved, with simulator checkpoints, under the tagged st5 state dir.
#   - First rows: 16270 / 14100 m0 PASS.
# time 180 = about 3x helper ckpt's local run of this task at this pin (69 runs, sim_wall 3346 s at J=2, plus the build).
# cores 8 / mem 32G as before.
# PREDICTION (research, 17:35Z, before this start-test): status=OK, edge 6745, first fail 6720, ratio 0.622, and the same
# verdicts as helper ckpt's m1 on all 69 rows. Prime's Dynamatic seeds are then s1 6700 / s2 6745 / s3 6770 / s4 5875 ps.
RQ=val_dyn_pr5 exec bash research/data/validation/vdynr.sh
