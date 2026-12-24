#!/bin/bash
# collect38.sh REF... -- one TSV row per task of ouredge38_a/b/c (REF: origin/claude/cluster:results/ouredge38_X), from
# each task's result.txt (research/tools/ouredge/edge_task.sh's key=value line) on stdout; per kernel the mean and range
# of the edge's per-call ratio (lat_edge / lat_ship) on stderr.
#   research/tools/ouredge/collect38.sh origin/claude/cluster:results/ouredge38_{a,b,c} > ouredge38.tsv
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd); TMP=$(mktemp)
for ref in "$@"; do
  br=${ref%%:*}; dir=${ref#*:}; p=${dir##*_}
  for t in $(git -C "$R" ls-tree --name-only "$br:$dir" 2>/dev/null | grep -E '^[0-9]+$' | sort -n); do
    printf '%s\t%s\t%s\n' "$p" "$t" "$(git -C "$R" show "$ref/$t/result.txt" 2>/dev/null | head -1)"
  done
done > "$TMP"
python3 - "$TMP" <<'PY'
import re, sys, statistics as st
keys = "status kernel seed edge first_fail removed lat_ship lat_edge ratio cyc_ship cyc_edge ship_repro ke nextpnr runs kwin kwtail kwin_edge".split()   # kwin (ship's) / kwtail / kwin_edge: the kernel window (ps; research/data/kwin), NA before it
print("\t".join(["part", "task"] + keys))
per = {}
for l in open(sys.argv[1]):
    p, t, r = (l.rstrip("\n").split("\t", 2) + [""])[:3]
    d = dict(re.findall(r"(\w+)=(\S+)", r))
    print("\t".join([p, t] + [d.get(k, "NA") for k in keys]))
    if d.get("status") in ("EDGE", "EDGE-AT-FLOOR") and d.get("ratio", "NA") != "NA":
        per.setdefault(d["kernel"], []).append(float(d["ratio"]))
for k in sorted(per):
    v = per[k]
    print("%-20s n=%d mean %.4f range %.4f-%.4f" % (k, len(v), st.mean(v), min(v), max(v)), file=sys.stderr)
PY
rm -f "$TMP"
