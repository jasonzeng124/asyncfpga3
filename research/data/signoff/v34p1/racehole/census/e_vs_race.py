#!/usr/bin/env python3
"""e_vs_race.py RJX -- per rj result dir (results/rj_ship_*/N): race_find's races (race.txt: steer half, cond pin, mean,
sd) joined with rule E's bd_steer lines (report_0.20.txt / report_0.31.txt: steer half, sel pin, guarded margin, launch).
Prints: for latch-fed steer pins (a race exists) the joint distribution of (z >= 4.5?, min-band E guarded >= 0?);
for E steer pins with no race (condition not from a link latch) the guarded-margin distribution and launch kinds."""
import collections, glob, os, re, sys
RJX = sys.argv[1]
RE_RACE = re.compile(r"^(ucond_br\d+\.u\$LUT[56]) \(O[56] cond (\w+), req (\w+)\) link (\S+): .*margin F - S mean (-?\d+) ps, sd (\d+) ps")
RE_E = re.compile(r"^\s+E\s+([+-]?\d+)\s+bd_steer bridge_i\.udut\.(\S+) req bridge_i\.udut\.(\S+)/(\w+) (-?\d+) ps .* sel bridge_i\.udut\.(\S+)/(\w+) (-?\d+) ps .*launch (\S+) .*guarded ([+-]?\d+)")
joint = collections.Counter(); nor = collections.Counter(); nor_m = []; lat_m = []; worst = []
nroutes = 0; nE = 0
for d in sorted(glob.glob(os.path.join(RJX, "results", "rj_ship_*", "*"))):
    if not os.path.exists(os.path.join(d, "report_0.31.txt")):
        continue
    nroutes += 1
    races = {}
    if os.path.exists(os.path.join(d, "race.txt")):
        for ln in open(os.path.join(d, "race.txt")):
            m = RE_RACE.match(ln)
            if m:
                races[(m.group(1), m.group(2))] = (int(m.group(5)), int(m.group(6)))
    E = {}
    for band in ("0.20", "0.31"):
        p = os.path.join(d, "report_%s.txt" % band)
        if not os.path.exists(p):
            continue
        for ln in open(p):
            m = RE_E.match(ln)
            if not m:
                continue
            half, pin, g, launch = m.group(6), m.group(7), int(m.group(10)), m.group(9)
            if not half.startswith("ucond_br"):
                continue
            k = (half, pin)
            if k not in E or g < E[k][0]:
                E[k] = (g, launch)
    nE += len(E)
    tag = d[len(RJX):]
    for k, (g, launch) in E.items():
        if k in races:
            mu, sd = races[k]; z = mu / sd if sd else 99
            joint[(z >= 4.5, g >= 0)] += 1; lat_m.append(g)
            if z < 4.5 or g < 0:
                worst.append((tag, k, round(z, 2), g))
        else:
            kind = "cmpi" if ".uz_n" in launch or "ucmpi" in launch else ("lat" if ".lat." in launch else launch.split(".")[0])
            nor[(kind, g >= 0)] += 1; nor_m.append(g)
    for k in races:
        if k not in E:
            joint[("race-without-E",)] += 1
print("routes", nroutes, "E steer pins (min over both bands)", nE)
print("latch-fed (race found): (z>=4.5, E guarded>=0) ->", dict(joint))
print("no race (condition not from a link latch): (launch kind, E guarded>=0) ->", dict(nor))
for name, ms in (("latch-fed", lat_m), ("no-race", nor_m)):
    ms.sort()
    if ms:
        print("%s E guarded margin: n %d min %d p1 %d p10 %d median %d" % (name, len(ms), ms[0], ms[len(ms) // 100], ms[len(ms) // 10], ms[len(ms) // 2]))
for w in worst[:20]:
    print("DISAGREE/NEG", w)
