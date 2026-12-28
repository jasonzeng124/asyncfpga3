#!/bin/bash
# route.sh ARM SEED TAG SIZES -- one route of the dctl A/B and every check on it (helper dctl, 2026-12-22).
#   ARM ctl (the flow's emission) | dctl (BDC_DCTL_LINKS=ulink_n_trueResult_24); SEED = NEXTPNR_SEED (1 1002 3 4 = s1-s4);
#   TAG names the sizes (ship / u16); SIZES = a sizes.vh used as is (no sizer), the same file for both arms.
# Step 1, build: research/tools/fifteen/lane2.sh LANE_NORUN=1 (cells/hw/build_bench.sh BD_DSP=1 BD_NO_TIGHTEN=1
#   BD_SIZES_GATE=0 BD_SIZES=SIZES NEXTPNR_SEED=SEED, + xray.sdf), the shipped spec's ENV + BDC_AUTO=1, its MLIR
#   (cloud/fixtures/frontend_u4), BDC_AUTO_REWRITES=0: board_rebuild.sh's recipe minus the in-place sizer.
# Step 2, meas: trace38's meas_dump.sh recipe (margin_gate's meas band, fid, ps7_bench FIXED, NRUNS=2, kernel nets
#   dumped): annotate (ANNOTATE_DONE, SDF warnings), BENCHRES vs the C's answers, n60__2_req's rise intervals.
# Step 3, GLS judge at FAST_MIN then SLOW_MAX: research/tools/eventgraph/bench_gate.sh min / max vs the C's answers.
# Step 4, corner_audit.py (report) at bands 0.20 and 0.31 with the flow's rule knobs: every constraint incl. rule K.
# One core per route (every step sequential). ROUTE_NO_CA=1 skips step 4.
set -euo pipefail
if [ $# != 4 ]; then echo "usage: route.sh ARM SEED TAG SIZES"; exit 2; fi
ARM=$1; SEED=$2; TAG=$3; SIZES=$(readlink -f "$4")
if [ ! -s "$SIZES" ]; then echo "no sizes $4"; exit 2; fi
case $ARM in ctl) extra="";; dctl) extra="BDC_DCTL_LINKS=ulink_n_trueResult_24";; *) echo "bad arm"; exit 2;; esac
WD=$SHARED/helpers/dctl; R=/tmp/bot/tmp/dctl/wt; K=varshift; D=${K}_bench_gen   # worktree + GLS / gate work on /tmp (23:16)
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/dctl RUNS=/tmp/bot/tmp/dctl/runs
N=dc_${TAG}_${ARM}_s$SEED; O=$WD/routes/$N; H=$RUNS/hw/$N; M=/tmp/bot/tmp/dctl/gls/$N; CA=$RUNS/ca/$N
mkdir -p "$O" "$RUNS" "$M"; LOG=$O/route.log
log() { echo "$(date -u +%FT%TZ) $*" >> "$LOG"; }
SPEC=$R/research/data/tripfuse/board_comp/varshift_s1.spec
XE=$(sed -n 's/^ENV=//p' "$SPEC"); MO=$(sed -n 's/^MLIR=//p' "$SPEC")
VEC=$WD/vec/varshift.hex; EXP=$WD/vec/varshift.exp
cd "$R"
log "start $N sizes $SIZES ($(md5sum < "$SIZES" | cut -c1-8)) head $(git rev-parse --short HEAD)"
if [ ! -s "$H/$D.sdf" ]; then
  cells/verify/toolchain.sh > "$O/toolchain.txt" 2>&1 || { log "TOOLCHAIN FAILED"; exit 1; }
  rc=0
  # shellcheck disable=SC2086
  env LANE_NORUN=1 BDC_AUTO_REWRITES=0 MLIR_OVERRIDE="$MO" nice -n 5 \
    research/tools/fifteen/lane2.sh "$N" "$N" $K "$SIZES" "$SEED" "$VEC" BDC_AUTO=1 $XE $extra > "$O/build.txt" 2>&1 || rc=$?
  rm -rf "$RUNS/wt/$N"; git -C /tmp/bot/repo worktree prune
  if [ $rc != 0 ]; then log "BUILD FAILED: $(tail -1 "$O/build.txt")"; exit 1; fi
