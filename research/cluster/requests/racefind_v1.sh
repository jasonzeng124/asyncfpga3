#!/bin/bash
#CLUSTER array=1-175 cores=2 mem=32G time=210
# racefind_v1 (research, helper racefind, 2026-12-22): the landing check of race_find in-process (research/data/speed/
# unseen/racefind/: racefind.patch on research/tools/race_find.py + race_mc.py; the owner's speed item, PROGRAM
# 2026-12-22 01:20 UTC item 3, "the unseen share on the trip tasks"). race_find ran one race_mc.py process per race,
# serially (21 % of a trip task's unseen CPU, research/data/speed/unseen/README.md). The patch: race_mc.py is a library
# (load: the route's arc table + routed JSON once; run: one spec) with the same CLI; race_find runs the races in CA_JOBS
# forked workers; race_mc lays each race's draws out once (the same RNG calls in the same order, the same arithmetic) and
# looks an escaped-literal arc up by name. On the dev input (u8b_v30/18 round 3, 80 races, N 20000): race.txt, 80 specs
# and rc byte-identical, all 1.6 M margins bit-identical; CPU 144.5 -> 59.0 s, wall 199 -> 37 s at CA_JOBS=2.
# race_find.py / race_mc.py are in no memo key (stk_key, rck_key, dck_key, gls_key checked); CA_JOBS is read, not added.
# Bar: OLD (this checkout) vs NEW (+ the patch) race_find, byte for byte -- its '> race.txt 2>&1' file, every spec file
# (names and bytes), the exit code -- on EVERY input the flow feeds it on each route v30 ships (research/data/speed/rule/
# rv3_routes.txt, ruleval_v3's 175: x2 / x4 / p8 headline + u8m x8), at both call sites:
#   A. research/tools/inplace/size_step.sh:39: every in-place sizer round that ran race_find in the route's rebuild
#      (board_rebuild.sh, the spec's ENV; round dirs with race.txt), on that round's routed.json + arcs.tsv;
#   B. research/tools/auto/auto_size.sh:685 (race_check 0): the as-built route's json + xray_delay.py --arcs.
# NEW at CA_JOBS=2 (both call sites' environment) on every input, and at CA_JOBS=1 (the serial path) on B; on B also
# mscheck.py: every one of the 20000 margins of every race, OLD's race_mc vs NEW's, bit for bit.
# Body: research/data/speed/unseen/racefind/rf_task.sh (one route a task). Not ruleval_v3's tasks: they rebuild the same
# routes (rebuild_prefix.sh) but keep no sizer round dir; this body rebuilds with board_rebuild.sh and runs no rule. The
# rebuilt route is used whatever its md5 (route=... says; old and new code read the same inputs).
# cores=2: the rebuild's CA_JOBS=2 (spec ENV) and NEW's 2 workers. mem=32G: in-place rebuilds of x8 routes OOM at 16G
# (u8edge_u8f task 4, 12-20). time: no history for this body. An x8 route's in-place rebuild ~35-45 min (sizer up to
# 1545 s, results/u8_v30/8; nextpnr ~110 s, bitstream ~300 s, u8edge_u8h/1 phases.txt), its race arms ~20 min (an
# 80-race input: OLD ~200 s, NEW ~40 s; on B also NEW serial and mscheck.py), so ~65 min a task; 210 = ~3x. Locally
# (load ~100): binary_search x2 rebuild 1930 s + arms 6 min.
# Result line: status=SAME | DIFFERS (any byte of any input, or any margin: the landing stops) | NO-CHECK (no input, no
# race, or mscheck failed: a coverage gap, listed) | FLOW-FAILED; rows.tsv per input (also flow=SAME/DIFF: OLD's rerun
# vs the sizer's own race.txt, a determinism check, not part of the status), diffs.txt on a difference, CPU / wall old
# vs new per input (user+sys / wall s, the race_find process and its children).
# PREDICTION: SAME on every route with a latch-fed steer race (all 175 specs set INPLACE=1, AUTO_RACE_Z, CA_JOBS=2);
# NO-CHECK only where a route has none. NEW's race_find CPU about 0.4x OLD's (dev input 0.41), wall about 0.2x.
# LOCAL CHECK (bot node, load 70-106; research/data/speed/unseen/racefind/local/): task 1 (binary_search s1 x2, sdf
# 46615871 = spec) SAME on A:r3, A:r4, B (60 races; margins 400 000 SAME; flow=SAME), CPU 122.0 -> 56.4 s, wall 192 ->
# 47 s (t1b, the body before its "B missing" line: SAME, 120.6 -> 56.5 s); task 5 (branchloop s1 p8, sdf d4dd029b = spec,
# rc 1 for the spec's FASM=00000000) SAME on 3 inputs (18 races, margins 120 000 SAME), CPU 32.9 -> 15.8 s. Negative
# controls on task 1's inputs: RF_NEGCTL=1 (NEW seed 12346) DIFFERS, every line; RF_NEGCTL=2 (NEW pip sum x 1/n, not / n)
# DIFFERS by margins only (race.txt byte-identical on all 3 inputs, margins 20 / 20 specs differ).
exec bash research/data/speed/unseen/racefind/rf_task.sh
