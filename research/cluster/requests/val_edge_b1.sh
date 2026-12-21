#!/bin/bash
#CLUSTER array=22-39 cores=2 mem=16G time=420
# val_edge_b1 (research, 2026-12-21 15:5x): OUR GLS edge on the validation set's shipped routes (research/data/validation/README.md;
# these kernels never join suite_x4.sh, an A/B or an adoption rule). Task N = line N of research/data/validation/
# edge_tasks.txt ("form kernel seed": the route that ships by suite_x4.sh's rule, one per kernel and seed); this request:
# lines 22-39, bit_count s1-4 p8, crcu8 s1-4 x4, fibcall s1-4 x4, modul64 s1-4, test_memory_10 s1-2. Body research/data/validation/vedge.sh (tfedge_v28.sh's body: research/tools/ouredge/edge_task.sh on
# research/data/validation/specs/F/K_sS.spec with npnr_a18 8eb763d9512916cd, OE_J = CA_JOBS = JOBS; the task form's
# validation fixture as build/frontend/K and if_loop_3's vectors supplied, as vbuild.sh supplied them to the build), by exec.
# Sizing: tfedge_v28.sh's (cores 2, 16G, 420: the headline's edges at most 2.24 h; these kernels' GLS runs, at most ~310 CPU s each in their builds, are no longer than the headline's).
# LOCAL CHECK before filing (worktree at 3a5d48da66 + this tree's research/data/validation, 15:23-15:33 UTC): vedge.sh task 26
# (crcu8 s1 x4) and 42 (test_memory_12 s1 x2) rebuilt with their specs' sdf (1a3a305f, 36c65f86), vectors found (12 / 3
# calls), ke=ok, ship PASS 12/12 and 3/3 EQUIVALENT; their ladders ran on after filing (the journal entry of this commit /
# the next).
# PREDICTION (before filing): every task EDGE or EDGE-AT-FLOOR, none REBUILD-FAILED / SHIP-FAILED / NO-ORACLE, none at the time
# limit; edge / ship per route distributed as the headline's (v26's 152: median 0.94, p10 0.79, min 0.46).
# READ: result.txt per task (status, lat_ship, lat_edge, ratio); Dynamatic's side is research/cluster/requests/val_dyn_*.sh.
exec bash research/data/validation/vedge.sh
