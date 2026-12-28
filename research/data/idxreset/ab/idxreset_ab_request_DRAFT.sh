#!/bin/bash
#CLUSTER array=1-72 cores=2 mem=32G time=720
# idxreset_ab (research; PREPARED by helper idxreset 2026-12-22, NOT FILED): the select-reset A/B
# (research/data/idxreset/README.md "The A/B"; PREDICTION research/data/idxreset/PREDICTION.txt, written 22:12:46 UTC
# before any routed result). BDC_SEL_RST (research/data/idxreset/idxreset.patch, made at d8b4c087c4; its five files are
# unchanged at e1a3615e58): the link on every mux's select becomes bdc_link_rst / bdc_pipe_rst (bd_latch_rst, RESET_VALUE
# 0), so a mux decode can never read a power-up x; steer conditions keep bd_link; the rules know the new latch cells.
# Unset, emission is byte-identical on 188 / 188 compiling fixtures; set, 177 change (every kernel with a mux).
# Task N = line N of research/data/idxreset/tasks.txt ("kernel seed set arm"): 1-36 the arm sel (8 headline kernels x
# seeds 1-4 through suite_x4.sh, a sample by kind chosen before any arm result: p8 collatz, sqrtsub; x4 twoloops, quadrec;
# x2 / p8 ipow, binary_search, fill (memory); x2 / x4 iterative_sqrt; then iterative_sqrt's x8 form s1-4 as u8b_v30 built
# it); 37-72 their controls (task N + 36, the same kernel and seed, built at the same checkout without the patch).
# Body research/data/idxreset/idx_ab.sh = research/data/exitmerge/v2/em2_ab.sh's frame (private worktree $RUNS/wt_sel with
# the patch COMMITTED, so lane2.sh's lanes carry it; ffm_ab's withdrawal) with this patch, tasks and the u8 set of
# research/data/unroll8/u8b_v30.sh.
# cores=2; mem=32G because the u8 set runs x8 routes through the in-place sizer (u8b_v30's own rerun of its x8 tasks went
# to mem=32G; at 16G an x8 sizer OOM gives another sdf silently); the h tasks alone would take 16G. time=720 is the cap, NOT yet 3x history:
# set it from status.txt of the v30 builds of these (kernel, seed)s before filing (u8b_v30 task 17, iterative_sqrt s4 x8:
# 4.3 h locally -> 720).
# NOT DRY-RUN YET: before filing, run tasks 1 / 33 / 37 / 69 locally with a stubbed step (right head, patch committed in the
# lane, BDC_SEL_RST in the arm's compile log, reset links > 0 in built_from.txt for the arm and 0 for the ctl, nextpnr).
# NOT FILABLE before helper kwin's kernel-window field is in the flow (owner 22:34 / 22:38 UTC, research/PROGRAM.md): the
# figure is the kernel-only time per call of the SHIPPED route (core request rise to done rise in GLS), lines as the
# static rule set them, no edges; lat_call_sum_ns (bench-inclusive) is reported beside it only.
# READ: result.txt per task; ratio = task N's kernel-only time per call / task N+36's; built_from.txt (reset links per netlist).
export RQ=idxreset_ab
exec bash research/data/idxreset/idx_ab.sh
