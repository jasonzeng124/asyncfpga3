#!/bin/bash
#CLUSTER array=1-175 cores=4 mem=16G time=240
# ruleval_dict (research, 2026-12-22; PREPARED BY THE rule_dict HELPER, NOT FILED): the landing check of rule_dict
# (research/data/speed/rule/dict/README.md): skew.walk's graph sync in the forked runs -- pins compared by text, the
# base run's graphs primed before the forks (_walkc.prime from ca_fast.Pool.run), two storage-node input caches per
# caller -- in cells/verify/_walkc.c + research/tools/ca_fast.py, on top of rulefast7 v3 + rulefast8_c. Helper's kept
# inputs (11 sizer rounds x 2 bands + knife-edge on 8): byte-identical; self-check (every row of every synced graph vs a
# fresh read) 0 bad rows; whole-rule CPU NEW / OLD, side by side: horner x8 0.924 (pairs 0.857-1.011), usqrt 0.967
# (0.927-1.037), fibcall 0.944 (0.937-0.953) -- under the ~10 % asked for: file only if ~7.6 % of a horner x8 round is
# worth a 175-task check.
# Bar (as ruleval_v8's): every file the rule writes, byte for byte, OLD (this checkout + rulefast7_v3.patch +
# rulefast8_c.patch) vs NEW (OLD + rule_dict.patch), on every route flow v30 ships + the u8m x8 routes
# (research/data/speed/rule/rv3_routes.txt, 175) at 0.20 and 0.31 (research/tools/rulefast/ruleval_any.sh), and under
# the knife-edge rule (research/tools/ouredge/ke_rule.sh). ruleval_v8 checks this checkout vs OLD.
# Body: research/data/speed/rule/dict/rvd_task.sh (all three patches' sha256 checked).
# Time / mem: as ruleval_v8 (240 = ~3x ruleval_v3's estimate; 16G -- the x8 routes' two rule runs side by side are the
# largest, ~3.5 GB a parent; if any x8 task dies, grep oom_kill before reading its row).
# Result line: status=SAME | DIFFERS (a DIFFERENT file: the bar fails) | NO-CHECK (no input: a coverage gap, listed).
# PREDICTION: SAME on every route that builds (2 bands + ke); a few NO-CHECK. Any DIFFERENT stops the landing.
# LOCAL CHECK: see research/data/speed/rule/dict/README.md (task 5 run as the farm runs it).
exec bash research/data/speed/rule/dict/rvd_task.sh
