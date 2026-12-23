#!/usr/bin/env python3
"""ctlwall.py REPO HIST.tsv OUT.tsv -- adds ctl_wall (dyn_ctl.sh's 'wall N s', the GLS image + runs at P, P/2 and the flip) per task."""
import subprocess, sys, re, csv
R, H, OUT = sys.argv[1:4]
rows = list(csv.DictReader(open(H), delimiter="\t"))
paths = ["origin/claude/cluster:results/%s/%s/ctl/ctl.txt" % (r["req"], r["task"]) for r in rows]
p = subprocess.run(["git", "-C", R, "cat-file", "--batch"], input="\n".join(paths) + "\n", capture_output=True, text=True)
s, i, out = p.stdout, 0, []
for _ in paths:
    j = s.index("\n", i); hdr = s[i:j]
    if hdr.endswith("missing"): out.append(None); i = j + 1; continue
    n = int(hdr.split()[2]); out.append(s[j+1:j+1+n]); i = j + 1 + n + 1
with open(OUT, "w") as f:
    w = csv.writer(f, delimiter="\t", lineterminator="\n")
    w.writerow(list(rows[0].keys()) + ["ctl_wall"])
    for r, t in zip(rows, out):
        m = re.search(r"wall (\d+) s", t or "")
        w.writerow(list(r.values()) + [m.group(1) if m else "-"])
