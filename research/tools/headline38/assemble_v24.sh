#!/bin/bash
# assemble_v24.sh -- v24's headline row: ours = ours_v22.tsv for the 35 kernels v24 leaves alone + ouredge38_v24 (video_filter,
# read from the farm's out dir); Dynamatic = dyn_v22.tsv unchanged (v24 changes bdc only, not the input: video_filter's
# fixture is v22's, so Dynamatic's same-input column stands). Writes research/data/headline38/{ours_v24,dyn_v24}.tsv,
# table_v24.txt.
set -uo pipefail
cd "$(dirname "$0")/../../.."; H=research/data/headline38; D=${OE24_OUT:-$SHARED/../req/ouredge38_v24/out}
CH="video_filter"
TMP=$(mktemp)
for t in $(ls $D | sort -n); do printf 'v24\t%s\t%s\n' "$t" "$(head -1 $D/$t/result.txt 2>/dev/null)"; done > $TMP
python3 - "$TMP" "$H/ours_v22.tsv" "$CH" > $H/ours_v24.tsv <<'PY'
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
cp $H/dyn_v22.tsv $H/dyn_v24.tsv
rm -f $TMP
python3 research/tools/headline38/table38.py $H/ours_v24.tsv $H/dyn_v24.tsv > $H/table_v24.txt
tail -4 $H/table_v24.txt
