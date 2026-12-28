#!/bin/bash
# route_id_test.sh RECIPE SAME_A SAME_B OTHER [SCRATCH] -- fingerprint for a resume wrapper's route identity (helper dynroute,
# 2026-12-22). RECIPE: legacy = the wrappers' `( cd W/route && md5sum *.fasm *.sdf )`; new = route_id.sh (beside this file).
# SAME_A / SAME_B: build38.sh dirs of ONE route (same kernel, seed, export, nextpnr) built in two different directories;
# OTHER: another route (e.g. another seed). Asserts
#   1 id(SAME_A) == id(SAME_B)                      the identity must not depend on the build directory
#   2 id(A moved) == id(SAME_A)                     A's fasm + sdf copied to SCRATCH/mv, A's dir string -> SCRATCH/mv (a rebuild there)
#   3 id(OTHER) != id(SAME_A)                       another route must differ
#   4 id(A moved, one SDF delay +1 ps) != id(A)     normalisation must not hide a delay
#   5 id(A moved, one cell name's line no. changed) != id(A)   ... nor a name outside the build dir
#   6 id(A moved, last fasm line dropped) != id(A)  ... nor the fasm
# Exit 0 if all hold. Expected: legacy FAILS 1 on any kernel whose names carry the path (fold64: yes); new passes all.
set -uo pipefail
RC=$1; A=$(cd "$2" && pwd); B=$(cd "$3" && pwd); O=$(cd "$4" && pwd); S=${5:-${TMPDIR:-/tmp}/route_id_test.$$}
D=$(cd "$(dirname "$0")" && pwd)
id() { if [ "$RC" = legacy ]; then ( cd "$1/route" && md5sum *.fasm *.sdf ); else "$D/route_id.sh" "$1"; fi; }
mv_copy() {   # mv_copy DST: A's route at DST, as if built there
  rm -rf "$1"; mkdir -p "$1/route"; cp "$A"/route/*.fasm "$1/route/"
  for f in "$A"/route/*.sdf; do python3 -I -c 'import sys; sys.stdout.buffer.write(open(sys.argv[1], "rb").read().replace(sys.argv[2].encode(), sys.argv[3].encode()))' "$f" "$A" "$1" > "$1/route/$(basename "$f")"; done
}
bad=0; t() { if [ "$2" = "$3" ]; then echo "  ok    $1"; else echo "  FAIL  $1"; bad=1; fi; }
mkdir -p "$S"; IA=$(id "$A"); echo "recipe $RC; A $A; B $B; other $O; scratch $S"; printf '%s\n' "$IA" | sed 's/^/  id(A) /'
t "1 same route, other build dir: id equal" "$IA" "$(id "$B")"
mv_copy "$S/mv"; t "2 A's files moved to $S/mv: id equal" "$IA" "$(id "$S/mv")"
[ "$IA" != "$(id "$O")" ]; t "3 another route: id differs" 0 $?
mv_copy "$S/dl"; f=$(ls "$S"/dl/route/*.sdf | head -1)
python3 -I - "$f" <<'PY'
import re, sys
p = sys.argv[1]; s = open(p).read()
m = re.search(r'\(INTERCONNECT [^\n]*?\((\d+):(\d+):(\d+)\)', s)
a, b = m.span(1); s = s[:a] + str(int(m.group(1)) + 1) + s[b:]
open(p, 'w').write(s)
PY
[ "$IA" != "$(id "$S/dl")" ]; t "4 one SDF delay +1 ps: id differs" 0 $?
mv_copy "$S/nm"; f=$(ls "$S"/nm/route/*.sdf | head -1)
python3 -I - "$f" <<'PY'
import re, sys
p = sys.argv[1]; s = open(p).read()
m = re.search(r'\.v\\:(\d+)', s)   # a cell name's source line (outside the build dir), first occurrence only
a, b = m.span(1); s = s[:a] + str(int(m.group(1)) + 1) + s[b:]
open(p, 'w').write(s)
PY
[ "$IA" != "$(id "$S/nm")" ]; t "5 one name's line number changed: id differs" 0 $?
mv_copy "$S/fa"; f=$(ls "$S"/fa/route/*.fasm | head -1); sed -i '$d' "$f"
[ "$IA" != "$(id "$S/fa")" ]; t "6 last fasm line dropped: id differs" 0 $?
rm -rf "$S"
[ $bad = 0 ] && echo "VERDICT PASS ($RC)" || echo "VERDICT FAIL ($RC)"; exit $bad
