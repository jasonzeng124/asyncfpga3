#!/usr/bin/env python3
"""cost.py BEFORE_SIZES AFTER_SIZES [TRIMS] -- kernel delay elements (BD_SZ_BRIDGE_I_UDUT_*), lines changed; TRIMS
(MACRO=LEN) applied to BEFORE as the shipped effective lengths"""
import re, sys
def rd(p):
    return {m.group(1): int(m.group(2)) for m in (re.match(r"`define\s+(\S+)\s+(\d+)", l) for l in open(p)) if m}
b, a = rd(sys.argv[1]), rd(sys.argv[2])
if len(sys.argv) > 3 and sys.argv[3] != "-":
    for t in open(sys.argv[3]).read().split():
        k, v = t.split("=")
        k = k if k.startswith("BD_SZ_") else "BD_SZ_" + k
        if k in b:
            b[k] = int(v)
K = lambda d: {k: v for k, v in d.items() if k.startswith("BD_SZ_BRIDGE_I_UDUT_")}
b, a = K(b), K(a)
up = {k: (b.get(k, 0), a[k]) for k in a if a[k] > b.get(k, 0)}
dn = {k: (b[k], a.get(k, 0)) for k in b if a.get(k, 0) < b[k]}
print("elements %d -> %d (%+d, %+.1f %%); lines up %d (%+d), down %d (%d)" % (
    sum(b.values()), sum(a.values()), sum(a.values()) - sum(b.values()),
    100.0 * (sum(a.values()) - sum(b.values())) / max(1, sum(b.values())), len(up), sum(y - x for x, y in up.values()),
    len(dn), sum(y - x for x, y in dn.values())))
for k, (x, y) in sorted(up.items(), key=lambda kv: -(kv[1][1] - kv[1][0]))[:8]:
    print("  up   %-46s %3d -> %3d" % (k.replace("BD_SZ_BRIDGE_I_UDUT_", ""), x, y))
for k, (x, y) in sorted(dn.items(), key=lambda kv: (kv[1][1] - kv[1][0]))[:6]:
    print("  down %-46s %3d -> %3d" % (k.replace("BD_SZ_BRIDGE_I_UDUT_", ""), x, y))
