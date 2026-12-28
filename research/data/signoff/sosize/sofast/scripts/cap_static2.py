#!/usr/bin/env python3
"""cap_static2.py ROUTED_JSON XRAY_SDF -- cap_static.py with the gang's ack join modelled: per RAM gang (the bd_mems whose
usetup lines share one request driver D) and corner (min / worst / max as cap_static.py):
  A_k   = D -> usetup_k -> ubuf_k -> uco_k -> its input pin of the ack join (shortest path)
  C_k   = D -> usetup_k -> ubuf_k -> RAM k's CLKARDCLK
  close = max_k A_k + (join output -> each ucap LUT's enable pin, shortest)    (the C-element fires on its last input)
  data  = C_k + CLK->DO + DO -> the ucap LUT's data pin (latest bit of RAM k)
  margin per RAM k = min over its ucap LUTs of close - data. Static, no scatter: a prediction of gen_cap_mon.py's CAP
  timing, not a verdict."""
import json, re, sys, heapq, collections
rj, sdf = sys.argv[1:3]
cells = json.load(open(rj))["modules"]["top"]["cells"]
IC = re.compile(r"\(INTERCONNECT (\S+)/(\S+) (\S+)/(\S+) \((\d+):(\d+):(\d+)\) \((\d+):(\d+):(\d+)\)\)")
IOP = re.compile(r"\(IOPATH (\S+) (\S+) \((\d+):(\d+):(\d+)\) \((\d+):(\d+):(\d+)\)\)")
un = lambda s: s.replace("\\", "")
fan = collections.defaultdict(list); iops = collections.defaultdict(list); ctype = {}; inst = ct = None
for l in open(sdf):
    m = IC.search(l)
    if m:
        g = m.groups(); fan[(un(g[0]), g[1])].append((un(g[2]), g[3], (int(g[4]), int(g[6])))); continue
    m = re.search(r"\(CELLTYPE \"(\S+)\"\)", l)
    if m: ct = m.group(1); continue
    m = re.search(r"\(INSTANCE (\S*)\)", l)
    if m: inst = un(m.group(1)); ctype[inst] = ct; continue
    m = IOP.search(l)
    if m and inst:
        g = m.groups(); iops[inst].append((g[0], g[1], (int(g[2]), int(g[4]))))
isch = lambda c: re.search(r"\.chain\.g\[\d+\]\.u$", c) is not None
isram = lambda c: ctype.get(c, "").startswith("RAMB")
def band(corner, kind): return {"min": 0.0, "max": 1.0}.get(corner, {"chain": 0.21, "ram": 1.0}.get(kind, 0.288))
def v(lohi, b): return lohi[0] + b * (lohi[1] - lohi[0])
def icd(dst, lohi, c): return v(lohi, band(c, "chain" if isch(dst) else "x"))
def iod(cell, lohi, c): return v(lohi, band(c, "chain" if isch(cell) else ("ram" if isram(cell) else "x")))
def orig(cn):
    r = {}
    for k, val in cells[cn]["attributes"].items():
        if k.startswith("X_ORIG_PORT_A"):
            for o in val.split(): r[o] = k[len("X_ORIG_PORT_"):]
    return r
def dijkstra(src, targets, c):
    dist = {src: 0.0}; out = {}; pq = [(0.0, src)]
    while pq and len(out) < len(targets):
        d, (cl, p) = heapq.heappop(pq)
        if d > dist.get((cl, p), 1e18): continue
        for (dc, dp, lohi) in fan.get((cl, p), []):
            nd = d + icd(dc, lohi, c)
            if (dc, dp) in targets and nd < out.get((dc, dp), 1e18): out[(dc, dp)] = nd
            if isram(dc): continue
            for (ip, op, l2) in iops.get(dc, []):
                if ip == dp:
                    n2 = nd + iod(dc, l2, c)
                    if n2 < dist.get((dc, op), 1e18): dist[(dc, op)] = n2; heapq.heappush(pq, (n2, (dc, op)))
    return out
rams = sorted(cn for cn in cells if isram(cn) and cn.startswith("bridge_i.udut."))
gangs = collections.defaultdict(list)
for ram in rams:
    mem = ram.rsplit(".", 1)[0]
    drv = [(sc, sp) for (sc, sp), lst in fan.items() for (dc, dp, _) in lst if dc == mem + ".usetup.chain.g[0].u"]
    if not drv:   # usetup 0: ubuf fed directly
        drv = [(sc, sp) for (sc, sp), lst in fan.items() for (dc, dp, _) in lst if dc == mem + ".gplain.ubuf"]
    gangs[drv[0] if drv else None].append(ram)
