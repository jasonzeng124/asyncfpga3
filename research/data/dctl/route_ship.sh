#!/bin/bash
# route_ship.sh ARM SEEDIDX -- one AS-SHIPPED route of the dctl A/B (owner 22:34 / 22:38: kernel-only time of the route
# as shipped, lines set by the static sizing rule) and every check on it (helper dctl, 2026-12-22).
#   ARM ctl | dctl (BDC_DCTL_LINKS=ulink_n_trueResult_24) | dctl1 (the same + BDC_DCTL_LDN=1: rule L); SEEDIDX 1..4 = research/data/tripfuse/board_comp/varshift_sI.spec
#   (SEED 1 1002 3 4; the shipped x4 routes of ours_v30.tsv).
# Step 1, build = research/tools/suite/board_rebuild.sh's INPLACE recipe (lane2.sh LANE_NORUN=1, BDC_AUTO=1 + the spec's
#   ENV, its MLIR, its start sizes, nextpnr's in-place sizer research/tools/inplace/size_step.sh with SZ_R = this
#   worktree), plus the arm's knob. ctl must reproduce the spec's SDF md5 (the shipped route); dctl cannot (other cells).
#   SHIP_HW=DIR (ctl only): use an existing rebuild of the shipped route instead (its sdf is checked against the spec).
# Step 2, meas: meas_dump.sh (meas band, fid, FIXED, NRUNS=2), judge vs the C's answers, kwin.py (kernel window per call,
#   core request rise -> done rise; ns per iteration from n60__2_req inside the windows), period.py.
# Step 3, GLS judge at FAST_MIN then SLOW_MAX (bench_gate.sh min / max vs the C's answers).
# Step 4, the sizer's last round: status (clean / short), its rule reports at 0.20 / 0.31 (incl. rule K), the sizes.
# Locally CA_JOBS=1 DRAW_JOBS=1 override the spec's 2 (corner_audit.py: the sensitivity workers are deterministic
# subprocesses, results identical; parallelism only). The sizer still runs its two bands at once: 2 cores while sizing.
set -euo pipefail
if [ $# != 2 ]; then echo "usage: route_ship.sh ARM SEEDIDX"; exit 2; fi
ARM=$1; SI=$2
case $ARM in ctl) extra="";; dctl) extra="BDC_DCTL_LINKS=ulink_n_trueResult_24";;
  dctl1) extra="BDC_DCTL_LINKS=ulink_n_trueResult_24 BDC_DCTL_LDN=1";; *) echo "bad arm"; exit 2;; esac
WD=$SHARED/helpers/dctl; R=/tmp/bot/tmp/dctl/wt; K=varshift; D=${K}_bench_gen   # worktree + GLS / gate work on /tmp (23:16)
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/dctl RUNS=/tmp/bot/tmp/dctl/runs
SPEC=$R/research/data/tripfuse/board_comp/varshift_s$SI.spec
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
SEED=$(get SEED); Z=$(get SIZES); XE=$(get ENV); MO=$(get MLIR); WS=$(get SDF)
N=ds_${ARM}_s$SEED; O=$WD/routes/$N; M=/tmp/bot/tmp/dctl/gls/$N; SDZ=$RUNS/sizer/$N
H=$RUNS/hw/$N
if [ -n "${SHIP_HW:-}" ]; then [ "$ARM" = ctl ] || { echo "SHIP_HW is for ctl"; exit 2; }; H=$(readlink -f "$SHIP_HW"); fi
mkdir -p "$O" "$RUNS" "$M"; LOG=$O/route.log
log() { echo "$(date -u +%FT%TZ) $*" >> "$LOG"; }
VEC=$WD/vec/varshift.hex; EXP=$WD/vec/varshift.exp
cd "$R"
log "start $N spec $SPEC seed $SEED start-sizes $Z head $(git rev-parse --short HEAD) knob '${extra}' hw $H"
if [ ! -s "$H/$D.sdf" ]; then
  [ -z "${SHIP_HW:-}" ] || { log "SHIP_HW has no sdf"; exit 1; }
  cells/verify/toolchain.sh > "$O/toolchain.txt" 2>&1 || { log "TOOLCHAIN FAILED"; exit 1; }
  case "$SDZ" in /tmp/bot/tmp/dctl/runs/sizer/ds_*) rm -rf "$SDZ";; *) log "refusing to remove $SDZ"; exit 1;; esac
  SZE="NEXTPNR_SIZER=$R/research/tools/inplace/size_step.sh NEXTPNR_SIZER_DIR=$SDZ SZ_R=$R SZ_START=$R/$Z"
  rc=0
  # shellcheck disable=SC2086
  env LANE_NORUN=1 BDC_AUTO_REWRITES=0 MLIR_OVERRIDE="$MO" nice -n 5 \
    research/tools/fifteen/lane2.sh "$N" "$N" $K "$R/$Z" "$SEED" "$VEC" BDC_AUTO=1 $XE CA_JOBS=1 DRAW_JOBS=1 $SZE $extra > "$O/build.txt" 2>&1 || rc=$?
  rm -rf "$RUNS/wt/$N"; git -C /tmp/bot/repo worktree prune
  if [ $rc != 0 ]; then log "BUILD FAILED: $(tail -1 "$O/build.txt")"; exit 1; fi
