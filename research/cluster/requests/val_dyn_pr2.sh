#!/bin/bash
#CLUSTER array=2,19,36,53 cores=8 mem=32G time=720
# val_dyn_pr2 (research, 2026-12-22 08:4x UTC): the SECOND start of val_dyn_pr (Dynamatic's GLS edge on prime s1-s4,
# research/data/validation/tasks_dyn.txt lines 2 / 19 / 36 / 53), same body (vdynr.sh around vdyn.sh). val_dyn_pr's four
# tasks ended at the wrapper's 690-min stop (rc 124, NO-RESULT) with their sweeps saved in
# $SHARED/local_parts/val_dyn/dynstate/val_prime_sS_x2: 35 / 24 / 27 / 27 rows; s1 brackets the edge at 6565 FAIL / 6590
# PASS, s2 5420 / 6940, s3 6450 / 6670, s4 5500 / 6000 (ps, META 0 rows). This start resumes from them. At this checkout
# vdyn.sh applies research/tools/dyn38c/edge38_cache.patch on a resumed task (e3fb23dac5): the saved rows are a cache and
# the search replays from the ladder's top, so a resumed search makes exactly the uninterrupted one's runs (stub harness
# 57/57 kill points; dynedge38_u8v's three resumed x8 edges stood). val_dyn_pr ran at 397709279b without that patch, but
# its rows are plain sweep rows of the same route (route.md5 is checked before reuse); dynedge38_u8v resumed sweeps saved
# by the older wrapper the same way (varshift s3: seed accepted, exactly the 4 missing runs made).
# time 720 = the cap: no task of this kernel has finished in one start (11.5 h of history, no result), so 3x history is
# above the cap. cores 8 / mem 32G as before.
# PREDICTION: each task OK in this start (the cached rows already bracket the edge, s1 within 25 ps); prime's form-matched
# ratio (ours / Dynamatic at the edge) as the README predicted, 0.50 (0.35-0.75). If a task stops again, its sweep is
# saved again and a third start follows; the held-out validation table is recorded only from OK rows.
RQ=val_dyn_pr2 exec bash research/data/validation/vdynr.sh