def walk(src, base, n, c):
    """explicit walk src pin -> base.chain.g[0..n-1] (each element through the pin fed by the previous one: bd_mem_ff's
    elements are ANDed with the line's input, so a shortest path would take that shortcut, which is the FALL); returns
    (time at the last element's O6 or src if n == 0, last pin)"""
    t = 0.0; prev = src
    for i in range(n):
        e = f"{base}.chain.g[{i}].u"
        a = [(dp, lohi) for (dc, dp, lohi) in fan.get(prev, []) if dc == e]
        if not a: return None, None
        io = [l2 for (ip, op, l2) in iops[e] if ip == a[0][0]]
        t += icd(e, a[0][1], c) + (iod(e, io[0], c) if io else 0.0); prev = (e, "O6")
    return t, prev
def arc(src, dst, c, pinpfx=""):
    a = [(dp, lohi) for (dc, dp, lohi) in fan.get(src, []) if dc == dst and dp.startswith(pinpfx)]
    return (icd(dst, a[0][1], c), a[0][0]) if a else (None, None)
def thru(cell, pin, c):
    io = [l2 for (ip, op, l2) in iops[cell] if ip == pin]
    return iod(cell, io[0], c) if io else 0.0
for D, rl in gangs.items():
    if D is None: print("no driver for", rl); continue
    for c in ("min", "worst", "max"):
        A, Cl, J, dsinks = {}, {}, {}, {}
        for ram in rl:
            mem = ram.rsplit(".", 1)[0]; ub = mem + ".gplain.ubuf"
        
            nu = len([x for x in cells if x.startswith(mem + ".usetup.chain.g[")])
            nc = len([x for x in cells if x.startswith(mem + ".uco.chain.g[")])
            t1, last = walk(D, mem + ".usetup", nu, c)
            a1, p1 = arc(last, ub, c)
            tub = t1 + a1 + thru(ub, p1, c)
            ck, _ = arc((ub, "O6"), ram, c, "CLKARDCLK")
            t2, lastc = walk((ub, "O6"), mem + ".uco", nc, c)
            js = [(dc, dp, lohi) for (dc, dp, lohi) in fan.get(lastc, []) if "uackj" in dc and "_b." not in dc]
            if t1 is None or t2 is None or ck is None or not js: print(f"{c} {mem}: walk failed"); continue
            dc, dp, lohi = js[0]
            A[ram] = tub + t2 + icd(dc, lohi, c) + thru(dc, dp, c); J[ram] = dc; Cl[ram] = tub + ck
            ds = collections.defaultdict(list)
            for (sc, sp), lst in fan.items():
                if sc == ram and sp.startswith("DOADO"):
                    for (d2, p2, lh) in lst:
                        if ".ucap." in d2: ds[d2].append(lh)
            dsinks[ram] = (mem, nu, nc, ds)
        if len(set(J.values())) != 1: print(f"{c}: joins {set(J.values())}"); continue
        Jc = set(J.values()).pop(); close0 = max(A.values())
        for ram, (mem, nu, nc, ds) in dsinks.items():
            if not ds: continue
            en = {(d2, orig(d2).get("I1")) for d2 in ds}
            R = dijkstra((Jc, "O6"), en, c)
            tco = max(iod(ram, l2, c) for (ip, op, l2) in iops[ram] if ip.startswith("CLKARDCLK") and op.startswith("DOADO"))
            ms = [(close0 + R[(d2, p2)] - (Cl[ram] + tco + max(icd(d2, lh, c) for lh in ds[d2])), d2, close0 + R[(d2, p2)]) for (d2, p2) in en if (d2, p2) in R]
            m = min(ms)
            print(f"{c:5s} {mem.replace('bridge_i.udut.', '')} usetup {nu} uco {nc}: ack@join {A[ram]:.0f} (gang last {close0:.0f}) clk {Cl[ram]:.0f} tco {tco:.0f} close {m[2]:.0f} data {m[2]-m[0]:.0f} margin {m[0]:.0f} at {m[1].replace('bridge_i.udut.', '')}")
