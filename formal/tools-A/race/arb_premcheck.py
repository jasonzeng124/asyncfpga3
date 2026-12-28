#!/usr/bin/env python3
"""tools-A/race/arb_premcheck.py (shard A, 2026-11-29, A82; UNTRUSTED)
arb_premcheck.py PARAMS.json DUMP.json: for every RAM clock rise in a simx run, which of A82's races (RamArb premises)
covers it. A race covers a rise te if its launch (the claim's last change to !pc before te) at tL gives t0 = tL - KA - 1
with: the claim = pc on [t0, tL) and = !pc on [tL, te]; zeros = 0 on [t0 + aoZ, te]; zerosC = 0 on [t0 + aoZ, t0 + EclkC];
hones = 1 on [t0 + aoO, te]; t0 + Eclk <= te. Prints, per RAM, the rises covered, and the smallest slack of each premise."""
import json, sys, bisect
P = json.load(open(sys.argv[1])); D = json.load(open(sys.argv[2]))["nodes"]
def wave(n):
    v0, ts = D.get(str(n), [False, []]); return bool(v0), ts
def val(n, t):   # value at time t (after every toggle at or before t)
    v0, ts = wave(n); k = bisect.bisect_right(ts, t); return v0 ^ (k % 2 == 1)
def steady(n, v, a, b):   # n == v on [a, b]
    if a > b: return True
    v0, ts = wave(n)
    if val(n, a) != v: return False
    i = bisect.bisect_right(ts, a); return not (i < len(ts) and ts[i] <= b)
def last_change(n, t):   # last toggle at or before t (or -inf)
    v0, ts = wave(n); k = bisect.bisect_right(ts, t); return ts[k - 1] if k else -10**18
sites = sorted({p["site"] for p in P})
for site in sites:
    races = [p for p in P if p["site"] == site]; clk = races[0]["clk"]
    v0, ts = wave(clk); rises = [t for i, t in enumerate(ts) if (v0 ^ (i % 2 == 1)) is False]  # toggles from 0 to 1
    rises = [ts[i] for i in range(len(ts)) if (v0 if i == 0 else None) is None or True]
    # rising toggles: value just after the toggle is 1
    rises = [t for t in ts if val(clk, t)]
    cov = {p["case"]: 0 for p in races}; unc = []; slack = {}
    for te in rises:
        hit = None
        for p in races:
            c, pc = p["claim"], bool(p["pc"])
            # the launch: the claim's last change at or before te, which must be to !pc
            tL = last_change(c, te)
            if tL < 0 or val(c, tL) != (not pc): continue
            t0 = tL - p["KA"] - 1
            prev = last_change(c, tL - 1)
            ok = prev <= t0 and t0 + p["Eclk"] <= te
            ok = ok and all(steady(z, False, t0 + p["aoZ"], te) for z in p["zeros"])
            ok = ok and all(steady(z, False, t0 + p["aoZ"], t0 + p["EclkC"]) for z in p["zerosC"])
            ok = ok and all(steady(o, True, t0 + p["aoO"], te) for o in p["hones"])
            if ok:
                hit = p["case"]; cov[hit] += 1
                s = {"claim old for": t0 - prev}
                for z in p["zerosC"]: s["zerosC low before t0"] = t0 + p["aoZ"] - last_change(z, t0 + p["aoZ"])
                for o in p["hones"]: s["hone up before t0+aoO"] = t0 + p["aoO"] - last_change(o, t0 + p["aoO"])
                for k, v in s.items():
                    key = (p["case"], k); slack[key] = min(slack.get(key, 10**18), v)
                break
        if hit is None: unc.append(te)
    print("%s: %d clock rises; covered %s; not covered %d%s" % (site, len(rises), cov, len(unc), (" (first at %s)" % unc[:3]) if unc else ""))
    for (c, k), v in sorted(slack.items()): print("   %s %s: min %d ps" % (c, k, v))
