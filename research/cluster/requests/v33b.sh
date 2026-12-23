#!/bin/bash
#CLUSTER array=1-16 cores=2 mem=16G time=720
# v33b (research, filed 2026-12-23 09:00Z; drafted by helper land4gh): flow v33 = flow v32 + step 4g (loop-load prefetch) + step 4h
# (exitmerge v2 + formal A110's fallback), both on with no knob, landed in a909b5f286 (research/data/v33/README.md) --
# the builds of the 4 kernels whose circuit v33 changes, seeds 1-4: binary_search (set h, suite_x4.sh on cloud/fixtures),
# ns_search, prime, expint (set v, suite_one.sh as vbuild.sh). 16 tasks.
# Body: research/data/v33/v33_build.sh. It refuses a checkout that is not flow v33 (research/data/v33/v33_code.sh v33_check:
# research/data/v33/fingerprints.txt), any input whose netlist is not tasks_build.txt's, and any nextpnr but npnr_a21
# e5015ac1c00ecc25 (v32_tc).
# Sizing: cores 2, mem 16G; time 720 = the cap: 3x the farm's longest run of the same kernels exceeds it for ns_search
# (30872 s, loopexit2_ab/12) and prime (18295 s, val_build_s1/2); binary_search 7389 s (suite_v26/1), expint 288 s
# (val_build_s4m/59; every v30 expint build ended PNR-TIMEOUT / BUILD-FAILED: expect the same, a row with its reason).
# Controls: none built here. The comparison is flow v32's own rows of the same (kernel, seed): binary_search the headline's,
# ns_search / prime the validation's (val_build_s1-s4 + v32's re-time), expint none (no v30/v32 route). A same-checkout
# A/B arm of the same netlist exists on npnr_a18 for binary_search (loopexit_ab, netlist b59c170f) and prime (loopexit2_ab
# tasks 1-4, fixture c35d32d4); ns_search's v33 netlist 8a7257cc (4g + 4h together) was never built before.
# WHEN: after the v33 landing commit is pushed (a task checks out the head at submission).
# LOCAL CHECK: research/data/v33/starttest/ (task 5 = ns_search s1, run farm-like on the landing tree, 82 min: status=NOT-CLEAN
# on 3 G I-capture rows only, draws 4/4, EQUIVALENT, lat_call_sum_ns 143082, LUTs 3767; RESULT.txt there).
# Known before filing: binary_search and ns_search have memory ports, so NOT-CLEAN on G I-capture rows is expected for them
# under the v32 gates until the I-capture row lands (as v32b's test_memory_10); prime and expint have none.
# PREDICTION (research 09:00 12-23, before filing): draws 4/4 and bits EQUIVALENT on every built task. binary_search s1-4 and
#   ns_search s1-4: NOT-CLEAN on G I-capture rows only (memory ports; the start-test's ns_search s1 already did). prime s1-4:
#   CLEAN on 2-4 of 4 (no memory ports; a NOT-CLEAN one gated by row Ix, as on ~1/3 of fofall's non-memory routes).
#   expint: BUILD-FAILED or PNR-TIMEOUT on 3-4 of 4 (every v30 expint build did). Speed, lat_call_sum_ns v33 / v32 on the
#   same seeds (mean of the seeds built on both): binary_search 0.78-0.88 (loopexit_ab a18 0.831), ns_search 0.80-0.92
#   (A/B 0.857), prime 0.86-0.96 (loopexit2_ab 0.913); kwin moves with lat_call_sum within 5 %. No task hits the time cap
#   but possibly ns_search (82 min locally at 2 shared CPUs; farm history 30872 s for loopexit2_ab/12).
#   Decision: v33 is landed; these become v33's routes of the 4 kernels. A binary_search or ns_search mean above 1.00
#   reopens 4h / 4g for that kernel (journal, then the decision rule of research/data/v33/README.md).
# READ: per task result.txt (status=, lat_call_sum_ns, kwin=), task.txt (nextpnr must read e5015ac1c00ecc25),
# built_from.txt (the lane head and each form's kernel.v md5).
exec bash research/data/v33/v33_build.sh
