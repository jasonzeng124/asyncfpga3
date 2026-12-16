#!/bin/bash
# assemble_v26.sh -- v26's headline row (flow v26 = v25 + literal links + the C-element return gate + the runt monitor's
# .ucap. exclusion; research/data/suite_v26/README.md). Ours, one row per v26 route (research/data/suite/board/v26, 152
# specs): the 94 routes whose sdf differs from the v25 headline row's spec take their ouredge38_v26* row (parts of
# research/data/ouredge38/tasks_v26.txt, read from origin/claude/cluster results/NAME/T/result.txt; ouredge38_v26a's task 2
# from its local rerun, research/data/ouredge38/local_v26a_t2, the farm's node failed); the 58 byte-identical routes keep
# their row in ours_v25.tsv (same kernel and suite seed). Dynamatic = dyn_v25.tsv as it is: v26's forms are v25's (x4 on
# countloop / xorshift / twoloops / quadrec, x2 elsewhere; suite_v26 (2) 16 / 16 and 0). A part not finished yet gives
# MISSING rows, which table38.py leaves out: the table then says PARTIAL at its head.
# Writes research/data/headline38/{ours_v26.tsv, dyn_v26.tsv, table_v26.txt}, and the 37-kernel form (Dynamatic =
# dyn_v25s.tsv, which has share_test_2's edge): dyn_v26s.tsv, table_v26s.txt.
set -uo pipefail
cd "$(dirname "$0")/../../.."; H=research/data/headline38
git fetch -q origin claude/cluster 2>/dev/null
python3 - > $H/ours_v26.tsv <<'PY'
import glob, os, re, subprocess, sys
REQ = {"v26a": "ouredge38_v26a", "v26b": "ouredge38_v26b", "v26vf": "ouredge38_v26vf2", "v26c": "ouredge38_v26c",
       "v26d": "ouredge38_v26d"}
LOCAL = {("v26a", 2): "research/data/ouredge38/local_v26a_t2/result.txt"}
keys = "status kernel seed edge first_fail removed lat_ship lat_edge ratio cyc_ship cyc_edge ship_repro ke nextpnr runs".split()
spec_ks = lambda p: re.match(r"(.+)_s(\d+)\.spec$", os.path.basename(p)).groups()
parts, n = {}, {}
for l in open("research/data/ouredge38/tasks_v26.txt"):
    if l.startswith("#") or not l.strip():
        continue
    pt, spec, _ = l.rstrip("\n").split("\t")
    n[pt] = n.get(pt, 0) + 1
    parts[spec_ks(spec)] = (pt, n[pt])
old = open("research/data/headline38/ours_v25.tsv").read().rstrip("\n").split("\n")
hdr = old[0].split("\t")
v25 = {}
for l in old[1:]:
    d = dict(zip(hdr, l.split("\t")))
    v25[(d["kernel"], d["seed"])] = l
print(old[0])
miss = []
for sp in sorted(glob.glob("research/data/suite/board/v26/*.spec")):
    k, s = spec_ks(sp)
    if (k, s) in parts:
        pt, t = parts[(k, s)]
        if (pt, t) in LOCAL:
            r = open(LOCAL[(pt, t)]).read()
        else:
            r = subprocess.run(["git", "show", "origin/claude/cluster:results/%s/%d/result.txt" % (REQ[pt], t)],
                               capture_output=True, text=True).stdout
        d = dict(re.findall(r"(\w+)=(\S+)", r.split("\n")[0]))
        if not d.get("status"):
            d = {"status": "MISSING", "kernel": k}
        if d.get("kernel", k) != k:
            sys.exit("assemble_v26: %s task %d is %s, not %s" % (REQ[pt], t, d.get("kernel"), k))
        d["kernel"], d["seed"] = k, s            # the suite seed (the result line carries the placer seed)
        print("\t".join([pt, str(t)] + [d.get(x, "NA") for x in keys]))
    elif (k, s) in v25:
        print(v25[(k, s)])
    else:
        miss.append("%s s%s" % (k, s))
if miss:
    sys.exit("assemble_v26: unchanged routes with no v25 row: " + ", ".join(miss))
PY
[ "${PIPESTATUS[0]}" = 0 ] || exit 1
cp $H/dyn_v25.tsv $H/dyn_v26.tsv
nm=$(awk -F'\t' 'NR > 1 && $3 == "MISSING"' $H/ours_v26.tsv | wc -l)
{ [ "$nm" -gt 0 ] && echo "PARTIAL: $nm of $(( $(wc -l < $H/ours_v26.tsv) - 1 )) v26 routes have no ouredge row yet (status MISSING), $(date -u +%FT%TZ)"
  python3 research/tools/headline38/table38.py $H/ours_v26.tsv $H/dyn_v26.tsv; } > $H/table_v26.txt
cp $H/dyn_v25s.tsv $H/dyn_v26s.tsv
{ [ "$nm" -gt 0 ] && echo "PARTIAL: $nm v26 routes have no ouredge row yet (status MISSING), $(date -u +%FT%TZ)"
  python3 research/tools/headline38/table38.py $H/ours_v26.tsv $H/dyn_v26s.tsv; } > $H/table_v26s.txt
tail -4 $H/table_v26.txt; tail -3 $H/table_v26s.txt | head -1
