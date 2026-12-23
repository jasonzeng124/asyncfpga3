#!/bin/bash
#CLUSTER array=1-18 cores=2 mem=16G time=420
# dctl_ab (research; DRAFTED by helper dctl 2026-12-22, NOT FILED -- the research agent decides): the decoupled latch
# controller A/B (owner 2026-12-22 21:55 UTC "you can try it"; research/data/dctl/README.md; PREDICTION research/data/dctl/
# PREDICTION.md, 22:16 UTC + addendum 22:47 UTC in the owner's measure, written before any routed result).
# varshift x4, the body stage after the fused region uxori15: ulink_n_trueResult_24's stage 0 as bd_link_dc (BROAD=1,
# September's cell, cells/rtl frozen and unchanged) via the trial knob BDC_DCTL_LINKS (research/data/dctl/bdc_dctl.patch,
# committed only in the task's private worktree), against bd_link_ctl, on the four shipped x4 routes' seeds.
# The dctl arm is dctl1: + BDC_DCTL_LDN=1 (the dc stage's LDN, which tighten.py rule L asked for on the s1 equal-lines
# route, -145 ps at band 0.20; no sizer can set it). Rule K has no line either: the route decides it (PREDICTION addendum 00:02 UTC).
# Task N = line N of research/data/dctl/farm/tasks.txt: 1-4 dctl1 AS SHIPPED (the spec's INPLACE recipe: nextpnr's sizer
# from the spec's start sizes, + the knob), 5-8 their controls (the same recipe without the knob; must reproduce the
# spec's SDF md5 = the shipped route), 9-10 the failing control (UXORI15 = 16, both arms, no sizer: dctl must FAIL the
# GLS judge / the rule, ctl must pass at meas), 11-18 the equal-lines mechanism check (both arms at s1's ship sizes).
# THE SPEED FIGURE (owner 22:34 / 22:38): kernel-only time per call (kwin.txt: core request rise -> done rise, summed
# over the 10 calls, meas corner) and ns per iteration, task N against task N + 4 (N = 1..4). Never a GLS edge.
# Correctness: annotate DONE with 0 SDF warnings, odata = the C's (oracle.sh, = kernels/varshift/vec.exp), bench_gate
# PASS at FAST_MIN and SLOW_MAX, the sizer's last round clean, and tasks 9 / 10 as above.
# cores=2 mem=16G as board rebuilds (INPLACE sizer; 16G per research's rebuild note). time=420: 3x the longest local
# run of the same recipe (ds_dctl1_s1: build + in-place sizer 5 rounds 1 h 51 min, meas + gates 27 min = 2 h 18 min on
# a loaded node, CA_JOBS=1; equal-lines routes with corner_audit 1 h 45 min - 2 h).
# START TEST (local, 2026-12-22): task 1 with DS_STOP=build in a private worktree of 91c8d404a9 + research/data/dctl:
# research/data/dctl/farm/start_test.txt. The build itself is exercised by the same recipe run locally (route_ship.sh).
# READ: result.txt per task (status=DONE ... kwin_sum_ps iter_ps gate_min gate_max sizer_last uxori15 ship_match).
export RQ=dctl_ab
exec bash research/data/dctl/farm/ds_ab.sh
