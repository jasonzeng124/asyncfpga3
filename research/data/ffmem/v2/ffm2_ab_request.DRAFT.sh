#!/bin/bash
#CLUSTER array=1-160 cores=2 mem=16G time=720
# ffm2_ab (research; prepared by helper ffm2 2026-12-22, NOT FILED): the memory fast-fall v2 A/B
# (research/data/ffmem/v2/README.md: why ffm_ab2 failed, v2, the sample, the PREDICTION and the decision rule, all
# written before any v2 route). ffm (BDC_AUTO's link / 2-input mux fast fall on memory functions too) failed ffm_ab2's rule
# on edn_fir 1.049; firffm traced it to auto_size.sh comparing P read on two loop levels (the arm's faster u4 route was
# refused on s1 / s4), which research/data/pmarker/pmarker.patch fixes. v2 = research/data/ffmem/v2/ffm2.patch: ffm plus
# a CHECKED station premise (bdc/emit.py _ff_station_premise: every RAM claim is p_req = joined & ~done and the operands
# are released through hold; otherwise AUTO keeps the full fall) and bdc/test_mem_fastfall.py. Emission: v2 = ffm v1
# rebased on all 241 inputs; v2 vs HEAD: every input with a memory port changes (51 of the flow's 163).
# Tasks (research/data/ffmem/v2/tasks.txt "kernel seed set arm"): 1-80 arm ffm2 = this checkout [+ pmarker.patch when
# not landed] + ffm2.patch, committed in a private worktree ($RUNS/wt_ffm2); 81-160 their same-checkout controls (task
# N + 80: the checkout [+ pmarker.patch]). Kernels (8 seeds each): edn_fir, countnegative, test_memory_10, test_memory_18
# (set v), if_convert, nested_loop, loop_path, single_loop, share_test_2, while_loop_3 (set h): the kernels whose netlists
# at HEAD differ from what ffm_ab2 built, edn_fir (pmarker changes its ship decision), and the two ffm_ab2 could judge on
# fewer than 3 seeds. ffm_ab2's other 9 kernels carry over (same netlists in both arms). 8 seeds: rule 2's false-fail
# rate at 4 seeds is ~0.09 per null kernel (ffm_ab2's pooled per-seed scatter 4.35 %), ~0.03 at 8.
# FILE ONLY: after pmarker's pm_ab (or with it: the body applies pmarker.patch to both arms while it is not landed), and
# after rerunning research/data/ffmem/v2/em5.sh for the 9 carried kernels at the filing head (README "CHECK AT FILING").
# cores=2 mem=16G as ffm_ab2 / pm_ab (mem=32G if filed after the x8 landing with frontend_u8 fixtures of edn_fir /
# test_memory_12 in cloud/fixtures); time=720: edn_fir took 412-497 min in ffm_ab2 (3x is above the cap), countnegative
# 101-207, nested_loop 44-124, the rest under 90.
# START TEST (local, 2026-12-22, research HEAD d8b4c087c4 + these files committed locally, pmarker applied by the body):
# test_memory_18 s1 arm / ctl (tasks 25 / 105 of this list; run as 25 / 89 of the 128-line draft, the same lines) to the end:
# research/data/ffmem/v2/README.md section 5.
# FIGURE (owner 22:34 / 22:38 UTC): the KERNEL WINDOW per call at ship (GLS core request rise to done rise), from the
# result-line field helper kwin's patch adds; file only on the compiled-simulator path with that field (README 4b).
# READ: research/tools/ab_pair_ctl.py ffm2_ab research/data/ffmem/v2 on the kernel-window field (tests 1, 2: geomean over
# each kernel's 8 seeds; the bench-inclusive lat_call_sum_ns ratio beside it, labelled), plus built_from.txt (arm "link
# fast fall 1", RFAST > 0; ctl 0) and task.txt ("pmarker landed|patch").
export RQ=ffm2_ab
exec bash research/data/ffmem/v2/ffm2_ab.sh
