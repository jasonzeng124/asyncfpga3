#!/bin/bash
#CLUSTER array=1-175 cores=4 mem=16G time=240
# ruleval_v3 (research, 2026-12-22): the landing check of rulefast7 v3 (research/data/speed/rule/README.md; the owner's
# speed item, PROGRAM 2026-12-21 21:20 UTC "profile corner_audit.py, move its hot loop out of Python"): an exact speed-up
# of the sizing rule (corner_audit.py + ca_fast.py only), 0.684 of the rule's CPU on the helper's 5 inputs with
# byte-identical outputs. Bar (rule6's, research/data/rulefast/README.md): every file the rule writes, byte for byte, OLD
# (this checkout) vs NEW (+ the patch), on every route flow v30 ships -- research/data/speed/rule/rv3_routes.txt: the
# headline's 151 (ours_v30.tsv's specs: x2 / x4 / p8, 4 seeds) and the u8m x8 routes, 175 -- at 0.20 and 0.31
# (research/tools/rulefast/ruleval_any.sh) and, new here, under the knife-edge rule our edge runs (research/tools/ouredge/
# ke_rule.sh: trim mode, measured band, no guard), which the build environment does not exercise.
# Why ruleval_any.sh and not rule6's ruleval.sh on its 61 routes: those v14 / v16 routes no longer rebuild byte for byte
# at HEAD, and some v30 specs do not either (binary_search s1 cut1: sdf 39de5d0b, not 46615871) or carry FASM=00000000;
# the question is old code vs new code on the SAME inputs, so the rebuilt route is used and its md5 status recorded.
# Body: research/data/speed/rule/rv3_task.sh (one route a task; 4 cores: ruleval runs old and new side by side, CA_JOBS=2
# each). Time: x8 routes' rule rounds take ~1000-1400 s a band (the helper's horner), so ~80 min a task; 240 = ~3x.
# Result line: status=SAME | DIFFERS (a DIFFERENT file: the bar fails) | NO-CHECK (no input: a coverage gap, listed).
# PREDICTION: SAME on every route that builds (2 bands + ke); a few NO-CHECK. Any DIFFERENT stops the landing.
# LOCAL CHECK (see the journal): branchloop s1 p8 (task 5) SAME / SAME / ke SAME (rule wall 136 -> 97 s, ke 200 -> 168 s);
# binary_search s1 x2 (task 1) SAME / SAME / ke SAME on its rebuilt route (sdf 39de5d0b, not the spec's 46615871) with
# untrimmed sizes (trimset refused the spec's trims): rule wall 94 -> 84 s, ke 107 -> 94 s.
exec bash research/data/speed/rule/rv3_task.sh