fi
cp "$H/${K}_kernel_bench.v" "$O/"
log "built: $(tail -1 "$O/build.txt") sdf $(md5sum < "$H/$D.sdf" | cut -c1-8) fasm $(md5sum < "$H/$D.fasm" | cut -c1-8) bit $(md5sum < "$H/$D.bit" | cut -c1-8)"
grep -c "bd_link_dc" "$O/${K}_kernel_bench.v" > "$O/dc_count.txt" || true
if ! grep -q "^annotate" "$M/annotate.txt" 2>/dev/null; then
  nice -n 5 "$WD/keep/meas_dump.sh" "$H" $K "$VEC" "$M" > "$O/meas_dump.out" 2>&1 || true
fi
log "meas: $(cat "$M/annotate.txt" 2>/dev/null) $(python3 "$WD/keep/judge.py" "$M/run.log" "$EXP" 2>&1)"
python3 "$WD/keep/period.py" "$M" n60__2_req > "$O/period.txt" 2>&1 || true
log "period: $(sed -n 2p "$O/period.txt")"
python3 "$WD/keep/kwin.py" "$M" > "$O/kwin.txt" 2>&1 || true
log "kwin: $(tail -1 "$O/kwin.txt")"
[ $ARM = dctl ] && { python3 "$WD/keep/capture.py" "$M" ulink_n_trueResult_24_dc0.lt ulink_n_trueResult_24_d1 ulink_n_trueResult_24_d1 > "$O/capture.txt" 2>&1 || true; log "capture: $(sed -n 2p "$O/capture.txt")"; }
for c in min max; do
  nice -n 5 research/tools/eventgraph/bench_gate.sh "$H" $D "/tmp/bot/tmp/dctl/gate/$N/$c" "$VEC" "$EXP" $c > "$O/gate_$c.txt" 2>&1 || true
  log "gate $c: $(tail -1 "$O/gate_$c.txt" | cut -c1-300)"
done
if [ "${ROUTE_NO_CA:-0}" = 1 ]; then log "done $N (no corner_audit)"; exit 0; fi
case "$CA" in /tmp/bot/tmp/dctl/runs/ca/dc_*) rm -rf "$CA";; *) log "refusing to remove $CA"; exit 1;; esac
mkdir -p "$CA/seed1/pnr"
ln -sf "$RUNS/r/$N/xray.sdf" "$CA/seed1/pnr/soak_xray.sdf"; ln -sf "$H/${D}_routed.json" "$CA/seed1/pnr/soak_routed.json"
cp "$SIZES" "$CA/seed1/pnr/sizes.vh"
for c in 0.20 0.31; do
  rc=0
  BD_SKEW_MUXN=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 \
    nice -n 5 python3 research/tools/corner_audit.py "$CA/seed1" --prefix bridge_i.udut. --band $c \
      --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 --out "$CA/rule_$c" > "$O/ca_$c.txt" 2>&1 || rc=$?
  cp "$CA/rule_$c/report.txt" "$O/ca_report_$c.txt" 2>/dev/null || true
  log "ca $c: rc=$rc $(grep -c . "$O/ca_report_$c.txt" 2>/dev/null || echo 0) report lines"
done
# text results to scratch (the GLS / gate work stays on /tmp: scratch's file limit, PROGRAM 23:16)
cp "$M/annotate.txt" "$O/" 2>/dev/null || true; grep BENCHRES "$M/run.log" > "$O/benchres.txt" 2>/dev/null || true
for c in min max; do tail -5 "/tmp/bot/tmp/dctl/gate/$N/$c/"*.log > "$O/gate_${c}_tail.txt" 2>/dev/null || true; done
log "done $N"
