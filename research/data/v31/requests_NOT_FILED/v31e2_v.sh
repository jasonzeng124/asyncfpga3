#!/bin/bash
#CLUSTER array=1-8 cores=4 mem=32G time=720
# v31e2_v (research, NOT FILED; prepared by helper v31prep 2026-12-22): OUR GLS edge (research/tools/ouredge/edge_task.sh) on flow
# v31's shipped routes (research/data/v31/README.md), part e2V of research/data/v31/edge_tasks.txt: ns_search, crc32buf (validation; 8 routes if all 8 builds PASS).
# Body research/data/v31/v31_edge.sh (tfedge_cut1's / vedge.sh's: npnr_a18 8eb763d9512916cd, OE_J = CA_JOBS = JOBS; set v
# gets its form's validation fixture and vectors as vbuild.sh gave them); it refuses a checkout whose bdc does not emit
# v31's netlists (research/data/v31/v31_code.sh), and edge_task.sh refuses a rebuild whose sdf is not the spec's.
# WHEN: after v31b_long / v31b_short land (part e2 = their routes): research/data/v31/mk_v31_specs.sh e2 v31b_long v31b_short, commit, set array to the part's line count (grep -c), file. A part may be filed in pieces as builds land only if mk_v31_specs.sh is not rerun for it afterwards (it refuses once a request names the part).
# Sizing: cores 4, mem 32G as val_edge_a1 / c1; time 720 = the cap. AT RISK: ns_search's v30 edges took 3.1-11.0 h (val_edge_a1/10 39714 s, 95 % GLS simulation of 3 serial stages): 1.1x margin, the 3x rule is unattainable; crc32buf 595 (val_edge_c1/58 3.3 h). A timed-out task leaves no row: rerun it (new name) or locally.
# LOCAL CHECK (dry run, edge_task.sh stubbed: research/data/v31/dryrun/): see the README's "Dry runs".
# PREDICTION: <research, before filing> (helper's draft in research/data/v31/README.md "PREDICTION draft").
# READ: result.txt per task (status, lat_ship, lat_edge, ratio); research/tools/headline38/assemble_v31.sh (draft) reads it.
PART=e2V exec bash research/data/v31/v31_edge.sh
