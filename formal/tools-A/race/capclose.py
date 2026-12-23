#!/usr/bin/env python3
"""tools-A/race/capclose.py MDIR CTL U [--corner-print]  (shard A, 2026-11-29; UNTRUSTED extraction + arithmetic)

The CLOSE bound of a link stage C's capture race (research's rule I) when the handshake between C and its upstream U
passes a branch (bd_steer) and joins: capsafe.py's three walks, with
  - conjunction forcing: a gate holds v while EVERY pin of a forcing set holds its value (the time is the least over
    the set); a delay line's element AND(prev, join) held at 1 is the fast-fall case;
  - joins (C-elements that are not link controllers) crossed at the source's old value ("no token in flight");
  - at a branch's request LUT (ucond_brN.u$LUT5/6) and its input ack (ucond_brN.uack) ONE pin may be held by a
    premise: the condition keeps the value that selects this side until the close, and the other side's stage stays
    idle (it gets no request while the condition holds);
  - per latch: each latch's own enable route against its own data (capsafe --perbit).
close >= A + r1 (C rises) + r2 (C's rise reaches U's ack) + r3 (U's fall reaches C) + the enable route and arc.
Data: capsafe's (U's latches -> cone -> C's latches, max arcs). Prints both corners and the premises used."""
import collections, json, re, sys, itertools
M, CP, UP = sys.argv[1:4]
N = json.load(open(M + "/net.json")); G = N["gates"]; names = N["nodes"]; idx = {n: i for i, n in enumerate(names)}
BB = json.load(open(M + "/bnd.json")); nid = lambda v: idx[v] if isinstance(v, str) else v
env = {nid(v) for v in BB.get("env", [])}
cells = json.load(open(M + "/routed.json"))["modules"]["top"]["cells"]
bel = {v["attributes"].get("NEXTPNR_BEL"): k for k, v in cells.items()}
drv = {g["out"]: gi for gi, g in enumerate(G)}
def cellof(g):
    m = re.match(r"^(SLICE_X\d+Y\d+)\.([A-D])LUT\.O([56])$", g["name"])
    return bel.get("%s/%s%sLUT" % m.groups(), "") if m else g["name"]
def through(u):
    for _ in range(400):
        gi = drv.get(u)
        if gi is None or G[gi]["kind"] not in ("pip", "hop"): return u
        u = G[gi]["ins"][0]
    return u
lerp = lambda a, b, c: a + (b - a) * c
amin = lambda e, c: lerp(e["fmin"], e["smin"], c)
amax = lambda e, c: lerp(e["fmax"], e["smax"], c)
storage = {g["out"] for g in G if g["kind"] in ("lut5", "lut6") and any(through(u) == g["out"] for u in g["ins"])}
def lname(u):
    gi = drv.get(through(u)); return cellof(G[gi]).replace("bridge_i.udut.", "") if gi is not None else names[u]
RST = nid(BB["boundary"]["rst"]) if "rst" in BB.get("boundary", {}) else None
def constval(u):
    s = through(u)
    if s == RST: return 0
    gi = drv.get(s)
    if gi is None or G[gi]["kind"] != "const": return None
    return 1 if "VCC" in G[gi]["name"].upper() else 0 if "GND" in G[gi]["name"].upper() else None
def fbpins(g): return {i for i, u in enumerate(g["ins"]) if through(u) == g["out"]}
def forces_set(g, S, w, fb):
    """with the pins of S at their values (and fb at w, constants fixed) the LUT outputs w for every other input"""
    k = len(g["ins"]); init = int(g["init"])
    fix = {i: constval(u) for i, u in enumerate(g["ins"])}
    for ad in range(1 << k):
        if any(((ad >> q) & 1) != v for q, v in S): continue
        if any(fix[i] is not None and ((ad >> i) & 1) != fix[i] for i in range(k)): continue
        if any(((ad >> i) & 1) != w for i in fb): continue
        if ((init >> ad) & 1) != w: return False
    return True
def pin_route(u, c, mx):
    t = 0.0
    for _ in range(400):
        gi = drv.get(u)
        if gi is None or G[gi]["kind"] not in ("pip", "hop"): return u, t
        t += (amax if mx else amin)(G[gi]["arcs"][0], c); u = G[gi]["ins"][0]
    return u, t
