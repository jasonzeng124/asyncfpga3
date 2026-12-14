#!/usr/bin/env bash
# suite_x4.sh KERNEL SEED [NDRAWS] [MAXIT] -- flow v25's per-kernel step: suite_one.sh as before (the frontend's x2 form),
# then the same flow on the frontend's x4 form where the x2 route's own critical cycle says the loop's per-trip part
# dominates.  research/data/unroll4/README.md (the criterion, its fit on seeds 1-4 and its pre-registered replication on
# seeds 5-8, suite13t_s5a_v24u4r: every condition met).  Nothing here names a kernel:
#   - the x4 form exists for every kernel whose counted loop the frontend unrolls (bdc/frontend.sh step 4d with
#     FE_UNROLL_N=4: cloud/fixtures/frontend_u4/K, made as research/data/unroll4/fe4.sh makes them);
#   - the choice is research/tools/unroll/oshare.py on the shipped x2 route's timed critical cycle (auto/cyc_<it>.txt):
#     O = the loop's per-trip units (header, latch exit test and counter, the steers it controls, links classed by their
#     producer), D = the rest.  x4 when O / (O + D) >= 0.5 (the README's "mostly", stated before the fit).
#   - x4 is considered only for a PASSING x2 route built from the frontend's fixture (rw=none...), the only kind the
#     criterion was measured on, whose cycle the classifier reads with no unit it cannot place (unknown=0).
# The x4 run is suite_one.sh with SUITE_TAG=u4 (routes u4_K_S_<it>, results $RUNS/suite/K_S_u4) and the x4 fixture copied
# over build/frontend/K for its length (restored after; one flow per checkout, as always), the same seed and environment.
# It ships when it PASSES; otherwise the x2 route ships.  Output: $RUNS/suite/K_S/result.txt becomes the shipped line plus
# " form=x2|x4 oshare=..": for form=x4, the x4 run's line and " x2_lat_call_sum_ns=.. x2_sdf=.."; the x2 run's own line
# stays in $RUNS/suite/K_S/result_x2.txt.  A kernel with no x4 form: suite_one.sh's line plus " form=x2 oshare=-".
set -uo pipefail
K=$1; S=$2
R=$(cd "$(dirname "$0")/../../.." && pwd); RUNS=${RUNS:-/home/user/runs}; export RUNS
[ -z "${SUITE_TAG:-}" ] || { echo "$K $S status=BAD-ENV (suite_x4.sh sets SUITE_TAG itself)"; exit 0; }
O=$RUNS/suite/${K}_$S
"$R/research/tools/suite/suite_one.sh" "$@" > /dev/null
L2=$(cat "$O/result.txt" 2>/dev/null); cp "$O/result.txt" "$O/result_x2.txt" 2>/dev/null
out() { echo "$*" | tee "$O/result.txt"; exit 0; }
X4=$R/cloud/fixtures/frontend_u4/$K/comp/handshake_transformed.mlir
[ -f "$X4" ] || out "$L2 form=x2 oshare=-"
kv() { echo "$L2" | grep -o " $1=[^ ]*" | head -1 | cut -d= -f2-; }
st=$(kv status); it=$(kv it); rw=$(kv rw)
[ "$st" = PASS ] || out "$L2 form=x2 oshare=- x4=not-tried(x2 status $st)"
case $rw in none*) ;; *) out "$L2 form=x2 oshare=- x4=not-tried(rw=$rw)";; esac
FX=$R/build/frontend/$K/comp/handshake_transformed.mlir
CY=$RUNS/auto/su_${K}_$S/cyc_$it.txt
if [ "${X4_ALWAYS:-0}" = 1 ]; then
  # X4_ALWAYS=1 (opt-in; unset, this script runs exactly as before): x4 is tried after every PASSING rw=none x2 route,
  # with no oshare gate, and ships only if it PASSES with a smaller lat_call_sum_ns than the x2 route. Why: the gate
  # was fitted on v25's unfused routes; under BDC_TRIP_FUSE it kept x2 where x4 is 0.78 (horner, 4 seeds), 0.79
  # (varshift s1) and 0.91 (iterative_sqrt s1) of it, and was right on lfsrfind s1 (x4 1.10): research/data/tripfuse.
  os=NA
  if [ -s "$CY" ]; then
    python3 "$R/research/tools/unroll/oshare.py" "$FX" "$CY" > "$O/oshare.txt" 2>&1
    os=$(grep '^oshare=' "$O/oshare.txt" | tail -1 | grep -o '^oshare=[^ ]*' | cut -d= -f2); os=${os:-NA}
  fi
