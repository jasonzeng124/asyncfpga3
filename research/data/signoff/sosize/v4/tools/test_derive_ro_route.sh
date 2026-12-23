#!/usr/bin/env bash
# test_derive_ro_route.sh TREE ROUTE_DIR OUT [--neg] -- sosize v4 on a recorded route: TREE's signoff_audit.py at SLOW and
# FAST on ROUTE_DIR/{routed.json, xray.sdf} (rule()'s environment; so_jd.sh), then TREE's signoff_joindip.py. PASS iff
# joindip ran (rc 0) and no A'j row failed closed. On lfsr_s1's in-place round-2 route (sosize v3's r2check route,
# rebuilt here: routed d6f34130, xray 4b96ac3d) HEAD fails closed on A'j ucmpi2 ("walk_derive: ...ulink_n52__0_folink.
# ctl.u.u/O6 at level 3 is 7074, its inputs give 7007 (m)") -> FAIL; with derive_ro.patch -> PASS.
# --neg: TREE copied as a symlink farm whose corner_audit.py adds +67 ps to the recorded arrival of every derivation node
# that is a req_only link C node seeded from the level before (the class of node that failed; no name is used) -- a
# real inconsistency of the size seen: the row must fail closed, so the test FAILS.
set -uo pipefail
T=$(cd "$1" && pwd) RD=$2 O=$3; NEG=${4:-}; H=$(dirname "$(readlink -f "$0")")
mkdir -p "$O"
if [ "$NEG" = --neg ]; then
  A=$O/arm; rm -rf "$A"; mkdir -p "$A"
  for f in "$T"/* "$T"/.git; do [ -e "$f" ] && ln -s "$f" "$A/$(basename "$f")"; done
  rm "$A/research"; mkdir -p "$A/research"; for f in "$T"/research/*; do ln -s "$f" "$A/research/$(basename "$f")"; done
  rm "$A/research/tools"; mkdir -p "$A/research/tools"; for f in "$T"/research/tools/* "$T"/research/tools/.[!.]*; do [ -e "$f" ] && ln -s "$f" "$A/research/tools/$(basename "$f")"; done
  rm "$A/research/tools/corner_audit.py" "$A/research/tools/signoff_audit.py"
  cp "$T/research/tools/signoff_audit.py" "$A/research/tools/"   # a real file: it finds corner_audit.py by its resolved path
  python3 - "$T/research/tools/corner_audit.py" "$A/research/tools/corner_audit.py" <<'PY'
import sys
s = open(sys.argv[1]).read()
old = "            a = levels[lvl][pin]\n            if kind != \"s\":\n"
new = ("            a = levels[lvl][pin] + (67 if kind == \"m\" and pin in req_only and seeded(lvl, pin) else 0)   # NEG\n"
       "            if kind != \"s\":\n")
assert s.count(old) == 1, "walk_derive's arrival line not found once"
open(sys.argv[2], "w").write(s.replace(old, new))
PY
  T=$A
fi
"$H/so_jd.sh" "$T" "$RD/routed.json" "$RD/xray.sdf" "$O/so" > "$O/so_jd.txt" 2>&1
L=$(grep -m1 '^signoff_joindip' "$O/so/joindip.log" 2>/dev/null)
fc=$(echo "$L" | sed -n 's/.* \([0-9]*\) failed closed.*/\1/p')
rc=$(sed -n 's/^joindip rc //p' "$O/so/time.txt")
grep '^  failed closed' "$O/so/joindip.log" | cut -c1-220
if [ "$rc" = 0 ] && [ "$fc" = 0 ]; then v=PASS; else v=FAIL; fi
echo "test_derive_ro_route${NEG:+ NEG} ($1 on $RD): $v -- joindip rc ${rc:-?}, failed closed ${fc:-?}; ${L:0:160}"
[ $v = PASS ]
