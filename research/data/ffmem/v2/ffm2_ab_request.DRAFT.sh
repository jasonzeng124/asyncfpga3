#!/bin/bash
#CLUSTER array=1-160 cores=2 mem=16G time=720
# ffm2_ab (research; prepared by helper ffm2 2026-12-22; RE-CUT by helper heldab 2026-12-23 for flow v32 at claude/research 7cdcb5acda, checked at 63b6bca298; NOT FILED):
# the memory fast-fall v2 A/B (research/data/ffmem/v2/README.md sections 4, 4b and 7: why ffm_ab2 failed, v2, the sample,
# the PREDICTION and the decision rule, all written before any v2 route). v2 = research/data/ffmem/v2/ffm2.patch: ffm plus
# a CHECKED station premise (bdc/emit.py _ff_station_premise) and bdc/test_mem_fastfall.py.
# Tasks (research/data/ffmem/v2/tasks.txt "kernel seed set arm"): 1-80 arm ffm2 = this checkout [+ pmarker.patch when
# not landed] + ffm2.patch, committed in a private worktree ($RUNS/wt_ffm2); 81-160 their same-checkout controls (task
# N + 80). Kernels (8 seeds each): edn_fir, countnegative, test_memory_10, test_memory_18 (set v), if_convert,
# nested_loop, loop_path, single_loop, share_test_2, while_loop_3 (set h).
# The ctl is the CURRENT flow: v32 (research/data/v32/v32_code.sh v32_check) on npnr_a21 (v32_tc, e5015ac1c00ecc25), plus
# pmarker.patch in both arms while pmarker is not landed. Forms: the A/B's own (x2, x4, p8): none of the 10 has a cloud x8
# fixture (README section 7); ffm2's effect on x8 netlists is NOT judged.
# FILE ONLY: after pmarker's pm_ab (or with it: the body applies pmarker.patch to both arms while it is not landed).
# CHECK AT FILING (README section 4) by heldab 2026-12-23 02:46Z at 7cdcb5acda (bdc and fixtures unchanged to 63b6bca298):
# em5.sh over the 9 carried kernels' 13 inputs (research/data/ffmem/v2/dryrun/em5_carried_at_7cdcb5acda.txt): all 13
# "CHANGED EQ EQ EQ" (v2 changes the netlist, v2 = v1, arm = ffm_ab2's arm, ctl = ffm_ab2's ctl): none joins the sample.
# cores=2 mem=16G as ffm_ab2 / pm_ab; time=720: edn_fir took 412-497 min in ffm_ab2 (3x is above the cap), countnegative
# 101-207, nested_loop 44-124, the rest under 90.
# FIGURE: the KERNEL WINDOW per call at ship (kwin=; README 4b), never the bench figure in its place.
# GATES (README section 7, before any result): every sampled kernel ships NOT CLEAN in both arms under signoff's gates
# (G I-capture unfixable; start-test 25 below) and auto_size.sh's search ships only a clean route (nneg :846; :1239/1272/1285):
# edn_fir's search-based PREDICTION is NA by construction (withdrawn); the rule (0)-(2) and the sample are unchanged.
# START-TEST by heldab 2026-12-23 (local, 1 CPU, this file's body, own RUNS/OUT, build/frontend = cloud/fixtures/frontend; tree
# 63b6bca298): task 25 (test_memory_18 s1 ffm2, 03:22-03:59Z): task.txt "v32_check ok, at b4bdc71db6 = 63b6bca298 + pmarker.patch
# 5dced10f + ffm2.patch 8d4a85d3 ... pmarker patch ... nextpnr e5015ac1c00ecc25"; built_from premise: 1, pmark.py present,
# RFAST/FASTFALL(1) 8; status=NOT-CLEAN draws=4/4 rule=not-clean-unfixable it=1 bits=EQUIVALENT lat_call_sum_ns=888 kwin=713905
# (6 G I-capture unfixable rows: gates, README 7). Its ctl, task 105 (from 04:03Z): task.txt "v32_check ok, at 4e0db8493e =
# 63b6bca298 + pmarker.patch 5dced10f" (no ffm2); round 0 refused seed 1 (CERET_GATE NEG), reseeding; its result line was not
# back by 04:22Z (the ctl side of the pair is NOT start-tested to a result).
# READ: python3 research/tools/ab_pair_ctl.py ffm2_ab research/data/ffmem/v2 --kwin-only --min-pairs 8 (tests 1, 2: kwin
# geomean over each kernel's 8 seeds, NA pairs out and the kernel UNDECIDED; the bench ratio beside it, labelled), plus
# built_from.txt (arm "link fast fall 1", RFAST > 0; ctl 0) and task.txt ("pmarker landed|patch").
export RQ=ffm2_ab
exec bash research/data/ffmem/v2/ffm2_ab.sh
