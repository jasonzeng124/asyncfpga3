#!/bin/bash
# mk_tasks_v34.sh [--check] -- writes research/data/v34/tasks_v34.txt, the refresh's task lines (README.md sec. 2), from the
# checkout it runs in: coverage set f = research/tools/headline38/suite_full.txt's kernels less the six with no route on
# either side today (OUT below, each with its reason), every form whose fixture is committed in cloud/fixtures
# (frontend = x2, frontend_u4 / _u8 / _p8), and the netlist md5 each form's fixture emits here (v32_emit, flow v30's bdc
# environment; the body refuses a task whose fixture emits anything else).
# Seeds (PROGRAM 4.4: 4 per (kernel, form) for tables; 4.2: pick the form per kernel, on routes other than the ones reported):
#   a kernel with ONE form:     seeds 1-4, all reported                          -> wave 1
#   a kernel with SEVERAL forms: seed 1 of every form (the pick: the fastest CLEAN seed-1 route at SLOW_MAX) -> wave 1;
#                                seeds 2-5 of every form, filed only for the picked form                     -> wave 2
# Line numbers are fixed once written (a request names them in ROWS); --check recomputes and compares (exit 1 on a change).
set -uo pipefail
MODE=${1:-}   # read once: the loops below reuse the positional parameters (set -- FORMS), so "$1" there is a form
R=$(cd "$(dirname "$0")/../../.." && pwd); cd "$R" || exit 1
. research/data/v34/v34_code.sh
OUT_K="expint matrix test_constant_array matvec complexdiv external_integration"
declare -A WHY=([expint]="PNR-TIMEOUT 4/4 at v30 (build investigation open)" [matrix]="the judge's 1.2 ms batch bound"
  [test_constant_array]="bdc feature missing (constant arrays)" [matvec]="bdc feature missing"
  [complexdiv]="Dynamatic's frontend refuses it (translate-llvm-to-std)" [external_integration]="Dynamatic's frontend refuses it (translate-llvm-to-std)")
T=$(mktemp "${TMPDIR:-/tmp}/tasks_v34.XXXXXX")
{
echo "# research/data/v34/tasks_v34.txt -- flow v34's refresh, one line per (kernel, seed, form); written by mk_tasks_v34.sh at"
echo "# $(git rev-parse --short=10 HEAD) ($(research/tools/static/rule_code.sh . | cut -d' ' -f1)); columns: n kernel seed form wave expect"
echo "# (expect = v32_emit of the form's committed fixture).  wave 1 = seed 1 of every form + seeds 2-4 of one-form kernels;"
echo "# wave 2 = seeds 2-5 of every form of a several-form kernel (filed for the picked form only)."
for k in $OUT_K; do echo "# not tasked: $k -- ${WHY[$k]}"; done
} > "$T"
KS=$(grep -v '^#' research/tools/headline38/suite_full.txt | cut -f1)
declare -A FORMS
for k in $KS; do
  case " $OUT_K " in *" $k "*) continue;; esac
  f=""
  for x in x2 u4 u8 p8; do d=frontend; [ $x = x2 ] || d=frontend_$x
    [ -f cloud/fixtures/$d/$k/comp/handshake_transformed.mlir ] && f="$f $x"; done
  FORMS[$k]=$f
done
emit() {   # the body's input: the x2 comp dir with the form's handshake file in it (v34_build.sh), emitted as the body does
  local W r; W=$(mktemp -d "${TMPDIR:-/tmp}/v34em.XXXXXX"); cp cloud/fixtures/frontend/$1/comp/* "$W/"
  [ "$2" = x2 ] || cp cloud/fixtures/frontend_$2/$1/comp/handshake_transformed.mlir "$W/handshake_transformed.mlir"
  r=$(v32_emit "$W/handshake_transformed.mlir"); rm -rf "$W"; echo "$r"; }
n=0
declare -A EMC
for k in $KS; do [ -n "${FORMS[$k]:-}" ] || continue; for f in ${FORMS[$k]}; do EMC[$k:$f]=$(emit "$k" "$f"); done; done
for k in $KS; do [ -n "${FORMS[$k]:-}" ] || continue; for f in ${FORMS[$k]}; do n=$((n + 1)); echo "$n	$k	1	$f	1	${EMC[$k:$f]}"; done; done >> "$T"
n=$(grep -vc '^#' "$T")
for k in $KS; do [ -n "${FORMS[$k]:-}" ] || continue; set -- ${FORMS[$k]}; [ $# = 1 ] || continue
  for s in 2 3 4; do n=$((n + 1)); echo "$n	$k	$s	$1	1	${EMC[$k:$1]}"; done; done >> "$T"
for k in $KS; do [ -n "${FORMS[$k]:-}" ] || continue; set -- ${FORMS[$k]}; [ $# -gt 1 ] || continue
  for f in ${FORMS[$k]}; do for s in 2 3 4 5; do n=$((n + 1)); echo "$n	$k	$s	$f	2	${EMC[$k:$f]}"; done; done; done >> "$T"
if grep -v '^#' "$T" | awk -F'\t' '$6 == "FAIL"' | grep -q .; then echo "mk_tasks_v34.sh: bdc refuses: $(grep -v '^#' "$T" | awk -F'\t' '$6 == "FAIL" {print $2 "/" $4}' | tr '\n' ' ')" >&2; fi
if [ "$MODE" = --check ]; then
  if diff <(grep -v '^#' "$T") <(grep -v '^#' research/data/v34/tasks_v34.txt) > "$T.diff"; then echo "tasks_v34.txt: same lines ($(grep -vc '^#' "$T"))"; rm -f "$T" "$T.diff"; exit 0
  else echo "tasks_v34.txt differs from this checkout's:"; cat "$T.diff"; rm -f "$T" "$T.diff"; exit 1; fi
fi
mv "$T" research/data/v34/tasks_v34.txt
echo "tasks_v34.txt: $(grep -vc '^#' research/data/v34/tasks_v34.txt) lines, wave 1 $(grep -v '^#' research/data/v34/tasks_v34.txt | awk -F'\t' '$5 == 1' | wc -l), wave 2 candidates $(grep -v '^#' research/data/v34/tasks_v34.txt | awk -F'\t' '$5 == 2' | wc -l)"
