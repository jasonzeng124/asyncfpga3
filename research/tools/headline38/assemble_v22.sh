#!/bin/bash
# assemble_v22.sh -- v22's headline row: ours = ours_v20.tsv for the 30 kernels v22 leaves alone + ouredge38_v22 (read from the
# farm's out dir, the runner not collecting); Dynamatic = dyn_v20.tsv minus the 7 changed kernels + dynedge38_v22s (minus its
# image_resize BUILD-FAILED rows) + dynedge38_v22pb's image_resize rows. Writes research/data/headline38/{ours_v22,dyn_v22}.tsv,
# table_v22.txt.
set -uo pipefail
cd "$(dirname "$0")/../../.."; H=research/data/headline38; D=${OE22_OUT:-$SHARED/../req/ouredge38_v22/out}   # the farm out dir (the runner had not collected it)
CH="fill fir image_resize mul_example share_test_2 sumi3_mem vector_rescale video_filter"
TMP=$(mktemp)
for t in $(ls $D | sort -n); do printf 'v22\t%s\t%s\n' "$t" "$(head -1 $D/$t/result.txt 2>/dev/null)"; done > $TMP
python3 - "$TMP" "$H/ours_v20.tsv" "$CH" > $H/ours_v22.tsv 2> /tmp/bot/scratch/ours_v22.err <<'PY'
import re, sys, statistics as st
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
python3 - "$H/dyn_v20.tsv" "$H/dynedge38_v22s.tsv" "$H/dynedge38_v22pb.tsv" > $H/dyn_v22.tsv <<'PY'
import sys
ch = {"fill", "fir", "image_resize", "mul_example", "sumi3_mem", "vector_rescale", "video_filter"}
a = open(sys.argv[1]).read().rstrip("\n").split("\n"); print(a[0])
for l in a[1:]:
    if l.split("\t")[0] not in ch: print(l)
for l in open(sys.argv[2]).read().rstrip("\n").split("\n")[1:]:
    if l.split("\t")[0] != "image_resize": print(l)
for l in open(sys.argv[3]).read().rstrip("\n").split("\n")[1:]:
    if l.split("\t")[0] == "image_resize": print(l)
PY
rm -f $TMP
python3 research/tools/headline38/table38.py $H/ours_v22.tsv $H/dyn_v22.tsv  > $H/table_v22.txt
tail -4 $H/table_v22.txt
