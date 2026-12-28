#!/usr/bin/env python3
"""cens_cmp.py HEAD/result.json PATCHED/result.json -- one line: rows only in one, margin changes (by rule), gap
dispositions changed (by kind, head -> patched), Ix margins changed, the patched SH rows' minimum, negative rows and
GATE gaps before / after; then the changed items."""
import json, sys
from collections import Counter
a, b = (json.load(open(p)) for p in sys.argv[1:3])
ka, kb = set(a["cons"]), set(b["cons"])
marg = sorted(k for k in ka & kb if a["cons"][k][1] != b["cons"][k][1])
txt = sorted(k for k in ka & kb if a["cons"][k][1] == b["cons"][k][1] and a["cons"][k] != b["cons"][k])
neg = lambda r: sorted(k for k, c in r["cons"].items() if isinstance(c[1], int) and c[1] < 0 and c[0] not in ("D", "a", "j"))
ga = {(g[0], g[1]): g for g in a["gaps"]}
gb = {(g[0], g[1]): g for g in b["gaps"]}
gch = sorted(k for k in set(ga) | set(gb) if (ga.get(k) or [None] * 5)[2:4] != (gb.get(k) or [None] * 5)[2:4])
gate = lambda G: sum(1 for g in G.values() if g[2] == "GATE" or (g[2] == "MEASURED" and (g[3] or 0) < 0))
sh = [c[1] for k, c in b["cons"].items() if c[0] == "SH"]
print("rows %d/%d only_head %d only_patched %d (%s) margin_changed %d (%s) text_only %d | gaps changed %d (%s) | "
      "gating gaps %d -> %d | neg rows %d -> %d | SH rows %d min %s | rc %s/%s miss %s/%s" % (
          len(ka), len(kb), len(ka - kb), len(kb - ka), dict(Counter(b["cons"][k][0] for k in kb - ka)), len(marg),
          dict(Counter(a["cons"][k][0] for k in marg)), len(txt), len(gch),
          dict(Counter("%s:%s->%s" % (k[0], (ga.get(k) or [0, 0, "-"])[2], (gb.get(k) or [0, 0, "-"])[2]) for k in gch)),
          gate(ga), gate(gb), len(neg(a)), len(neg(b)), len(sh), min(sh) if sh else "-", a["rc"], b["rc"],
          a.get("miss"), b.get("miss")))
for k in marg[:20]:
    print("  margin", k, a["cons"][k][1], "->", b["cons"][k][1])
for k in gch[:40]:
    x, y = ga.get(k), gb.get(k)
    print("  gap", k, (x or [0, 0, "-", None])[2:4], "->", (y or [0, 0, "-", None])[2:4], "|", (y or x)[4][:160])
for k in sorted(kb - ka)[:40]:
    print("  new", k, b["cons"][k][1], b["cons"][k][3][:140])
