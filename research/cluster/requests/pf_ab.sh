#!/bin/bash
#CLUSTER array=1-8 cores=2 mem=16G time=720
# pf_ab (research; prepared by helper prefetch 2026-12-22, FILED by the research agent 2026-12-22): the loop-load prefetch A/B (research/data/prefetch/
# README.md: the step, its condition, the one kernel it changes, the PREDICTION and the decision rule, committed before any
# arm result). valslow2 (research/data/validation/trace/valslow2) measured ns_search's inner trip at 35.28 ns against
# Dynamatic's 22.05: one serial chain, the next trip's address waiting for this trip's compare; its F1 is this rewrite.
# Task N = line N of research/data/prefetch/tasks.txt ("kernel seed set arm"): 1-4 the arm (the checkout's per-kernel step,
# suite_x4.sh, on the fixture HEAD's frontend + research/data/prefetch/fe_prefetch.patch with FE_PREFETCH=1 makes:
# ns_search, the only kernel of 125 that step 4g changes (scan_out.txt), validation set, seeds 1-4); 5-8 its controls.
# CONTROL: the ctl task of the same seed in THIS request (task N + 4), built at the same checkout without the patch (if_ab's
# design). v30's val_build lat_call_sum_ns of ns_search (validation/specs/routes.tsv: 178620 / 182988 / 175896 / 178524) is
# only a reproduction reference for the ctl tasks while bdc's emission of ns_search is v30's (emission.txt: v30 bdc = HEAD
# bdc on both fixtures).
# Body research/data/prefetch/pf_ab.sh = if_ab.sh's (the same toolchain checks, flow-code checks and export line). The farm has
# no Dynamatic, so the arm's fixture was made by research/data/prefetch/gen_fx.sh (gen_fx.txt) and is committed, with
# fe_prefetch.patch, in a private worktree of the task so every lane builds it; built_from.txt shows the lane's head and the
# selects / loads of each form's compile and netlist (the arm has 1 select, the control 0). Memo:
# research/data/prefetch/cache_pf.tsv (cache_val.tsv + 1 row "none ... prefetch").
# cores=2 mem=16G as val_build; time=720: ns_search's val_build tasks took 4 h 05 - 5 h 07 on the farm (3x is above the cap).
# PREDICTION: research/data/prefetch/README.md (0.88, range 0.78-0.98; PASS / EQUIVALENT / clean rule kept).
# LOCAL CHECK: task 1 (ns_search s1, arm pf) through this body in a fresh worktree at d734a8a95e + these files committed
# locally, as the farm runs it (research/data/prefetch/README.md "Pilot").
# READ: result.txt per task (suite_x4.sh's shipped line with form=): ratio = task N's lat_call_sum_ns / task N+4's.
exec bash research/data/prefetch/pf_ab.sh
