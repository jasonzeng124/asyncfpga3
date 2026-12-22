#!/bin/bash
#CLUSTER array=1-175 cores=4 mem=16G time=240
# ruleval_v8 (research, 2026-12-22): the landing check of rulefast7 v3 + rulefast8_c (research/data/speed/rule/
# rulefast8/REPORT.md; the owner's speed item, PROGRAM 2026-12-21 21:20 UTC): tighten.walk and skew.path_to in C
# (cells/verify/_walkc.c, built by gcc at first import as walkc already is on the farm), an exact incremental median_hop
# and lap-cut fingerprint reuse, on top of v3 (corner_audit.py + ca_fast.py). Helper's 5 inputs x 2 bands: byte-identical
# to v3 and to the old code, CPU 0.833 / 0.811 of v3's.
# Bar (as ruleval_v3's): every file the rule writes, byte for byte, OLD (this checkout) vs NEW (+ rulefast7_v3.patch +
# rulefast8_c.patch), on every route flow v30 ships (research/data/speed/rule/rv3_routes.txt: the headline's 151 and the
# u8m x8 routes, 175) at 0.20 and 0.31 (research/tools/rulefast/ruleval_any.sh), and under the knife-edge rule our edge
# runs (research/tools/ouredge/ke_rule.sh). ruleval_v3 (v3 alone, waiting) stays filed: if this one DIFFERS somewhere it
# tells v3 from rulefast8_c.
# Body: research/data/speed/rule/rv8_task.sh (rv3_task.sh with the NEW tree = v3 + c; both patches' sha256 checked).
# Time: x8 routes' rule rounds ~1000-1400 s a band on v3, less here; 240 = ~3x ruleval_v3's estimate.
# Result line: status=SAME | DIFFERS (a DIFFERENT file: the bar fails) | NO-CHECK (no input: a coverage gap, listed).
# PREDICTION: SAME on every route that builds (2 bands + ke); a few NO-CHECK. Any DIFFERENT stops the landing.
# LOCAL CHECK (2026-12-22 04:3x UTC, journal): task 5 (branchloop s1 p8, pred8v29 spec, npnr_a18 8eb763d9512916cd) in a
# fresh worktree at 1843cf46e5: status=SAME, 0.20 SAME, 0.31 SAME, ke SAME, walk compiled in both NEW runs; rule wall
# 156 -> 111 s, ke 198 -> 175 s; route rebuilt (trimmed fasm 779e6a70, the spec carries 00000000).
exec bash research/data/speed/rule/rv8_task.sh
