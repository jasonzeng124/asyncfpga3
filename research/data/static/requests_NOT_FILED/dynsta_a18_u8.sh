#!/bin/bash
#CLUSTER array=29,31,33,35,94,98,135,163,165,167,169,203,205,207,209,216,218-219,222,242,244-245,247,276,278,280,282,341,345,382,410,412,414,416,450,452,454,456,463,465-466,469,489,491-492,494 cores=2 mem=32G time=60
# dynsta_a18_u8 (DRAFT, NOT FILED; helper sta, 2026-12-23; PROGRAM 23:16 item 3c "route Dynamatic with the SAME nextpnr
# binary as ours (npnr_a18)", 22:47 "sign off the industry way"): the 23 x8 (u8) routes of research/data/static/dyn_routes.tsv,
# re-routed by npnr_a18 (8eb763d9512916cd) in two arms -- task N <= 247: row N, a18 as it is; task N > 247: row N-247,
# a18 with its two env-switchable always-on parts off (NEXTPNR_ROUTER_CRITW=0 NEXTPNR_ASYNC_PREDICT=0). Per route
# (research/tools/static/dynsta_task.sh -> dynsta_route.sh): build38.sh (TC=npnr_a18, its toolchain.sh must pass),
# gls38.sh up to its gates (prjxray SDF, bits EQUIVALENT), dynsta_cols.sh (dyn_sta.py with the DSP fill at the GLS
# band, the rule corner, SLOW_MAX, and --signoff slow with DYNSTA_U_PS), area.py. No route check (a new route).
# NEEDS AT THE FILING HEAD: helper sta's dyn_sta_dsp.patch (research/tools/suite/dyn_sta.py: DSP fill, --signoff) and
# research/tools/static/ (dynsta_*.sh, area.py, hold_fast.py, clock_crpr.py, collect_cols.py) + research/data/static/dyn_routes.tsv. NOT needed: the xray_delay.py
# patch (without it dyn_sta.py's fill times the registered DSPs from the routed JSON beside the SDF).
# HOLD (fast corner, 22:47 / journal 23:45 direction): per route xray_delay.py --arcs + clock_crpr.py + hold_fast.py --crpr;
# result fields hold / hold_exact_ps / hold_same_ps / hold_crpr_ps / hold_nfail_*. Registered DSP48E1 pins get a hold
# check only with the xray_delay.py patch at the head (else hold_fast.py lists them as untimed cells).
# DYNSTA_U_PS: clock uncertainty for the sign-off column, 0 until the PS7 FCLK value is sourced (TABLE_PLAN 3g); the
# column is re-derivable from sta_so_slow (U is additive on every setup).
# LOCAL CHECK (bot node, load ~90, 2026-12-22 23:54Z): binary_search s1 a18: status=OK in 2 min 45 s, sta_meas 7167.7
# vs 6e5d's 7660.2; more in helper sta's REPORT.md (ab/). time: x2 local <= ~5 min, digitdiv 15 min with the full
# GLS (sdf-only is shorter); x8 builds up to 525 s + gls: x ~3.
# Collect: research/tools/static/collect_cols.py results/dynsta_a18_u8 > research/data/static/dyn_cols_a18_u8.tsv
set -uo pipefail
NT=$SHARED/research_tc/npnr_a18
[ -x "$NT/openxc7/bin/nextpnr-xilinx" ] || { echo "status=FLOW-FAILED (no nextpnr at \$SHARED/research_tc/npnr_a18)" > "$OUT/result.txt"; exit 0; }
[ "$(sha256sum "$NT/openxc7/bin/nextpnr-xilinx" | cut -c1-16)" = 8eb763d9512916cd ] || { echo "status=FLOW-FAILED (npnr_a18 is not 8eb763d9512916cd)" > "$OUT/result.txt"; exit 0; }
N=$(( (TASK - 1) % 247 + 1 ))
export TC=$NT NP_WANT=8eb763d9512916cd DYNSTA_U_PS=${DYNSTA_U_PS:-0}
[ "$TASK" -gt 247 ] && export NEXTPNR_ROUTER_CRITW=0 NEXTPNR_ASYNC_PREDICT=0
research/tools/static/dynsta_task.sh "$N" "$OUT" > "$OUT/log.txt" 2>&1
rc=$?
cat "$OUT/result.txt" 2>/dev/null
exit $rc
