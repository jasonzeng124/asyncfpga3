#!/bin/bash
#CLUSTER array=1-175 cores=4 mem=32G time=720
# ruleval_inc (PREPARED by helper rule_inc 2026-12-22, NOT FILED): the landing check of rule_inc (CA_INC_DIR,
# research/data/speed/rule/inc/README.md: the base run's tighten.walk tables carried from one sizer round to the next,
# each checked pin by pin against the previous round's graph). Bar: every file the rule writes + stdout byte for byte,
# OLD (this checkout) vs NEW (+ rulefast7_v3.patch unless landed, + rule_inc.patch), on the 175 v30 routes of
# research/data/speed/rule/rv3_routes.txt, at 0.20 and 0.31 and under the knife-edge rule, in three states of the
# rule-inc directory: COLD (no file), WARM (the same route's file: every table carried) and STALE (the file of the route
# before research/data/speed/rule/inc/sdf_perturb.py moved every 50th nonzero INTERCONNECT by +300 ps: tables that read
# a moved arc must be refused, the rest carried), plus a negative control (+ negctl_nc2.patch, weights left out of the
# check) on the perturbed route at 0.31, reported apart: NC=DIFFERENT expected on most routes (at 500 / 37 ps both
# controls were SAME on usqrt, so that perturbation proved nothing). Body: research/data/speed/rule/inc/rvinc_task.sh.
# Time / mem: NO HISTORY for this body; ~2.5x rv3_task.sh's rule work (cold + warm + stale + ke x2). Set from
# ruleval_v3's status.txt (3x its max task time, capped at 720) before filing; x8 routes' rule ~1000-1400 s a band.
# Before filing: ruleval_v3 must have passed (rule_inc is on top of v3); test task 5 (branchloop s1 p8) locally.
# Result line: status=SAME | DIFFERS | NO-CHECK.  PREDICTION: SAME on every route that builds; carried > 0 in WARM and
# STALE, stale > 0 in STALE (row column 15); NC=DIFFERENT on most routes; a few NO-CHECK as ruleval_v3.
# NOT RUN, not even one task locally: run task 5 (branchloop s1 p8) by hand before filing.
exec bash research/data/speed/rule/inc/rvinc_task.sh
