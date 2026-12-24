#!/usr/bin/env python3
"""e_norace_low.py RJX -- the rule E bd_steer pins with no race_find race (condition not from a link latch) and the
smallest guarded margins: route, pin, req / sel ps, raw and guarded margins, band; and how many sit below 50 / 100 ps."""
import glob, os, re, sys
RJX = sys.argv[1]
RE_RACE = re.compile(r"^(ucond_br\d+\.u\$LUT[56]) \(O[56] cond (\w+),")
RE_E = re.compile(r"^\s+E\s+([+-]?\d+)\s+bd_steer bridge_i\.udut\.(\S+) req bridge_i\.udut\.(\S+)/(\w+) (-?\d+) ps .* sel bridge_i\.udut\.(\S+)/(\w+) (-?\d+) ps .*raw ([+-]?\d+) guarded ([+-]?\d+)")
rows = []
for d in sorted(glob.glob(os.path.join(RJX, "results", "rj_ship_*", "*"))):
    races = set()
    if os.path.exists(os.path.join(d, "race.txt")):
        races = {(m.group(1), m.group(2)) for m in map(RE_RACE.match, open(os.path.join(d, "race.txt"))) if m}
    st = open(os.path.join(d, "result.txt")).read().split()[0] if os.path.exists(os.path.join(d, "result.txt")) else "?"
    kern = re.search(r"kernel=(\S+) seed=(\d+)", open(os.path.join(d, "result.txt")).read()) if os.path.exists(os.path.join(d, "result.txt")) else None
    for band in ("0.20", "0.31"):
        p = os.path.join(d, "report_%s.txt" % band)
        if not os.path.exists(p):
            continue
        for ln in open(p):
            m = RE_E.match(ln)
            if m and m.group(6).startswith("ucond_br") and (m.group(6), m.group(7)) not in races:
                rows.append((int(m.group(10)), int(m.group(9)), int(m.group(5)), int(m.group(8)), band, d[len(RJX):], kern and "%s s%s" % kern.groups(), st, m.group(6) + "/" + m.group(7)))
rows.sort()
print("no-race E rows (both bands):", len(rows), " guarded<50:", sum(r[0] < 50 for r in rows), " <100:", sum(r[0] < 100 for r in rows))
for r in rows[:12]:
    print("guarded %4d raw %5d req %5d sel %5d band %s %s %s %s %s" % r)
