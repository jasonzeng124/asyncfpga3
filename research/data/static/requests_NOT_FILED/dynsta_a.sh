#!/bin/bash
#CLUSTER array=1-28,30,32,34,36-93,95-97,99-134,136-162,164,166,168,170-202,204,206,208,210-215,217,220-221,223-241,243,246 cores=2 mem=16G time=45
# dynsta_a (DRAFT, NOT FILED; helper sta, 2026-12-22, owner 22:38 UTC "the headline is STATIC timing on both sides"):
# Dynamatic's static columns on the 224 x2 / x4 / p8 routes of research/data/static/dyn_routes.tsv (every Dynamatic route the
# static headline / validation tables use; task N = row N): the route rebuilt as dg_task.sh's step 1 rebuilds it
# (build38.sh from $SHARED/dyn38/FRONT/K, manifest checked; gls38.sh only up to its gates: prjxray SDF, bits EQUIVALENT; the image's nextpnr 6e5d224472232d5d; VAL routes
# with vdyn.sh's set-up as dg_task.sh applies it), then research/tools/suite/dyn_sta.py WITH the DSP fill at the measured
# band, at the sizing rule's data corner (the matched margin, research/data/static/MARGIN.md) and at SLOW_MAX, with and
# without the fill (research/tools/static/dynsta_cols.sh). ROUTE CHECK: dyn_sta --dsp off at the GLS band must equal
# the row's ref_sta_ps (the table's recorded sta_ps), else status=ROUTE-DIFFERS and the row is not used.
# NEEDS AT THE FILING HEAD: the sta helper's dyn_sta_dsp.patch (research/tools/suite/dyn_sta.py) and
# research/tools/static/ + research/data/static/dyn_routes.tsv. With rcache landed, step 1 should become a cache hit
# (rcache's Dynamatic entries hold gls/xray.sdf + gls/san_routed.json: those two files are all dynsta_cols.sh reads).
# LOCAL CHECK (bot node, load ~75, 2026-12-22): share_test_2 s3 / s4 (front), mul_example s1 / s2 (front_v22): 4 / 4
# status=OK with the route check passing, 3.5-5 min wall each; plus a batch of the DSP kernels' routes (helper sta
# REPORT.md, rb2_results.txt).
# time: history ($SHARED/val_dyn phases.txt, research/data/unroll8 / pred8v29 dyn_local): build 28 s mean / 525 s max
# (u8), gls 81 / 387 s; six dyn_sta runs 10-60 s each; x ~3 of the longest. mem: rebuilds need 16G, x8 32G.
# Collect: research/tools/static/collect_cols.py results/dynsta_a > research/data/static/dyn_cols_a.tsv; then
# research/tools/static/mk_static.sh.
set -uo pipefail
research/tools/static/dynsta_task.sh "$TASK" "$OUT" > "$OUT/log.txt" 2>&1
rc=$?
cat "$OUT/result.txt" 2>/dev/null
exit $rc