BR = re.compile(r"ucond_br\d+\.(u\$LUT[56]|uack)$")
PREM = set()
def walk(u, v, src, vsrc, c, depth=0, memo=None):
    """u holds v at least until the returned time after src stops holding vsrc (None: not tied)"""
    if memo is None: memo = {}
    key = (u, v)
    if key in memo: return memo[key]
    memo[key] = None
    if depth > 120: return None
    if u == src: memo[key] = 0.0 if v == vsrc else None; return memo[key]
    gi = drv.get(u)
    if gi is None: return None
    g = G[gi]
    if g["kind"] in ("pip", "hop"):
        r = walk(g["ins"][0], v, src, vsrc, c, depth + 1, memo)
        memo[key] = None if r is None else r + amin(g["arcs"][0], c); return memo[key]
    if g["kind"] not in ("lut5", "lut6"): return None
    fb = set()
    if u in storage:
        if v != vsrc or ".ctl." in cellof(g): return None
        fb = fbpins(g); PREM.add("%s = %d (no token in flight)" % (lname(u)[:44], v))
    free = [q for q, x in enumerate(g["ins"]) if constval(x) is None and q not in fb]
    isbr = bool(BR.search(cellof(g)))
    best = None
    sets = [[(q, b)] for q in free for b in (0, 1)] + [[(q, b), (p, d)] for q, p in itertools.combinations(free, 2) for b in (0, 1) for d in (0, 1)]
    for S in sets:
        if not forces_set(g, S, v, fb): continue
        if len(S) == 2 and (forces_set(g, S[:1], v, fb) or forces_set(g, S[1:], v, fb)): continue   # not minimal
        ts = []; prem = []
        for q, b in S:
            r = walk(g["ins"][q], b, src, vsrc, c, depth + 1, memo)
            if r is None:
                if isbr and len(S) == 2 and not prem: prem.append((q, b)); continue   # held by the branch premise
                ts = None; break
            ts.append(r + amin(g["arcs"][q], c))
        if not ts: continue
        t = min(ts)
        if best is None or t > best[0]: best = (t, prem)
    if best is None: return None
    for q, b in best[1]: PREM.add("%s pin %d (%s) = %d (branch premise)" % (lname(u)[:30], q, lname(g["ins"][q])[:34], b))
    memo[key] = best[0]; return best[0]
def held(Cn, w, src, vsrc, c):
    g = G[drv[Cn]]; fb = fbpins(g); best = None
    for q, u in enumerate(g["ins"]):
        if q in fb or constval(u) is not None: continue
        for v in (0, 1):
            if not forces_set(g, [(q, v)], w, fb): continue
            r = walk(u, v, src, vsrc, c)
            if r is not None:
                r += amin(g["arcs"][q], c)
                if best is None or r > best: best = r
    return best
ctls = [g["out"] for g in G if g["kind"] in ("lut5", "lut6") and ".ctl." in cellof(g) and g["out"] in storage]
Cn = [u for u in ctls if lname(u).startswith(CP)]; Un = [u for u in ctls if lname(u).startswith(UP)]
assert len(Cn) == 1 and len(Un) == 1, (len(Cn), len(Un)); Cn, Un = Cn[0], Un[0]
L = []; latU = set()
for gi, g in enumerate(G):
    if g["kind"] not in ("lut5", "lut6") or ".lat." not in cellof(g) or g["out"] not in storage: continue
    for p, u in enumerate(g["ins"]):
        if through(u) == Cn: L.append((gi, p))
        if through(u) == Un: latU.add(g["out"])
def dpins(g, ep):
    k = len(g["ins"]); init = int(g["init"]); fb = fbpins(g); fix = {i: constval(u) for i, u in enumerate(g["ins"])}
    out = []
    for q in range(k):
        if q == ep or q in fb or fix[q] is not None: continue
        if any(((init >> ad) & 1) != ((init >> (ad ^ (1 << q))) & 1) for ad in range(1 << k)
               if ((ad >> ep) & 1) == 1 and all(v is None or ((ad >> i) & 1) == v for i, v in fix.items())): out.append(q)
    return out
for c in (0, 1):
    PREM.clear()
    r1 = held(Cn, 0, Un, 0, c); r2 = held(Un, 1, Cn, 0, c); r3 = held(Cn, 1, Un, 1, c)
    memo = {}
    def lp(u):
        if u in memo: return memo[u]
        memo[u] = None; gi = drv.get(u)
        if gi is None or u in env: return None
        g = G[gi]
        if u in latU:
            ep = next(p for p, x in enumerate(g["ins"]) if through(x) == Un)
            memo[u] = pin_route(g["ins"][ep], c, True)[1] + amax(g["arcs"][ep], c); return memo[u]
        if u in storage: return None
        b = None
        for p, x in enumerate(g["ins"]):
            if constval(x) is not None: continue
            t = lp(x)
            if t is not None and (b is None or t + amax(g["arcs"][p], c) > b): b = t + amax(g["arcs"][p], c)
        memo[u] = b; return b
    worst = None
    for gi, ep in L:
        g = G[gi]; en = pin_route(g["ins"][ep], c, False)[1] + amin(g["arcs"][ep], c)
        for q in dpins(g, ep):
            t = lp(g["ins"][q])
            if t is None: continue
            t += amax(g["arcs"][q], c)
            # A74: the latch's feedback window (route + pin arc, max) and H_RUNT's 20 ps
            t += max((pin_route(g["ins"][f], c, True)[1] + amax(g["arcs"][f], c) for f in fbpins(g)), default=0.0) + 20.0
            if None in (r1, r2, r3): continue
            cl = r1 + r2 + r3 + en
            if worst is None or (cl - t) / (cl + t) < worst[3]: worst = (cl, t, lname(g["out"]), (cl - t) / (cl + t))
    print("corner %d: r1 %s, r2 %s, r3 %s" % (c, *("%.0f" % x if x is not None else "None" for x in (r1, r2, r3))))
    if worst: print("  close >= A + %.0f ps, data <= A + %.0f ps (latch %s): slack %+.0f, kappa_lo %.3f" % (worst[0], worst[1], worst[2], worst[0] - worst[1], worst[3]))
    print("  premises: " + "; ".join(sorted(PREM)))
