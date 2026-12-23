#!/usr/bin/env bash
# test_dyn_ctl.sh BUILD PERIOD_PS OUT -- research/tools/ctl/dyn_ctl.sh on one REAL Dynamatic route (a build38.sh dir with
# its complete gls38.sh image, e.g. research/tools/static/dynsta_task.sh's OUT/dyn38/K_sS with KEEP_BUILD=1; PERIOD_PS its
# static period rounded up to 10 ps, as dynsta_task.sh passes it), and the controls' own negative control
# (research/data/speed/held/switch_land/MUSTFAIL.md: a judge that ignores the expected values must make both report BAD):
#   case 1  dyn_ctl.sh in this tree: "ctl_neg=ok ctl_flip=ok"
#   case 2  NEG: the same dyn_ctl.sh in a copy of the tree (symlinks; OUT/negtree) whose research/tools/dyn38/judge38.py
#           says VERDICT PASS whatever it found: ctl_neg=BAD(passed_at_P/2_..) and ctl_flip=BAD(flip_at_call_..), for
#           that reason (not BAD(tool:..))
# Prints PASS / FAIL per case (with wall and CPU); exit 1 on any FAIL. At a tree without dyn_ctl.sh case 1 FAILs.
set -uo pipefail
B=$(cd "$1" && pwd); P=$2; mkdir -p "$3"; OUT=$(cd "$3" && pwd)
R=$(cd "$(dirname "$0")/../../.." && pwd)
bad=0
chk() { if eval "$2"; then echo "PASS $1"; else echo "FAIL $1: $3"; bad=1; fi; }
L1=$( [ -x "$R/research/tools/ctl/dyn_ctl.sh" ] && /usr/bin/time -o "$OUT/c1.time" -f "%e s wall, %U s user + %S s sys" \
  "$R/research/tools/ctl/dyn_ctl.sh" "$B" "$OUT/c1" "$P" 2> "$OUT/c1.err" | tail -1)
chk "case 1 (P=$P): both controls ok ($(tail -1 "$OUT/c1.time" 2>/dev/null))" '[ "$L1" = "ctl_neg=ok ctl_flip=ok" ]' "got '${L1:-nothing (no dyn_ctl.sh?)}'"
NT=$OUT/negtree; rm -rf "$NT"; mkdir -p "$NT/research/tools/dyn38"
for f in "$R"/* "$R"/.git; do b=$(basename "$f"); [ "$b" = research ] || ln -s "$f" "$NT/$b"; done
for f in "$R"/research/*; do b=$(basename "$f"); [ "$b" = tools ] || ln -s "$f" "$NT/research/$b"; done
for f in "$R"/research/tools/*; do b=$(basename "$f"); [ "$b" = dyn38 ] || ln -s "$f" "$NT/research/tools/$b"; done
for f in "$R"/research/tools/dyn38/*; do b=$(basename "$f"); [ "$b" = judge38.py ] || ln -s "$f" "$NT/research/tools/dyn38/$b"; done
sed 's/^    v = "PASS" if not bad and nrun == len(exp) else "FAIL"$/    v = "PASS"  # NEG: always PASS (test_dyn_ctl.sh case 2)/' \
  "$R/research/tools/dyn38/judge38.py" > "$NT/research/tools/dyn38/judge38.py"
grep -q '# NEG: always PASS' "$NT/research/tools/dyn38/judge38.py" || { echo "FAIL case 2: the NEG patch did not apply"; exit 1; }
L2=$( [ -x "$NT/research/tools/ctl/dyn_ctl.sh" ] && /usr/bin/time -o "$OUT/c2.time" -f "%e s wall, %U s user + %S s sys" \
  "$NT/research/tools/ctl/dyn_ctl.sh" "$B" "$OUT/c2" "$P" 2> "$OUT/c2.err" | tail -1)
chk "case 2 NEG (judge38 always PASS): both controls BAD for that reason ($(tail -1 "$OUT/c2.time" 2>/dev/null))" \
  '[[ $L2 == "ctl_neg=BAD(passed_at_P/2_"*") ctl_flip=BAD(flip_at_call_"*")" ]]' "got '${L2:-nothing}'"
rm -rf "$NT"
exit $bad
