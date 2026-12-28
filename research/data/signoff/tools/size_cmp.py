#!/usr/bin/env python3
"""size_cmp.py ROUTE... -- signoff_size.py's proposals (runs/size/<route>_{slow,fast}/sizes.vh) merged as merge_rules.py
merges bands (per line the larger), against the shipped sizes.vh (routes/<route>/seed1/pnr/sizes.vh). One sizer step
on the shipped route, no reroute: the elements a line would get, not a verified size."""
import os, re, sys
B = "/tmp/bot/tmp/signoff"
def rd(p):
    d = {}
    for ln in open(p):
        m = re.match(r"`define\s+(\S+)\s+(\d+)", ln)
        if m:
            d[m.group(1)] = int(m.group(2))
    return d
for r in sys.argv[1:]:
    ship = rd("%s/routes/%s/seed1/pnr/sizes.vh" % (B, r))
    cs = {c: rd("%s/runs/size/%s_%s/sizes.vh" % (B, r, c)) for c in ("slow", "fast")
          if os.path.exists("%s/runs/size/%s_%s/sizes.vh" % (B, r, c))}
    if len(cs) < 2:
        print(r, "missing corner(s):", sorted(cs)); continue
    keys = [k for k in ship if k.startswith("BD_SZ_BRIDGE_I_UDUT_")]
    merged = {k: max(cs["slow"].get(k, ship[k]), cs["fast"].get(k, ship[k])) for k in keys}
    def tot(d): return sum(d.get(k, ship[k]) for k in keys)
    up = sorted(((merged[k] - ship[k], k) for k in keys if merged[k] > ship[k]), reverse=True)
    dn = sorted((merged[k] - ship[k], k) for k in keys if merged[k] < ship[k])
    print("%s: %d lines, shipped %d elements; sign-off (a) sizer: slow %d, fast %d, merged %d (%+d, %+.1f %%); "
          "%d line(s) up (+%d), %d down (%d); binding corner of the up lines: slow %d, fast %d"
          % (r, len(keys), tot(ship), tot(cs["slow"]), tot(cs["fast"]), tot(merged), tot(merged) - tot(ship),
             100.0 * (tot(merged) - tot(ship)) / tot(ship), len(up), sum(u for u, _ in up), len(dn), sum(u for u, _ in dn),
             sum(1 for _, k in up if cs["slow"].get(k, 0) >= cs["fast"].get(k, 0)),
             sum(1 for _, k in up if cs["fast"].get(k, 0) > cs["slow"].get(k, 0))))
    print("   up:", ", ".join("%s %d->%d" % (k.replace("BD_SZ_BRIDGE_I_UDUT_", ""), ship[k], merged[k]) for _, k in up[:10]))
    print("   down:", ", ".join("%s %d->%d" % (k.replace("BD_SZ_BRIDGE_I_UDUT_", ""), ship[k], merged[k]) for _, k in dn[:10]))
