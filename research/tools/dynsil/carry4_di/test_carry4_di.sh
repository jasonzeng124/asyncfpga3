#!/bin/bash
# test_carry4_di.sh REPO OUTDIR -- REPO's cells/gls/fid/xray_delay.py on the extracted two-cell case (fold64 s1 x4,
# npnr_a18 8eb763d9512916cd: an x5LUT's O5 -> CARRY4 DI0, no net into S / CIN), then check.py with REPO's tighten.py.
#   POS o5 / x / unk  the walk from the LUT's input reaches every CO<j> through DI0 and each DI0 -> CO<j> arc is
#                     prjxray-db's at all four corners (O5: CARRY4_O5; AX bypass: bound over CARRY4_AX/_LFF/_LBOTH;
#                     no CY0 pip in the route: bound over all four), read by check.py from timings/<tile>.sdf itself
#   NEG noroute       a non-constant DI net (DI1's) without a route: xray_delay.py must stop (exit 2, "CARRY4 DI arcs
#                     incomplete"), not write an SDF with a DI pin the walks cannot leave
#   NEG noiopath      the CARRY4 has no IOPATH in the template to put its DI arcs after: must stop the same way
# HEAD: POS FAIL (no IOPATH DI: the walk stops at DI0) and NEG FAIL (exit 0, the SDF written).  Patched: all PASS.
# One line: TC=<toolchain> XRAY_DB=<prjxray-db zynq7> test_carry4_di.sh <repo> <outdir>   -> "TEST carry4_di: PASS|FAIL"
set -u
R=$(cd "$1" && pwd); O=$2; H=$(cd "$(dirname "$0")" && pwd); mkdir -p "$O"
X() { PYTHONPATH=$TC/openxc7-src/prjxray python3 "$R/cells/gls/fid/xray_delay.py" "$@"; }
rc=0
for m in o5 x unk; do
  rm -f "$O/case_$m.xray.sdf"
  X --routed "$H/case/case_${m}_routed.json" --sdf "$H/case/case.sdf" --out "$O/case_$m.xray.sdf" > "$O/xray_$m.log" 2>&1
  x=$?
  echo "== POS $m: xray_delay exit $x ($(grep -c 'IOPATH DI' "$O/case_$m.xray.sdf" 2>/dev/null) IOPATH DI lines; $(grep -h 'carry4_di_pins_from' "$O/xray_$m.log" | tr -s ' ' | tr '\n' ' '))"
  if [ -s "$O/case_$m.xray.sdf" ]; then python3 "$H/check.py" "$R" "$O/case_$m.xray.sdf" "$H/case" "$m" || rc=1
  else echo "RESULT FAIL mode=$m (no SDF written)"; rc=1; fi
done
# NEG fixtures, made here from the case (no extra files): DI1's net loses its route; the CARRY4 block loses its IOPATHs
python3 - "$H/case" "$O" <<'PY'
import json, re, sys
c, o = sys.argv[1:3]
case = dict(l.split(" ", 1) for l in open(c + "/case.txt").read().splitlines())
j = json.load(open(c + "/case_o5_routed.json")); top = j["modules"]["top"]
b = top["cells"][case["carry4"]]["connections"]["DI1"][0]
for n, v in top["netnames"].items():
    if v["bits"][0] == b:
        v["attributes"] = {}
json.dump(j, open(o + "/case_noroute_routed.json", "w"))
s = open(c + "/case.sdf").read().split("\n"); out = []; inc = False
for l in s:
    if "(INSTANCE" in l: inc = "carry4" in l
    if inc and "(IOPATH" in l: continue
    out.append(l)
open(o + "/case_noiopath.sdf", "w").write("\n".join(out))
PY
for n in noroute:case_noroute_routed.json:case/case.sdf noiopath:case/case_o5_routed.json:NEGSDF; do
  t=${n%%:*}; r=${n#*:}; r=${r%%:*}; s=${n##*:}
  [ "$r" = case_noroute_routed.json ] && r=$O/$r || r=$H/$r
  [ "$s" = NEGSDF ] && s=$O/case_noiopath.sdf || s=$H/$s
  rm -f "$O/neg_$t.sdf"
  X --routed "$r" --sdf "$s" --out "$O/neg_$t.sdf" > "$O/xray_neg_$t.log" 2>&1; x=$?
  if [ "$x" = 2 ] && grep -q 'CARRY4 DI arcs incomplete' "$O/xray_neg_$t.log" && [ ! -e "$O/neg_$t.sdf" ]; then
    echo "ok   NEG $t: xray_delay stopped (exit 2): $(grep -o 'CARRY4 DI arcs incomplete.*' "$O/xray_neg_$t.log" | cut -c1-150)"
  else echo "FAIL NEG $t: exit $x, SDF $( [ -e "$O/neg_$t.sdf" ] && echo written || echo 'not written') -- a DI pin the walks cannot leave passes silently"; rc=1; fi
done
echo "TEST carry4_di: $([ $rc = 0 ] && echo PASS || echo FAIL) (repo $R, $(git -C "$R" rev-parse --short=10 HEAD 2>/dev/null) dirty=$(git -C "$R" diff --quiet HEAD -- cells/gls/fid 2>/dev/null && echo 0 || echo 1))"
exit $rc
