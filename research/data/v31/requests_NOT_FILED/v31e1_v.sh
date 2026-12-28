#!/bin/bash
#CLUSTER array=1-12 cores=4 mem=32G time=720
# v31e1_v (research, NOT FILED; prepared by helper v31prep 2026-12-22): OUR GLS edge (research/tools/ouredge/edge_task.sh) on flow
# v31's shipped routes (research/data/v31/README.md), part e1V of research/data/v31/edge_tasks.txt: countnegative, edn_fir, if_loop_3 (validation; 12 routes once edn_fir lands, 8 now).
# Body research/data/v31/v31_edge.sh (tfedge_cut1's / vedge.sh's: npnr_a18 8eb763d9512916cd, OE_J = CA_JOBS = JOBS; set v
# gets its form's validation fixture and vectors as vbuild.sh gave them); it refuses a checkout whose bdc does not emit
# v31's netlists (research/data/v31/v31_code.sh), and edge_task.sh refuses a rebuild whose sdf is not the spec's.
# WHEN: at ffm's adoption, after ffm_ab2 is done (its edn_fir tasks 61-64 make e1V lines 5-8): rerun research/data/v31/mk_v31_specs.sh e1 ffm_ab2, commit the specs and edge_tasks.txt, then file. The routes are ffm_ab2's arm routes (v30 + ffm at 8b5a9d81c4); their netlists are v31's (emission f = b, research/data/v31/changed.tsv), so the rebuild at the v31 head must give the spec's sdf.
# Sizing: cores 4, mem 32G as val_edge_a1 / a2 (4 GLS of the largest validation designs at once); time 720 = the cap: 3x the farm's longest edge is if_loop_3 755 (val_edge_a2/18 4.2 h), countnegative 550 (a2/13 3.1 h), edn_fir 350 (a1/7 1.9 h).
# LOCAL CHECK (dry run, edge_task.sh stubbed: research/data/v31/dryrun/): see the README's "Dry runs".
# PREDICTION: <research, before filing> (helper's draft in research/data/v31/README.md "PREDICTION draft").
# READ: result.txt per task (status, lat_ship, lat_edge, ratio); research/tools/headline38/assemble_v31.sh (draft) reads it.
PART=e1V exec bash research/data/v31/v31_edge.sh
