#!/bin/bash
#CLUSTER array=58-60 cores=4 mem=32G time=720
# val_edge_c1 (research, 2026-12-21 16:1x): OUR GLS edge on the validation set's shipped routes (research/data/validation/README.md;
# these kernels never join suite_x4.sh, an A/B or an adoption rule). Task N = line N of research/data/validation/
# edge_tasks.txt ("form kernel seed": the route that ships by suite_x4.sh's rule, one per kernel and seed); this request:
# lines 58-60, crc32buf s4, ns_search s4, edn_fir s3 x4 (their builds landed after val_edge_a1-b2 were filed). Body research/data/validation/vedge.sh (tfedge_v28.sh's body: research/tools/ouredge/edge_task.sh on
# research/data/validation/specs/F/K_sS.spec with npnr_a18 8eb763d9512916cd, OE_J = CA_JOBS = JOBS; the task form's
# validation fixture as build/frontend/K and if_loop_3's vectors supplied, as vbuild.sh supplied them to the build), by exec.
# Sizing: cores 4 (OE_J = 4 judges at a time: the edge's serial stages are ship, the rung batch(es), META 1 / 2), mem 32G (4 GLS runs of the largest validation designs at once, after the 16G rebuild); time 720 (the cap): these kernels' GLS runs took 2000-4200 CPU s each in their builds (val_build_s1 phases.txt: prime 12229 s / ns_search 24945 s / edn_fir x4 20753 s of gls-sim over ~6 runs), 3-10x the headline's longest (sumi3_mem, ~800 s per run, tfedge_v28 edges at most 1.3 h): ~5 serial stages of 0.6-1.4 h = 3-8 h.
# LOCAL CHECK (for val_edge_a1-b2, the same body; worktree at 3a5d48da66 + this tree's research/data/validation, 15:23-15:33 UTC): vedge.sh task 26
# (crcu8 s1 x4) and 42 (test_memory_12 s1 x2) rebuilt with their specs' sdf (1a3a305f, 36c65f86), vectors found (12 / 3
# calls), ke=ok, ship PASS 12/12 and 3/3 EQUIVALENT; their ladders ran on after filing (the journal entry of this commit /
# the next).
# PREDICTION (before filing): every task EDGE or EDGE-AT-FLOOR, none REBUILD-FAILED / SHIP-FAILED / NO-ORACLE, none at the time
# limit; edge / ship per route distributed as the headline's (v26's 152: median 0.94, p10 0.79, min 0.46).
# READ: result.txt per task (status, lat_ship, lat_edge, ratio); Dynamatic's side is research/cluster/requests/val_dyn_*.sh.
exec bash research/data/validation/vedge.sh
