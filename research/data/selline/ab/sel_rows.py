#!/usr/bin/env python3
"""sel_rows.py SAMPLE PICKS TASKS -- the selline A/B's rows (comma list for mk_v34sel.sh): for every kernel of SAMPLE (keep/ab/
tasks_sample.txt: first column, chosen 2026-12-23T20:10:31Z before any result), seeds 1-4 of the v34 refresh's PICKED form
(PICKS = research/data/v34/picks_at_wave2.tsv, collect_v34.py --picks: kernel forms seed1 pick why), as lines of TASKS
(research/data/v34/tasks_v34.txt).  Refuses (exit 1) a kernel whose pick is WAITING / NONE / missing, or a missing line:
the control must have the same (kernel, form, seed) routes the arm runs.  --all: every kernel of PICKS (stage 2)."""
import sys

args = [x for x in sys.argv[1:] if not x.startswith("--")]
sample, picks, tasks = args
picked = {}
for l in open(picks):
    f = l.rstrip("\n").split("\t")
    if f[0] != "kernel" and len(f) >= 4:
        picked[f[0]] = f[3]
if "--all" in sys.argv:
    kernels = sorted(k for k, p in picked.items() if p not in ("WAITING", "NONE"))
else:
    kernels = [l.split()[0] for l in open(sample) if l.strip() and not l.startswith("#")]
lines = {}
for l in open(tasks):
    if l.startswith("#") or not l.strip():
        continue
    n, k, s, f = l.split("\t")[:4]
    lines[(k, f, s)] = n
rows, bad = [], []
for k in kernels:
    f = picked.get(k)
    if f in (None, "WAITING", "NONE"):
        bad.append("%s: pick %s" % (k, f)); continue
    for s in ("1", "2", "3", "4"):
        if (k, f, s) in lines:
            rows.append(lines[(k, f, s)])
        else:
            bad.append("%s %s seed %s: no line in %s" % (k, f, s, tasks))
if bad:
    sys.exit("sel_rows.py: " + "; ".join(bad))
print(",".join(rows))
