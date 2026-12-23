#!/bin/bash
#CLUSTER array=1-NTASKS cores=2 mem=16G time=45
# dynbuf_all (DRAFT, NOT FILED; helper dynbuf, 2026-12-23; PROGRAM 4.2 "Its best clock", owner 2026-12-22 22:44):
# Dynamatic's circuit with its own timing-driven buffer placement (fpga20 / fpl22 MILP, CBC) at a swept target CP, for every
# headline / validation kernel, routed and timed statically like the on-merges headline column. One task = one
# (kernel, distinct placement, placer seed) row of research/data/dynbuf/tasks.tsv.
# SAMPLE FIRST (done locally, research/data/dynbuf/README.md + table.md): 5 kernels; the pick / on-merges factor on
# held-out seeds 2-5 was 0.197 (memsum), 0.234 (fir), 0.544 (ipow, fpl22), 0.785 (fold64), 0.832 (collatz).
# LOCAL PART FIRST (the farm image has no Dynamatic and no CBC), on a cluster node:
#   1. research/tools/dynbuf/build_dynopt_cbc.sh SRC BUILD 2 (~70 min; /tmp does not survive a requeue);
#   2. per kernel K in its headline form (fixture root of its dyn38 front), research/tools/dynbuf/mkfreq.py, then
#      front_milp.sh on-merges (cmp hw.mlir with $SHARED/dyn38/<front>/K) and fpga20 + fpl22 at CP 2 2.5 3 4 5 6 8 16 32
#      64 100 (the sample's picks: CP 2 fpl22, 3, 6, 32, 100); extend at a grid edge until the MILP is infeasible;
#   3. research/tools/dynbuf/stage.sh runs $SHARED/dyn38/front_milp research/data/dynbuf/tasks.tsv \
#        research/data/dynbuf/front_manifest.sha256 picks.txt   (pass 1: picks.txt empty = seed 1 of every distinct
#      placement + on-merges seeds 1-5; pass 2, after table.py picks on seed 1: the picks' seeds 2-5 only).
# NEEDS AT THE FILING HEAD: research/tools/dynbuf/ (route_arm.sh, farm_task.sh, table.py, collect.py, stage.sh),
# dynamatic_est_fifo.patch landed (front_milp.sh's estimator; the routes do not need it), helper sta's final static
# method landed (research/data/static/patches/dynsta: dyn_sta.py 01edd4e9 with the DSP fill + DSP setups at max,
# xray_delay.py 97f8914d with registered-DSP arcs and the ORDER rule, XRAY_DB_ORDER=1 below). cells/gls is a memo key:
# land that patch only when no AUTO_CKPT flow is in flight.
# TOOLCHAIN: BOTH arms (on-merges and the picks) on the shipped flow's nextpnr, npnr_a21 (e5015ac1c00ecc25; PROGRAM 4.2).
# The sample was routed with npnr_a18 8eb763d9512916cd; helper sta found a21 = a18 on Dynamatic's netlists (fasm identical).
# TIME: local sample, 2 pinned CPUs on a loaded node: a route (build38.sh + STA) 0.5-2 min (memsum, fir, ipow), 2-11 min
# (fold64 x4, collatz p8); x 3 of the longest -> 45. mem: build38.sh's synth of an x8 form needs 16G (memory note).
set -uo pipefail
export XRAY_DB_ORDER=1
research/tools/dynbuf/farm_task.sh "$TASK" "$OUT" > "$OUT/log.txt" 2>&1
rc=$?
cat "$OUT/result.txt" 2>/dev/null
exit $rc
