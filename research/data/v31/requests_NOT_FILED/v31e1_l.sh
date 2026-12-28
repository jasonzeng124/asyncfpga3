#!/bin/bash
#CLUSTER array=1-16 cores=2 mem=16G time=720
# v31e1_l (research, NOT FILED; prepared by helper v31prep 2026-12-22): OUR GLS edge (research/tools/ouredge/edge_task.sh) on flow
# v31's shipped routes (research/data/v31/README.md), part e1L of research/data/v31/edge_tasks.txt: memsum, nested_loop, video_filter, while_loop_3 (p8) (headline; 16 routes).
# Body research/data/v31/v31_edge.sh (tfedge_cut1's / vedge.sh's: npnr_a18 8eb763d9512916cd, OE_J = CA_JOBS = JOBS; set v
# gets its form's validation fixture and vectors as vbuild.sh gave them); it refuses a checkout whose bdc does not emit
# v31's netlists (research/data/v31/v31_code.sh), and edge_task.sh refuses a rebuild whose sdf is not the spec's.
# WHEN: at ffm's adoption, after ffm_ab2 is done (its edn_fir tasks 61-64 make e1V lines 5-8): rerun research/data/v31/mk_v31_specs.sh e1 ffm_ab2, commit the specs and edge_tasks.txt, then file. The routes are ffm_ab2's arm routes (v30 + ffm at 8b5a9d81c4); their netlists are v31's (emission f = b, research/data/v31/changed.tsv), so the rebuild at the v31 head must give the spec's sdf.
# Sizing: cores 2, mem 16G as tfedge_*; time 720 = the cap: 3x the farm's longest edge is video_filter 1126 (tfedge_v28vf/1 6.3 h: over the cap, 1.9x margin), nested_loop 411 (tfedge_cut2/34), while_loop_3 392 (x2, tfedge_arm/118; its p8 edges ran locally, research/data/pred8v29/ours_local), memsum 295.
# LOCAL CHECK (dry run, edge_task.sh stubbed: research/data/v31/dryrun/): see the README's "Dry runs".
# PREDICTION: <research, before filing> (helper's draft in research/data/v31/README.md "PREDICTION draft").
# READ: result.txt per task (status, lat_ship, lat_edge, ratio); research/tools/headline38/assemble_v31.sh (draft) reads it.
PART=e1L exec bash research/data/v31/v31_edge.sh