fi
cp "$H/${K}_kernel_bench.v" "$O/"
sdf=$(md5sum < "$H/$D.sdf" | cut -c1-8)
if [ "$ARM" = ctl ]; then m=$([ "$sdf" = "$WS" ] && echo "MATCH (the shipped route)" || echo "MISMATCH: NOT the shipped route"); else m="(dctl: no spec route)"; fi
log "built: sdf $sdf spec $WS $m fasm $(md5sum < "$H/$D.fasm" | cut -c1-8) bit $(md5sum < "$H/$D.bit" | cut -c1-8)"
grep -c "bd_link_dc" "$O/${K}_kernel_bench.v" > "$O/dc_count.txt" || true
# the sizer's rounds (none when SHIP_HW is used)
if [ -d "$SDZ" ]; then
  ZL=$(ls -d "$SDZ"/r[0-9]* 2>/dev/null | sort -V | tail -1)
  if [ -n "$ZL" ]; then
    for r in $(ls -d "$SDZ"/r[0-9]* | sort -V); do echo "$(basename $r) $(cat $r/status.txt 2>/dev/null)"; done > "$O/sizer_rounds.txt"
    cp "$ZL/sizes.vh" "$O/sizes_final.vh" 2>/dev/null || true
    for c in 0.20 0.31; do cp "$ZL/ca/rule_$c/report.txt" "$O/ca_report_$c.txt" 2>/dev/null || true; done
    log "sizer: $(wc -l < "$O/sizer_rounds.txt") rounds, last $(tail -1 "$O/sizer_rounds.txt"); final UXORI15 $(grep -E '_UXORI15 ' "$O/sizes_final.vh" | awk '{print $3}') trueResult_24 $(grep -E 'ULINK_N_TRUERESULT_24' "$O/sizes_final.vh" | sed 's/.*TRUERESULT_24//' | awk '{printf "%s=%s ", $1, $2}')"
  fi
fi
if ! grep -q "^annotate" "$M/annotate.txt" 2>/dev/null; then
  nice -n 5 "$WD/keep/meas_dump.sh" "$H" $K "$VEC" "$M" > "$O/meas_dump.out" 2>&1 || true
fi
log "meas: $(cat "$M/annotate.txt" 2>/dev/null) $(python3 "$WD/keep/judge.py" "$M/run.log" "$EXP" 2>&1)"
python3 "$WD/keep/kwin.py" "$M" > "$O/kwin.txt" 2>&1 || true
log "kwin: $(tail -1 "$O/kwin.txt")"
python3 "$WD/keep/period.py" "$M" n60__2_req > "$O/period.txt" 2>&1 || true
log "period: $(sed -n 2p "$O/period.txt")"
[ $ARM != ctl ] && { python3 "$WD/keep/capture.py" "$M" ulink_n_trueResult_24_dc0.lt ulink_n_trueResult_24_d1 ulink_n_trueResult_24_d1 > "$O/capture.txt" 2>&1 || true; log "capture: $(sed -n 2p "$O/capture.txt")"; }
for c in min max; do
  nice -n 5 research/tools/eventgraph/bench_gate.sh "$H" $D "/tmp/bot/tmp/dctl/gate/$N/$c" "$VEC" "$EXP" $c > "$O/gate_$c.txt" 2>&1 || true
  log "gate $c: $(tail -1 "$O/gate_$c.txt" | cut -c1-300)"
done
# text results to scratch (the GLS / gate work stays on /tmp: scratch's file limit, PROGRAM 23:16)
cp "$M/annotate.txt" "$O/" 2>/dev/null || true; grep BENCHRES "$M/run.log" > "$O/benchres.txt" 2>/dev/null || true
for c in min max; do tail -5 "/tmp/bot/tmp/dctl/gate/$N/$c/"*.log > "$O/gate_${c}_tail.txt" 2>/dev/null || true; done
log "done $N"
