#!/usr/bin/env python3
"""part_times.py HIST2.tsv ROUTES_DIR -- per part of the re-judge wave: rows, the history's slowest task (status.txt seconds,
max over every request that ran the row: the wave + its reruns), the projected slowest task and time = 3 x projected,
rounded up to 15 min, max 720 (farm rule: ~3x the same tasks' history).
om rows ran WITHOUT controls (oma / omb at f095e385ee, omc at f1a2454308: dynsta_task.sh had no dyn_ctl.sh before
22c1cfb598), so their projection adds the controls: om seconds + IMG (the full GLS image the controls need: 200 s, u8 400 s,
dynbuf's part model) + the slowest ctl wall ('wall N s' of ctl/ctl.txt) of any controlled row of the same kernel / form,
and at least the slowest controlled row of the same kernel / form. Every other row: its own seconds (rows without a time:
launch failures, the still-RUNNING f22 30: listed)."""
import csv, sys, math, collections
H, RD = sys.argv[1], sys.argv[2]
rows = list(csv.DictReader(open(H), delimiter="\t"))
PARTS = [("om", "a", 1, 35, "32G"), ("om", "b", 36, 275, "16G"), ("om", "c", 276, 385, "16G"),
         ("f20", "a", 1, 71, "32G"), ("f20", "b", 72, 311, "16G"), ("f20", "c", 312, 551, "16G"), ("f20", "d", 552, 625, "16G"),
         ("f22", "a", 1, 71, "32G"), ("f22", "b", 72, 311, "16G"), ("f22", "c", 312, 551, "16G"), ("f22", "d", 552, 719, "16G"),
         ("edn22", "", 1, 20, "16G"), ("ompb", "", 1, 84, "16G"), ("alt", "a", 1, 4, "32G"), ("alt", "b", 5, 128, "16G")]
route = {}
for rt in set(p[0] for p in PARTS):
    for l in open("%s/routes_%s.tsv" % (RD, rt)):
        if l.startswith("#") or not l.strip(): continue
        f = l.rstrip("\n").split("\t"); route[(rt, int(f[0]))] = f
sec = collections.defaultdict(int); ctlkf = collections.defaultdict(int); totkf = collections.defaultdict(int)
for r in rows:
    k = (r["rt"], int(r["task"]))
    if r["seconds"].isdigit(): sec[k] = max(sec[k], int(r["seconds"]))
    if r["ctl_wall"].isdigit():
        f = route[k]; kf = (f[1], f[3])
        ctlkf[kf] = max(ctlkf[kf], int(r["ctl_wall"]))
        if r["seconds"].isdigit(): totkf[kf] = max(totkf[kf], int(r["seconds"]))
print("part\trows\tmem\thist_max_s\thist_max_row\tproj_max_s\tproj_max_row\ttime_min\tno_time_rows\thist_sum_h\tproj_sum_h")
tot_h = tot_p = 0
for rt, pa, a, b, mem in PARTS:
    hm = (0, "-"); pm = (0, "-"); nt = []; hs = ps = 0
    for n in range(a, b + 1):
        f = route[(rt, n)]; kf = (f[1], f[3]); s = sec.get((rt, n), 0)
        if not s: nt.append(str(n))
        if rt == "om":
            img = 400 if f[3] == "u8" else 200
            p = max(s + img + ctlkf.get(kf, 0), totkf.get(kf, 0)) if s else totkf.get(kf, 0)
        else:
            p = s
        hs += s; ps += p
        if s > hm[0]: hm = (s, "%d %s %s" % (n, f[1], f[3]))
        if p > pm[0]: pm = (p, "%d %s %s" % (n, f[1], f[3]))
    t = min(720, int(math.ceil(3 * pm[0] / 60.0 / 15.0)) * 15)
    tot_h += hs; tot_p += ps
    print("%s%s\t%d\t%s\t%d\t%s\t%d\t%s\t%d\t%s\t%.1f\t%.1f" % (rt, pa, b - a + 1, mem, hm[0], hm[1], pm[0], pm[1], t, ",".join(nt) or "-", hs / 3600, ps / 3600))
print("# total task-hours: history %.1f, projected %.1f (2 cores per task)" % (tot_h / 3600, tot_p / 3600))
