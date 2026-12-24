#!/bin/bash
#CLUSTER array=2-16 cores=2 mem=32G time=720
# u8_v30 (FILED 2026-12-17 by research, at the research job's end): the x8-unroll A/B (research/data/unroll8/README.md,
# PREDICTION written before any x8 build) for the tasks that did not end locally. The body is research/data/unroll8/
# u8_v30.sh, unchanged (task = 4 x (seed - 1) + kernel index over countloop / fold64 / quadrec / varshift), run here by
# exec so that the farm runs exactly what the local part ran (research/data/unroll8/results_local.txt: task 1, countloop
# s1, PASS 4 / 4 rule-clean EQUIVALENT, lat_call_sum_ns 2208 against v29's x4 2484).
# cores=2: the body sets CA_JOBS=2 DRAW_JOBS=2. mem=32G: fold64's x8 in-place sizer runs two corner_audit.py at once, ~8 GB
# each locally (an out-of-memory kill there silently gives another sdf). time=720 (the maximum): locally fold64 s1 and
# quadrec s1 outlived a 6 h limit on a contended 16-CPU job (fold64's sizer ~35 min a round); 3x that is above 720.
# LOCAL CHECK: the same body ran locally at 8264b06603 (tasks 1-6; task 1 PASS; 2 / 3 timed out at 6 h; 4 / 5 / 6 stopped); this file
# itself at e412ee1d56 with TASK=2 (17:37 UTC): task line, fixture md5 67bfdb89 = its memo row, nextpnr 8eb763d9512916cd,
# toolchain.sh ok, auto_size started; then stopped.
# HOW THE RESULTS ARE READ: each task's result.txt line against research/data/unroll8/control_v29.txt (suite_x4.sh's rule:
# PASS, rule-clean where the control is, lat_call_sum_ns strictly smaller).
exec bash research/data/unroll8/u8_v30.sh
