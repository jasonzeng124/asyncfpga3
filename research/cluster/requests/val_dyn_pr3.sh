#!/bin/bash
#CLUSTER array=19 cores=8 mem=32G time=720
# val_dyn_pr3 (research, FILED 2026-12-22T17:15Z): the THIRD start of prime s2's Dynamatic GLS edge (research/data/validation/tasks_dyn.txt
# line 19, val_prime_s2_x2), same body as val_dyn_pr / val_dyn_pr2 (vdynr.sh around vdyn.sh). val_dyn_pr2's task 19 FAILED at
# 12:32Z with no exit code (3 h 32 in; the farm's preemption wave of 12:32Z also took divack_ab 11), after resuming 25 saved rows
# (resume.log 09:15Z). Its sweep is in $SHARED/local_parts/val_dyn/dynstate/val_prime_s2_x2 (25 rows, saved 10:13Z; route.md5
# in the raw "md5sum *.fasm *.sdf" form). At this checkout vdynr.sh's identity is research/tools/dyn38c/route_id.sh, and it still
# accepts a state saved in the raw form (91df5da8b9; research/data/dynsame/dynroute/route_id_test_legacy*.txt). Tasks 2 (s1)
# COMPLETED in val_dyn_pr2; 36 / 53 (s3 / s4) are still running there; if they stop at the 690-min wrapper limit, a fourth start
# follows for them.
# time 720 = the cap: no start of this task has finished (11.5 h + 3.5 h of history). cores 8 / mem 32G as before.
# PREDICTION: as val_dyn_pr2's: OK in this start or a saved sweep again; prime's form-matched ratio 0.50 (0.35-0.75).
RQ=val_dyn_pr3 exec bash research/data/validation/vdynr.sh
