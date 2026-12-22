#!/bin/bash
#CLUSTER array=1-175 cores=4 mem=16G time=240
# ruleval_walk (research, 2026-12-22; PREPARED BY THE rule_walk HELPER, NOT FILED): the landing check of rule_walk
# (research/data/speed/rule/walk/README.md): tighten.walk's LONGEST walks without re-expansions (cells/verify/_walkc.c
# only: breadth-first order + one topological pass when the walk's graph is acyclic, the old loop otherwise), on top of
# rulefast7 v3 + rulefast8_c. Helper's kept inputs (11 sizer rounds x 2 bands + knife-edge): byte-identical; self-check
# 0 mismatches; CPU gain ~0.9 s per horner x8 round (twalk 1.46 -> 0.57 s), i.e. ~0.2 % of the rule -- small.
# Bar (as ruleval_v8's): every file the rule writes, byte for byte, OLD (this checkout + rulefast7_v3.patch +
# rulefast8_c.patch) vs NEW (OLD + rule_walk.patch), on every route flow v30 ships + the u8m x8 routes
# (research/data/speed/rule/rv3_routes.txt, 175) at 0.20 and 0.31 (research/tools/rulefast/ruleval_any.sh), and under
# the knife-edge rule (research/tools/ouredge/ke_rule.sh). ruleval_v8 checks this checkout vs OLD.
# Body: research/data/speed/rule/walk/rvw_task.sh (all three patches' sha256 checked).
# Time / mem: as ruleval_v8 (240 = ~3x ruleval_v3's estimate; 16G -- the x8 routes' two rule runs side by side are the
# largest, ~3.5 GB a parent; if any x8 task dies, grep oom_kill before reading its row).
# Result line: status=SAME | DIFFERS (a DIFFERENT file: the bar fails) | NO-CHECK (no input: a coverage gap, listed).
# PREDICTION: SAME on every route that builds (2 bands + ke); a few NO-CHECK. Any DIFFERENT stops the landing.
# LOCAL CHECK: see research/data/speed/rule/walk/README.md (task 5 run as the farm runs it).
exec bash research/data/speed/rule/walk/rvw_task.sh