else
[ -s "$CY" ] || out "$L2 form=x2 oshare=NA x4=not-tried(no cyc_$it.txt)"
python3 "$R/research/tools/unroll/oshare.py" "$FX" "$CY" > "$O/oshare.txt" 2>&1
OL=$(grep '^oshare=' "$O/oshare.txt" | tail -1)
os=$(echo "$OL" | grep -o '^oshare=[^ ]*' | cut -d= -f2); unk=$(echo "$OL" | grep -o 'unknown=[0-9]*' | cut -d= -f2)
case $os in [0-9]*) ;; *) out "$L2 form=x2 oshare=${os:-NA} x4=not-tried(no share)";; esac
[ "${unk:-1}" = 0 ] || out "$L2 form=x2 oshare=$os x4=not-tried(unknown=$unk)"
python3 -c "import sys; sys.exit(0 if float('$os') >= 0.5 else 1)" || out "$L2 form=x2 oshare=$os"
fi
# x4: the x4 fixture over build/frontend/K for the run, restored after
cp "$FX" "$O/x2_fixture.mlir"
restore() { cp "$O/x2_fixture.mlir" "$FX"; }
trap restore EXIT
cp "$X4" "$FX"
SUITE_TAG=u4 "$R/research/tools/suite/suite_one.sh" "$@" > /dev/null
restore
L4=$(cat "$RUNS/suite/${K}_${S}_u4/result.txt" 2>/dev/null)
st4=$(echo "$L4" | grep -o ' status=[^ ]*' | head -1 | cut -d= -f2)
if [ "$st4" = PASS ] && [ "${X4_ALWAYS:-0}" = 1 ]; then
  l4=$(echo "$L4" | grep -o ' lat_call_sum_ns=[^ ]*' | head -1 | cut -d= -f2); l2=$(kv lat_call_sum_ns)
  # a rule-CLEAN x2 is replaced only by a rule-clean x4 (audit T264 Q3, 2026-12-14: PASS does not require rule=clean in
  # suite_one.sh; no farm PASS line was ever not clean, so this changes no shipped route so far)
  r4=$(echo "$L4" | grep -o ' rule=[^ ]*' | head -1 | cut -d= -f2)
  [ "$(kv rule)" = clean ] && [ "$r4" != clean ] \
    && out "$L2 form=x2 oshare=$os x4=not-clean(rule=${r4:-none}) x4_lat_call_sum_ns=$l4 x4_sdf=$(echo "$L4" | grep -o ' sdf=[^ ]*' | head -1 | cut -d= -f2)"
  python3 -c "import sys; sys.exit(0 if float('$l4') < float('$l2') else 1)" 2>/dev/null \
    || out "$L2 form=x2 oshare=$os x4=slower x4_lat_call_sum_ns=$l4 x4_sdf=$(echo "$L4" | grep -o ' sdf=[^ ]*' | head -1 | cut -d= -f2)"
fi
if [ "$st4" = PASS ]; then
  out "$L4 form=x4 oshare=$os x2_lat_call_sum_ns=$(kv lat_call_sum_ns) x2_sdf=$(kv sdf)"
fi
out "$L2 form=x2 oshare=$os x4=$st4"
