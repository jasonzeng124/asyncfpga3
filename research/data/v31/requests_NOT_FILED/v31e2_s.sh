#!/bin/bash
#CLUSTER array=1-28 cores=2 mem=16G time=240
# v31e2_s (research, NOT FILED; prepared by helper v31prep 2026-12-22): OUR GLS edge (research/tools/ouredge/edge_task.sh) on flow
# v31's shipped routes (research/data/v31/README.md), part e2S of research/data/v31/edge_tasks.txt: dot2, mul_example, share_test_1, single_loop, vector_rescale (headline), test_memory_10, test_memory_18 (validation) (28 routes if all PASS).
# Body research/data/v31/v31_edge.sh (tfedge_cut1's / vedge.sh's: npnr_a18 8eb763d9512916cd, OE_J = CA_JOBS = JOBS; set v
# gets its form's validation fixture and vectors as vbuild.sh gave them); it refuses a checkout whose bdc does not emit
# v31's netlists (research/data/v31/v31_code.sh), and edge_task.sh refuses a rebuild whose sdf is not the spec's.
# WHEN: after v31b_long / v31b_short land (part e2 = their routes): research/data/v31/mk_v31_specs.sh e2 v31b_long v31b_short, commit, set array to the part's line count (grep -c), file. A part may be filed in pieces as builds land only if mk_v31_specs.sh is not rerun for it afterwards (it refuses once a request names the part).
# Sizing: cores 2, mem 16G; time 240 = 3x the farm's longest edge among these: share_test_1 238 (tfedge_v28/103 1.3 h), vector_rescale 223, single_loop 194, dot2 174, mul_example 88, test_memory_10 50 (val_edge_b2/40), test_memory_18 41.
# LOCAL CHECK (dry run, edge_task.sh stubbed: research/data/v31/dryrun/): see the README's "Dry runs".
# PREDICTION: <research, before filing> (helper's draft in research/data/v31/README.md "PREDICTION draft").
# READ: result.txt per task (status, lat_ship, lat_edge, ratio); research/tools/headline38/assemble_v31.sh (draft) reads it.
PART=e2S exec bash research/data/v31/v31_edge.sh
