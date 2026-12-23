#!/usr/bin/env bash
# test_route_ctl.sh HWDIR DESIGN VECFILE EXPFILE POINT XRAY_SDF OUT -- research/tools/ctl/route_ctl.sh on one REAL judged
# route (rebuilt byte for byte; its verdict at POINT a PASS, with EXPFILE from the C and GATE_MEMEXP as its judge had them),
# and the controls' own negative control (research/data/speed/held/switch_land/MUSTFAIL.md: "a judge that ignores the
# expected values (verdict code patched to always PASS, in a copy) must make both report BAD"):
#   case 1  route_ctl.sh in this tree: "ctl_fail=ok ctl_flip=ok"; ctl.txt names the flipped call J and the all-1 verdict
#           is a FAIL, the flip verdict "FAIL J/N ... stopped at batch J," (or, unstopped, the re-judge PASS)
#   case 2  NEG: the same route_ctl.sh in a copy of the tree (symlinks; OUT/negtree) whose research/tools/eventgraph/
#           bench_gate.sh prints PASS whatever its verdict code decided: BOTH fields must be BAD, for that reason
#           (ctl_fail=BAD(PASS_at_all1:..), ctl_flip=BAD(flip_at_call_J_passed)), not BAD(tool:..)
# Prints PASS / FAIL per case; exit 1 on any FAIL. At a tree without route_ctl.sh case 1 FAILs.
set -uo pipefail
HW=$1; D=$2; V=$3; E=$4; PT=$5; XS=$6; OUT=$7
R=$(cd "$(dirname "$0")/../../.." && pwd)
mkdir -p "$OUT"; OUT=$(cd "$OUT" && pwd)
bad=0
chk() { if eval "$2"; then echo "PASS $1"; else echo "FAIL $1: $3"; bad=1; fi; }
# case 1
t0=$SECONDS
L1=$( [ -x "$R/research/tools/ctl/route_ctl.sh" ] && /usr/bin/time -o "$OUT/c1.time" -f "%e s wall, %U s user + %S s sys" \
  "$R/research/tools/ctl/route_ctl.sh" "$HW" "$D" "$OUT/c1" "$V" "$E" "$PT" "$XS" 2> "$OUT/c1.err" | tail -1)
w1=$(tail -1 "$OUT/c1.time" 2>/dev/null || echo "$((SECONDS - t0)) s")
chk "case 1 ($PT): both controls ok ($w1)" '[ "$L1" = "ctl_fail=ok ctl_flip=ok" ]' "got '${L1:-nothing (no route_ctl.sh?)}'"
if [ -s "$OUT/c1/ctl.txt" ]; then
  J=$(sed -n 's/^ctl_flip: J \([0-9]*\) .*/\1/p' "$OUT/c1/ctl.txt" | head -1)
  chk "case 1: all-1 verdict is a FAIL" 'grep -q "^ctl_fail: verdict at all1: FAIL " "$OUT/c1/ctl.txt"' "$(grep 'verdict at all1' "$OUT/c1/ctl.txt")"
  chk "case 1: flip fails exactly call J=$J" 'grep -qE "^ctl_flip: verdict .*: FAIL $J/[0-9]+ .*\| stopped at batch $J," "$OUT/c1/ctl.txt" || grep -q "against the unflipped values: PASS" "$OUT/c1/ctl.txt"' \
    "$(grep 'ctl_flip: verdict' "$OUT/c1/ctl.txt")"
fi
# case 2: NEG tree -- every directory on the way to bench_gate.sh is a real directory of symlinks; bench_gate.sh a patched copy
NT=$OUT/negtree; rm -rf "$NT"; mkdir -p "$NT/research/tools/eventgraph"
for f in "$R"/* "$R"/.git; do b=$(basename "$f"); [ "$b" = research ] || ln -s "$f" "$NT/$b"; done
for f in "$R"/research/*; do b=$(basename "$f"); [ "$b" = tools ] || ln -s "$f" "$NT/research/$b"; done
for f in "$R"/research/tools/*; do b=$(basename "$f"); [ "$b" = eventgraph ] || ln -s "$f" "$NT/research/tools/$b"; done
for f in "$R"/research/tools/eventgraph/*; do b=$(basename "$f"); [ "$b" = bench_gate.sh ] || ln -s "$f" "$NT/research/tools/eventgraph/$b"; done
# the verdict word only: the rest of the line (the counts, the stop note) is the judge's own, so a NEG verdict still parses
sed -e 's/^print("%s %d\/%d cycles %d %s%s%s" % ("PASS" if passed else "FAIL",/print("%s %d\/%d cycles %d %s%s%s" % ("PASS" if True else "FAIL",/' \
  -e '/^print("%s %d\/%d cycles %d %s%s%s" % ("PASS" if True else "FAIL",/i # NEG: always PASS (test_route_ctl.sh case 2)' \
  "$R/research/tools/eventgraph/bench_gate.sh" > "$NT/research/tools/eventgraph/bench_gate.sh"
chmod +x "$NT/research/tools/eventgraph/bench_gate.sh"
[ "$(diff "$R/research/tools/eventgraph/bench_gate.sh" "$NT/research/tools/eventgraph/bench_gate.sh" | grep -c '^>')" = 2 ] \
  && grep -q '^# NEG: always PASS' "$NT/research/tools/eventgraph/bench_gate.sh" || { echo "FAIL case 2: the NEG patch did not apply"; exit 1; }
t0=$SECONDS
L2=$( [ -x "$NT/research/tools/ctl/route_ctl.sh" ] && "$NT/research/tools/ctl/route_ctl.sh" "$HW" "$D" "$OUT/c2" "$V" "$E" "$PT" "$XS" 2> "$OUT/c2.err" | tail -1)
w2=$((SECONDS - t0))
# BAD for the reason the NEG plants (a pass at all-1; the flipped call passing), not a tool failure
chk "case 2 NEG (judge always PASS): both controls BAD for that reason ($w2 s)" \
  '[[ $L2 == "ctl_fail=BAD(PASS_at_all1:"*") ctl_flip=BAD(flip_at_call_"*"_passed)" ]]' "got '${L2:-nothing}'"
rm -rf "$NT"
exit $bad
