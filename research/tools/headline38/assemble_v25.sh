#!/bin/bash
# assemble_v25.sh -- v25's headline row (flow v25 = v24 + suite_x4.sh: x4 where the x2 route's O share >= 0.5). v25 changes
# four kernels' netlists, countloop / xorshift / twoloops / quadrec, whose x4 routes are v24u4r's (seeds 5-8;
# research/data/unroll4/README.md "FLOW v25 LANDED"). ours = ours_v24.tsv for the other 34 + ouredge38_u4 (read from the
# farm's out dir); Dynamatic = dyn_v24.tsv minus those 4 + dynedge38_u4s.tsv (Dynamatic at its GLS edge on the same x4
# input, seeds 1-4). Writes research/data/headline38/{ours_v25,dyn_v25}.tsv, table_v25.txt.
set -uo pipefail
cd "$(dirname "$0")/../../.."; H=research/data/headline38; D=${OEU4_OUT:-$SHARED/../req/ouredge38_u4/out}
CH="countloop xorshift twoloops quadrec"
TMP=$(mktemp)
for t in $(ls $D | sort -n); do printf 'v25\t%s\t%s\n' "$t" "$(head -1 $D/$t/result.txt 2>/dev/null)"; done > $TMP
python3 - "$TMP" "$H/ours_v24.tsv" "$CH" > $H/ours_v25.tsv <<'PY'
import re, sys
keys = "status kernel seed edge first_fail removed lat_ship lat_edge ratio cyc_ship cyc_edge ship_repro ke nextpnr runs".split()
ch = set(sys.argv[3].split())
old = open(sys.argv[2]).read().rstrip("\n").split("\n")
print(old[0])
for l in old[1:]:
    if l.split("\t")[3] not in ch: print(l)
for l in open(sys.argv[1]):
    p, t, r = (l.rstrip("\n").split("\t", 2) + [""])[:3]
    d = dict(re.findall(r"(\w+)=(\S+)", r))
    if not d: d = {"status": "MISSING"}
    print("\t".join([p, t] + [d.get(k, "NA") for k in keys]))
PY
python3 - "$H/dyn_v24.tsv" "$H/dynedge38_u4s.tsv" "$CH" > $H/dyn_v25.tsv <<'PY'
import sys
ch = set(sys.argv[3].split())
a = open(sys.argv[1]).read().rstrip("\n").split("\n"); b = open(sys.argv[2]).read().rstrip("\n").split("\n")
assert a[0] == b[0], "dyn tsv headers differ"
print(a[0])
for l in a[1:]:
    if l.split("\t")[0] not in ch: print(l)
for l in b[1:]:
    assert l.split("\t")[0] in ch, l
    print(l)
PY
rm -f $TMP
python3 research/tools/headline38/table38.py $H/ours_v25.tsv $H/dyn_v25.tsv > $H/table_v25.txt
tail -4 $H/table_v25.txt
