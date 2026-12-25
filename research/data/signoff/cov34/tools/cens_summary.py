#!/usr/bin/env python3
"""cens_summary.py LOG... -- cov34 rcache census summary over cens.log lines (last line per route+corner wins):
routes / pairs done, refused pairs, rows added by kind, margins changed, gap disposition changes by kind, gating gaps and
negative rows head -> patched (every change listed), SH row minimum per corner."""
import re, sys
from collections import Counter
R = re.compile(r"^\S+ (\S+) (slow|fast) rows (\d+)/(\d+) only_head (\d+) only_patched (\d+) \((.*?)\) margin_changed (\d+) "
               r"\((.*?)\) text_only (\d+) \| gaps changed (\d+) \((.*?)\) \| gating gaps (\d+) -> (\d+) \| neg rows (\d+) -> (\d+) "
               r"\| SH rows (\d+) min (\S+)")
last, refused = {}, {}
for f in sys.argv[1:]:
    for l in open(f):
        m = R.match(l)
        if m:
            last[(m.group(1), m.group(2))] = m.groups(); refused.pop((m.group(1), m.group(2)), None)
        elif "Traceback" in l:
            p = l.split()
            if (p[1], p[2]) not in last:
                refused[(p[1], p[2])] = 1
routes = {k[0] for k in last}
print("pairs %d on %d routes; refused pairs %d: %s" % (len(last), len(routes), len(refused), sorted(refused)))
only_p, gapk, margk = Counter(), Counter(), Counter()
shmin = {"slow": None, "fast": None}
for (r, c), g in sorted(last.items()):
    for k, v in eval(g[6] or "{}").items(): only_p[k] += v
    for k, v in eval(g[11] or "{}").items(): gapk[k] += v
    for k, v in eval(g[8] or "{}").items(): margk[k] += v
    if g[4] != "0": print("  ONLY_HEAD", r, c, g[4])
    if g[12] != g[13]: print("  GATING", r, c, g[12], "->", g[13])
    if g[14] != g[15]: print("  NEG", r, c, g[14], "->", g[15])
    if g[7] != "0": print("  MARGIN", r, c, g[7], g[8])
    if g[17] != "-":
        v = int(g[17]); shmin[c] = v if shmin[c] is None else min(shmin[c], v)
print("rows added by kind:", dict(only_p)); print("margins changed by kind:", dict(margk))
print("gap disposition changes:", dict(gapk)); print("SH min per corner:", shmin)
neg_sh = [(r, c, g[17]) for (r, c), g in last.items() if g[17] != "-" and int(g[17]) < 0]
print("SH rows < 0:", neg_sh)
