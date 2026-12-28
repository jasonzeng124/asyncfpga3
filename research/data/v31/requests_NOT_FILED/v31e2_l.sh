#!/bin/bash
#CLUSTER array=1-20 cores=2 mem=16G time=720
# v31e2_l (research, NOT FILED; prepared by helper v31prep 2026-12-22): OUR GLS edge (research/tools/ouredge/edge_task.sh) on flow
# v31's shipped routes (research/data/v31/README.md), part e2L of research/data/v31/edge_tasks.txt: binary_search, fir, if_loop_2, loop_path, sumi3_mem (headline; 20 routes if all PASS).
# Body research/data/v31/v31_edge.sh (tfedge_cut1's / vedge.sh's: npnr_a18 8eb763d9512916cd, OE_J = CA_JOBS = JOBS; set v
# gets its form's validation fixture and vectors as vbuild.sh gave them); it refuses a checkout whose bdc does not emit
# v31's netlists (research/data/v31/v31_code.sh), and edge_task.sh refuses a rebuild whose sdf is not the spec's.
# WHEN: after v31b_long / v31b_short land (part e2 = their routes): research/data/v31/mk_v31_specs.sh e2 v31b_long v31b_short, commit, set array to the part's line count (grep -c), file. A part may be filed in pieces as builds land only if mk_v31_specs.sh is not rerun for it afterwards (it refuses once a request names the part).
# Sizing: cores 2, mem 16G; time 720: 3x the farm's longest edge is loop_path 716 (tfedge_arm/77 4.0 h), fir 463 (tfedge_cut2/12), binary_search 365, sumi3_mem 353, if_loop_2 342.
# LOCAL CHECK (dry run, edge_task.sh stubbed: research/data/v31/dryrun/): see the README's "Dry runs".
# PREDICTION: <research, before filing> (helper's draft in research/data/v31/README.md "PREDICTION draft").
# READ: result.txt per task (status, lat_ship, lat_edge, ratio); research/tools/headline38/assemble_v31.sh (draft) reads it.
PART=e2L exec bash research/data/v31/v31_edge.sh
