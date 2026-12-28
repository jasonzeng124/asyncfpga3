#!/usr/bin/env bash
# suite_x4.sh KERNEL SEED [NDRAWS] [MAXIT] -- the per-kernel step since flow v25: suite_one.sh as before (the frontend's
# default form: counted loops x2, predicated loops K = 4), then the same flow on each other form the frontend makes of the
# kernel, and another form ships only if it measures faster.  Nothing here names a kernel.  The forms, in this order:
#   - x4: the counted loops unrolled x4 (bdc/frontend.sh step 4d with FE_UNROLL_N=4: cloud/fixtures/frontend_u4/K, made as
#     research/data/unroll4/fe4.sh makes them), for every kernel whose counted loop the frontend unrolls;
#   - p8: the predicated loops at K = 8 (step 4e with FE_PRED_K=8: cloud/fixtures/frontend_p8/K, made as
#     research/data/pred8v29/README.md says), for every kernel step 4e predicates.  Flow v30 (research/data/pred8v29).
#   - x8 (tried after x4): the counted loops unrolled x8 (step 4d with FE_UNROLL_N=8: cloud/fixtures/frontend_u8/K, made as
#     research/data/unroll8/fe8.sh makes them), for every kernel whose x8 output differs from its x4 output.  Adopted for
#     flow v32 by the u8m rule (research/data/unroll8/README.md "u8m RESULT", 42f9e2f848).  x2 + x4 + x8 in one task does
#     not fit 720 min on some kernels (varshift / quadrec / fold64): a request may run one form per task (SUITE_TAG=F on
#     suite_one.sh, as research/data/unroll8/u8_v30.sh) and apply this script's rule to the per-form lines when it assembles.
#   An other form is tried after every PASSING default route built from the frontend's fixture (rw=none...), and replaces
#   the route shipping so far only if it PASSES with a smaller lat_call_sum_ns (and, where that route is rule-clean, is
#   rule-clean too).  Flow v29 (2026-12-14, adopted from the X4_ALWAYS=1 A/B, research/data/tripfuse, and the knob
#   removed): flows v25-v28 tried x4 only where research/tools/unroll/oshare.py, on the x2 route's timed critical cycle,
#   put the loop's per-trip share at >= 0.5 (research/data/unroll4/README.md); that gate was fitted on v25's unfused
#   routes, and under trip fusion it kept x2 where x4 is 0.78 (horner, 4 seeds), 0.79 (varshift s1) and 0.91
#   (iterative_sqrt s1) of it.  oshare is still computed (when the cycle file exists) and reported, not used.
# The run of a form F (u4 for x4, u8 for x8, p8 for p8) is suite_one.sh with SUITE_TAG=F (routes F_K_S_<it>, results
# $RUNS/suite/K_S_F) and F's fixture copied over build/frontend/K for its length (restored after; one flow per checkout, as
# always), the same seed and environment.  Output: $RUNS/suite/K_S/result.txt becomes the shipped line plus
# " form=x2|x4|x8|p8 oshare=..": for an other form, its run's line and " x2_lat_call_sum_ns=.. x2_sdf=.."; for each form
# not shipped, why (" x4=slower x4_lat_call_sum_ns=.. x4_sdf=..", " p8=FAIL", ...); the default run's own line stays in
# $RUNS/suite/K_S/result_x2.txt.  A kernel with no other form: suite_one.sh's line plus " form=x2 oshare=-".
set -uo pipefail
K=$1; S=$2
R=$(cd "$(dirname "$0")/../../.." && pwd); RUNS=${RUNS:-/home/user/runs}; export RUNS
[ -z "${SUITE_TAG:-}" ] || { echo "$K $S status=BAD-ENV (suite_x4.sh sets SUITE_TAG itself)"; exit 0; }
# X4_ALWAYS was removed in flow v29 (x4 is tried after every passing x2 route); set to anything but 1, its old meaning (the
# oshare gate) is asked for: refused, not ignored (audit T265, 2026-12-15)
[ "${X4_ALWAYS:-1}" = 1 ] || { echo "$K $S status=BAD-ENV (X4_ALWAYS=$X4_ALWAYS asks for the pre-v29 oshare gate, removed in flow v29)"; exit 0; }
O=$RUNS/suite/${K}_$S
# each form's result.txt is cleared before its run: suite_one.sh writes it only at its end, so a run that dies would
# otherwise leave an earlier task's line to be read and shipped (audit T266 Q3; reachable only where RUNS is reused)
rm -f "$O/result.txt" "$O/result_x2.txt"
"$R/research/tools/suite/suite_one.sh" "$@" > /dev/null
L2=$(cat "$O/result.txt" 2>/dev/null); cp "$O/result.txt" "$O/result_x2.txt" 2>/dev/null
out() { echo "$*" | tee "$O/result.txt"; exit 0; }
FORMS=""   # "tag:name" of the other forms this kernel has
for f in u4:x4 u8:x8 p8:p8; do [ -f "$R/cloud/fixtures/frontend_${f%%:*}/$K/comp/handshake_transformed.mlir" ] && FORMS="$FORMS $f"; done
[ -n "$FORMS" ] || out "$L2 form=x2 oshare=-"
kv() { echo "$1" | grep -o " $2=[^ ]*" | head -1 | cut -d= -f2-; }
st=$(kv "$L2" status); it=$(kv "$L2" it); rw=$(kv "$L2" rw)
nt() { local s=""; for f in $FORMS; do s="$s ${f#*:}=not-tried($1)"; done; echo "$s"; }
[ "$st" = PASS ] || out "$L2 form=x2 oshare=-$(nt "x2 status $st")"
case $rw in none*) ;; *) out "$L2 form=x2 oshare=-$(nt "rw=$rw")";; esac
FX=$R/build/frontend/$K/comp/handshake_transformed.mlir
CY=$RUNS/auto/su_${K}_$S/cyc_$it.txt
os=NA
if [ -s "$CY" ]; then
  python3 "$R/research/tools/unroll/oshare.py" "$FX" "$CY" > "$O/oshare.txt" 2>&1
  os=$(grep '^oshare=' "$O/oshare.txt" | tail -1 | grep -o '^oshare=[^ ]*' | cut -d= -f2); os=${os:-NA}
