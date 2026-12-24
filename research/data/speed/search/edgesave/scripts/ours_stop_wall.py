#!/usr/bin/env python3
"""ours_stop_wall.py RAW_PKL PERTASK_TSV -- (first helper's inline script, saved verbatim but for the arguments) the stop's
saving on our edge tasks in wall: each task's gls-sim wall (phases.txt) x its runs' cut share of simulated time
(ours_stop_pertask.tsv from ours_stop_replay.py)."""
import pickle, re, collections, sys
R = pickle.load(open(sys.argv[1],"rb"))["files"]
pt = {}
for l in open(sys.argv[2]).read().splitlines()[1:]:
    a = l.split("\t"); pt[(a[0], a[1])] = (int(a[2]), int(a[3]))
tot = collections.Counter(); fl = collections.defaultdict(collections.Counter)
for (req, tid), (sim, cut) in pt.items():
    ph = R.get("results/%s/%s/phases.txt" % (req, tid)) or ""
    m = re.search(r"^gls-sim\s+(\d+)", ph, re.M); mt = re.search(r"^total\s+(\d+)", ph, re.M)
    if not m or not mt or sim == 0: tot["no phases"] += 1; continue
    g, T = int(m.group(1)), int(mt.group(1))
    w = g * cut / sim
    f = re.sub(r"\d+$", "", req)
    for d in (tot, fl[f]):
        d["tasks"] += 1; d["gls"] += g; d["total"] += T; d["cut"] += w
print("our edge tasks with phases.txt: %d; task wall %.1f h, gls-sim %.1f h; stop at the first failing batch cuts ~%.1f h of gls-sim wall (%.1f%% of gls-sim, %.1f%% of task wall); estimate = each task's gls-sim wall x its runs' cut share of simulated time; no phases: %d"
      % (tot["tasks"], tot["total"]/3600, tot["gls"]/3600, tot["cut"]/3600, 100*tot["cut"]/tot["gls"], 100*tot["cut"]/tot["total"], tot["no phases"]))
for f in sorted(fl):
    d = fl[f]; print("  %-18s %4d tasks: wall %7.1f h, gls-sim %6.1f h, cut %5.1f h (%4.1f%% of wall)" % (f, d["tasks"], d["total"]/3600, d["gls"]/3600, d["cut"]/3600, 100*d["cut"]/max(1,d["total"])))
