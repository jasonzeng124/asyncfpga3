#!/bin/bash
#CLUSTER array=2,19,36,53 cores=8 mem=32G time=720
# val_dyn_pr (research, 2026-12-21 20:5x): Dynamatic's GLS edge on prime s1-s4 (research/data/validation/tasks_dyn.txt lines
# 2 / 19 / 36 / 53), under the RESUME wrapper research/data/validation/vdynr.sh (dynedge38_u8r.sh's, around vdyn.sh
# unchanged). The same four tasks run in val_dyn_s1m / s2n / s3n / s4n without a resume, since 11:17 / 12:51 / 13:44 /
# 14:28 UTC: every other Dynamatic validation task landed in 0.1-6.5 h (edn_fir x4, 120032 cycles: 2.3-6.5 h), prime
# (~86600 cycles, a divider on the loop's exit test) is past 6-9 h with no result, and vdyn.sh alone loses everything at the
# 720-min limit. Filed in parallel, not after a failure: a refile then would start from zero. Whichever lands first is the
# row; if both land, the two must agree (same route: nextpnr seed; edge from the same judge), and any difference is reported.
# cores 8 (DYN38_J = JOBS = 8: twice the parallel periods of the 4-core tasks), mem 32G (8 GLS runs at once), time 720
# (the cap; the wrapper stops at 690 min and saves the sweep for a refile with the same body).
# LOCAL CHECK (20:37-20:45 UTC, worktree at 7cf935d743 + vdynr.sh, JOBS 2, VR_TAG=localtest): task 14 (test_memory_12 s1)
# straight through: OK edge 4335 ps = val_dyn_s1r task 14 (same nextpnr_ps 8608.8); stopped at 120 s (rc 124, 8 sweep rows
# saved), then rerun: resume=yes(8), OK, edge 4335 ps.
# PREDICTION: each task OK (edge within the 4-seed spread of Dynamatic's other T kernels' edge / STA, 0.69-0.92) within at
# most 2 starts; prime's form-matched ratio (ours / Dynamatic at the edge) as the README predicted, 0.50 (0.35-0.75).
RQ=val_dyn_pr exec bash research/data/validation/vdynr.sh