fi
# each other form: its fixture over build/frontend/K for the run, restored after
cp "$FX" "$O/x2_fixture.mlir"
restore() { cp "$O/x2_fixture.mlir" "$FX"; }
trap restore EXIT
BEST=$L2; BF=x2; NOTES=""
for f in $FORMS; do
  tag=${f%%:*}; nm=${f#*:}
  cp "$R/cloud/fixtures/frontend_$tag/$K/comp/handshake_transformed.mlir" "$FX"
  rm -f "$RUNS/suite/${K}_${S}_$tag/result.txt"
  SUITE_TAG=$tag "$R/research/tools/suite/suite_one.sh" "$@" > /dev/null
  restore
  LF=$(cat "$RUNS/suite/${K}_${S}_$tag/result.txt" 2>/dev/null)
  stf=$(kv "$LF" status)
  [ "$stf" = PASS ] || { NOTES="$NOTES $nm=$stf"; continue; }
  lf=$(kv "$LF" lat_call_sum_ns); lb=$(kv "$BEST" lat_call_sum_ns); sdf=$(kv "$LF" sdf)
  # a rule-CLEAN route is replaced only by a rule-clean one (audit T264 Q3, 2026-12-14: PASS does not require rule=clean in
  # suite_one.sh; no farm PASS line was ever not clean, so this changes no shipped route so far)
  rf=$(kv "$LF" rule)
  if [ "$(kv "$BEST" rule)" = clean ] && [ "$rf" != clean ]; then NOTES="$NOTES $nm=not-clean(rule=${rf:-none}) ${nm}_lat_call_sum_ns=$lf ${nm}_sdf=$sdf"; continue; fi
  if python3 -c "import sys; sys.exit(0 if float('$lf') < float('$lb') else 1)" 2>/dev/null; then
    [ "$BF" = x2 ] || NOTES="$NOTES $BF=slower ${BF}_lat_call_sum_ns=$lb ${BF}_sdf=$(kv "$BEST" sdf)"
    BEST=$LF; BF=$nm
  else
    NOTES="$NOTES $nm=slower ${nm}_lat_call_sum_ns=$lf ${nm}_sdf=$sdf"
  fi
done
if [ "$BF" = x2 ]; then out "$L2 form=x2 oshare=$os$NOTES"; fi
out "$BEST form=$BF oshare=$os x2_lat_call_sum_ns=$(kv "$L2" lat_call_sum_ns) x2_sdf=$(kv "$L2" sdf)$NOTES"
