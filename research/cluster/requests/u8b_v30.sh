#!/bin/bash
#CLUSTER array=9,12,13,14,16,17,18,19 cores=2 mem=32G time=720
# u8b_v30 (FILED 2026-12-20 by research, near the research job's end): the u8b x8 A/B (research/data/unroll8/README.md
# "u8b", PREDICTION written before any build) for the tasks that will not run locally. The body is research/data/unroll8/
# u8b_v30.sh, unchanged (task = 5 x (seed - 1) + kernel index over horner / iterative_sqrt / lfsrfind / twoloops /
# xorshift), run by exec so the farm runs exactly what the local part ran. Tasks: 9 twoloops s2, 12 iterative_sqrt s3,
# 13 lfsrfind s3, 14 twoloops s3, 16 horner s4, 17 iterative_sqrt s4, 18 lfsrfind s4, 19 twoloops s4. Not here: 1-8, 10, 11
# (ended or running locally), 15 / 20 (xorshift s3 / s4: next in the local queue, ~1.4 h each).
# Flow code (bdc, cells, research/tools, kernels, cloud/fixtures) unchanged between the body's local runs (5582a3614d) and
# this filing. The farm's u8_v30 reproduced 5 of 5 local u8 routes byte for byte (sdf), so a seed gives the same route.
# cores=2: the body sets CA_JOBS=2 DRAW_JOBS=2. mem=32G: u8_v30's quadrec s3 met 2 oom_kill events at 32G on the farm
# (12-20); u8b's kernels are smaller (local reservations 8-18 GB). time=720: horner's local runs took up to 5.9 h on a
# contended 16-CPU job (3x is above 720).
# LOCAL CHECK: see the journal entry of the filing commit (this file, TASK=9, until auto_size starts).
# HOW THE RESULTS ARE READ: each task's result.txt line against research/data/unroll8/control_u8b.txt (PASS, rule-clean,
# lat_call_sum_ns strictly smaller), for the README's adoption rule.
exec bash research/data/unroll8/u8b_v30.sh
