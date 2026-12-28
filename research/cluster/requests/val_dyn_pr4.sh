#!/bin/bash
#CLUSTER array=36 cores=8 mem=32G time=720
# val_dyn_pr4 (research, FILED 2026-12-22T20:33Z): the FOURTH start of prime s3's Dynamatic GLS edge (research/data/validation/tasks_dyn.txt
# line 36, val_prime_s3_x2), same body as val_dyn_pr / pr2 / pr3 (vdynr.sh around vdyn.sh). val_dyn_pr2's task 36 stopped at the
# wrapper's 690-min limit (rc 124, NO-RESULT, 20:29Z) after resuming 28 saved rows; its sweep is saved again in
# \$SHARED/local_parts/val_dyn/dynstate/val_prime_s3_x2 (56 rows; route.md5 raw form, which HEAD's vdynr.sh accepts:
# research/data/dynsame/dynroute/route_id_test_legacy*.txt). At this checkout the saved rows are a cache and the search
# replays from the ladder's top (edge38_cache.patch), so this start makes exactly the uninterrupted search's remaining runs.
# Prime: s1 OK (6700 ps, val_dyn_pr2/2), s4 OK (5875 ps, val_dyn_pr2/53), s2 in val_dyn_pr3 (pending at filing).
# time 720 = the cap: no start of this task has finished in one go (11.5 h x 2 of history). cores 8 / mem 32G as before.
# PREDICTION: OK in this start, edge 6745-6880 ps. Its 56 cached rows: META 0 fails at 6650 and below; META 2 fails at 6695 /
# 6720; 6745-6880 pass META 0 and 1 with no META 2 run yet. Otherwise a saved sweep again.
RQ=val_dyn_pr4 exec bash research/data/validation/vdynr.sh
