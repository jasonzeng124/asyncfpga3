#!/bin/bash
#CLUSTER array=1-32 cores=2 mem=16G time=320
# so_ab (prepared by helper storeonly 2026-12-22; FILED by the research agent 2026-12-22): the store-only controller's operand links (trace37 loop_path,
# valslow M3 on a controller with no load; research/data/storeonly/README.md: the change, its condition, the end-ordering
# argument checked in the emitted Verilog, the emission diff, RTL with negative controls, the pilot and the PREDICTION,
# all committed before any arm result).
# Owner 02:00: time only the kernels a change changes -- the emission diff (162 fixtures of the suite and the validation
# set) changes exactly 4: loop_path, single_loop, nested_loop, if_convert (all x2, cloud/fixtures, no other form), so no
# sample: all 4, seeds 1-4.
# Task N = line N of research/data/storeonly/tasks.txt ("kernel seed set arm"): 1-16 the arm (flow v30's suite_x4.sh step
# with research/data/storeonly/storeonly.patch committed in a private worktree of the task), 17-32 the ctl arm (the same
# checkout, no patch) on every (kernel, seed). The ratio is so / ctl of THIS request (ffm.patch may land first and
# changes memory kernels by itself; v30's records -- headline38/ours_v30.tsv's build tasks, tripcut_a / comprest_a --
# are a secondary reference only).
# Body research/data/storeonly/so_ab.sh = divack_ab.sh's (the same toolchain checks, v30 code checks, fast-fall line
# check and export line); built_from.txt records each lane's head and so_oplink lines, the emitter's store-only line
# and the new links' depth in every netlist built (the ctl must show none).
# cores=2 mem=16G as divack_ab / val_build; time=320: v30's build tasks of these 16 (kernel, seed) took 28-105 min on
# the farm (nested_loop s2 6284 s the longest); 3x the longest, rounded up. Run locally (README, pilot/): task 1
# (loop_path s1 so) PASS/EQUIVALENT/clean, lat 4326, 72 min; task 17 (its ctl) PASS, lat 5382, sdf 438af5a8 = v30's, 93 min.
# PREDICTION (so / ctl geomean over s1-4, research/data/storeonly/README.md, written after the loop_path s1 pilot,
# 0.804 against v30's record): loop_path 0.80, single_loop 0.80, nested_loop 0.88, if_convert 0.91 (ranges there);
# no PASS / EQUIVALENT / clean rule lost; every ctl rebuilds its kernel's checkout figure.
# READ: result.txt per task (suite_x4.sh's shipped line with form=), so against ctl of the same (kernel, seed);
# research/data/ffmem/ab_judge.py's per-kernel geomean, with ctl in place of v30's record.
exec bash research/data/storeonly/so_ab.sh
