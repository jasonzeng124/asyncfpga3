#!/usr/bin/env python3
"""tools-A/race/capadv.py MDIR C_PREFIX U_PREFIX --out CLS.json  (shard A, 2026-11-29; UNTRUSTED extraction)

simx delay classes for the CAPTURE race (research's rule I) of one link stage C fed by an upstream stage U:
  S (slow): the data side -- U's latch-enable routes, U's latches, the combinational cone from them to C's latches'
            data pins, and those data pins;
  F (fast): the handshake between the two controllers -- every node on a path U -> C (request) or C -> U (ack)
            that crosses no data latch and no other link controller (joins, steers, delay lines included), and C's
            routes to its latches' enable pins and those pins;
  nodes on both sides (shared routing from U) are dropped from both (left at the midpoint, --cdefault M).
It also prints the structural data side (max arcs) per corner. The race is then swept in simx like weaksweep."""
import collections, json, re, sys
M, CP, UP = sys.argv[1:4]; OUT = sys.argv[sys.argv.index("--out") + 1]
N = json.load(open(M + "/net.json")); G = N["gates"]; names = N["nodes"]; idx = {n: i for i, n in enumerate(names)}
cells = json.load(open(M + "/routed.json"))["modules"]["top"]["cells"]
bel = {v["attributes"].get("NEXTPNR_BEL"): k for k, v in cells.items()}
drv = {g["out"]: gi for gi, g in enumerate(G)}
rd = collections.defaultdict(list)
for gi, g in enumerate(G):
    for p, u in enumerate(g["ins"]): rd[u].append((gi, p))
def cellof(g):
    m = re.match(r"^(SLICE_X\d+Y\d+)\.([A-D])LUT\.O([56])$", g["name"])
    return bel.get("%s/%s%sLUT" % m.groups(), "") if m else g["name"]
def through(u):
    for _ in range(400):
        gi = drv.get(u)
        if gi is None or G[gi]["kind"] not in ("pip", "hop"): return u
        u = G[gi]["ins"][0]
    return u
storage = {g["out"] for g in G if g["kind"] in ("lut5", "lut6") and any(through(u) == g["out"] for u in g["ins"])}
lname = lambda u: (cellof(G[drv[u]]).replace("bridge_i.udut.", "") if u in drv else names[u])
ctls = [g["out"] for g in G if g["kind"] in ("lut5", "lut6") and ".ctl." in cellof(g) and g["out"] in storage]
lats = {g["out"] for g in G if g["kind"] in ("lut5", "lut6") and ".lat." in cellof(g) and g["out"] in storage}
C = [u for u in ctls if lname(u).startswith(CP)]; U = [u for u in ctls if lname(u).startswith(UP)]
assert len(C) == 1 and len(U) == 1, (C, U); C, U = C[0], U[0]
ctlset = set(ctls)
def enpin(g, ctl):
    return next((p for p, x in enumerate(g["ins"]) if through(x) == ctl), None)
latC = [(drv[l], enpin(G[drv[l]], C)) for l in lats if enpin(G[drv[l]], C) is not None]
latU = [(drv[l], enpin(G[drv[l]], U)) for l in lats if enpin(G[drv[l]], U) is not None]
def route(u):   # the pip / hop chain feeding pin node u, back to its driver
    out = []
    for _ in range(400):
        gi = drv.get(u)
        if gi is None or G[gi]["kind"] not in ("pip", "hop"): return out
        out.append(u); u = G[gi]["ins"][0]
    return out
fb = lambda g: {i for i, u in enumerate(g["ins"]) if through(u) == g["out"]}
# ---- S: the data side
S = set(); SP = set(); memo = {}
uL = {G[gi]["out"] for gi, _ in latU}
def reaches(u):
    if u in memo: return memo[u]
    memo[u] = False
    if u in uL: memo[u] = True; return True
    gi = drv.get(u)
    if gi is None or u in storage or u in ctlset: return False
    r = False
    for x in G[gi]["ins"]:
        if reaches(x): r = True
    memo[u] = r; return r
for gi, ep in latC:
    g = G[gi]
    for q, x in enumerate(g["ins"]):
        if q == ep or q in fb(g): continue
        if reaches(x): SP.add((g["out"], q))
for u, r in list(memo.items()):
    if r: S.add(u)
for gi, ep in latU:
    SP.add((G[gi]["out"], ep)); S.update(route(G[gi]["ins"][ep]))
# ---- F: the handshake
def reach(src, fwd, stop):
    seen = set(); st = [src]
    while st:
        u = st.pop()
        if u in seen: continue
        seen.add(u)
        if u != src and (u in lats or (u in ctlset and u not in stop)): continue
        if u != src and u in stop: continue
        if fwd:
            for gi, p in rd[u]: st.append(G[gi]["out"])
        else:
            gi = drv.get(u)
            if gi is not None: st.extend(G[gi]["ins"])
    return seen
F = (reach(U, True, {C}) & reach(C, False, {U})) | (reach(C, True, {U}) & reach(U, False, {C}))
F -= {U, C}
FP = set()
for gi, ep in latC:
    FP.add((G[gi]["out"], ep)); F.update(route(G[gi]["ins"][ep]))
both = S & F; S -= both; F -= both
# the controllers' own arcs from their handshake pins: fast too (C rises / falls early)
for X in (U, C):
    g = G[drv[X]]
    for p, x in enumerate(g["ins"]):
        if through(x) != X and (through(x) in F or x in F): FP.add((X, p))
json.dump({"S": sorted(names[u] for u in S) + sorted([names[a], b] for a, b in SP),
           "F": sorted(names[u] for u in F) + sorted([names[a], b] for a, b in FP)}, open(OUT, "w"))
lerp = lambda a, b, c: a + (b - a) * c
amax = lambda e, c: lerp(e["fmax"], e["smax"], c)
for c in (0, 1):
    m2 = {}
    def lp(u):
        if u in m2: return m2[u]
        m2[u] = None; gi = drv.get(u)
        if gi is None: return None
        g = G[gi]
        if u in uL:
            ep = enpin(g, U); t = sum(amax(G[drv[w]]["arcs"][0], c) for w in route(g["ins"][ep])) + amax(g["arcs"][ep], c)
            m2[u] = t; return t
        if u in storage or u in ctlset: return None
        b = None
        for p, x in enumerate(g["ins"]):
            t = lp(x)
            if t is not None and (b is None or t + amax(g["arcs"][p], c) > b): b = t + amax(g["arcs"][p], c)
        m2[u] = b; return b
    d = max((lp(G[drv[a]]["ins"][b]) or 0) + amax(G[drv[a]]["arcs"][b], c) for a, b in SP if a not in uL)
    print("corner %d: data side (U rises -> C's data pins, max arcs) <= A + %d ps" % (c, d))
print("C %s (%d latches), U %s (%d latches); S %d nodes + %d pins, F %d nodes + %d pins, dropped (both) %d"
      % (lname(C), len(latC), lname(U), len(latU), len(S), len(SP), len(F), len(FP), len(both)))
fl = sorted({lname(u)[:30] for u in F if u in drv and G[drv[u]]["kind"] in ("lut5", "lut6")})
print("F's LUTs:", ", ".join(fl))
