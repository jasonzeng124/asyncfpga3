#!/usr/bin/env python3
"""holdpairs.py OUT_DIR ROW KERNEL SEED -- every (launch, capture) pair that FAILS hold_fast.py's exact check (helper sta,
hold census 2026-12-23), from a KEEP_BUILD=1 dynsta_route.sh output dir: <OUT>/dyn38/<K>_s<S>/gls/{xray_sta.sdf | xray.sdf,
san_routed.json}, <OUT>/crpr.json; the FAST_MAX TSV is re-made (xray_delay.py --arcs is deleted by dynsta_route.sh), or
passed as ARCS env.  Same computation as hold_fast.py's crpr_exact (imported functions; the search loop copied), but
every failing launch of every capture pin is kept, not only the worst.  Each cell is classed by its yosys src file:
kernel (Dynamatic's components, <B>/v/*.v), wrapper (dynsil_top.v), else the file name; TSV on stdout."""
import collections, heapq, json, os, re, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import hold_fast as hf

O, ROW, K, S = sys.argv[1:5]
B = os.path.join(O, "dyn38", "%s_s%s" % (K, S))
sdf = os.path.join(B, "gls", "xray_sta.sdf")
if not os.path.exists(sdf):
    sdf = os.path.join(B, "gls", "xray.sdf")
arcs_tsv = os.environ["ARCS"]
crpr = os.path.join(O, "crpr.json")
arcs, clk_arcs, launch, lpin, hold, cpin, ctypes, has_arc = hf.parse(sdf)
fmax = {}
with open(arcs_tsv) as f:
    h = f.readline().rstrip("\n").split("\t"); ix = {k: i for i, k in enumerate(h)}
    for line in f:
        r = line.rstrip("\n").split("\t")
        if r[ix["kind"]] in ("IC", "IO"):
            k = (r[ix["src"]], r[ix["dst"]]); fmax[k] = max(fmax.get(k, -1e18), float(r[ix["fast_max_ps"]]))
carr, roots, missing = hf.clock_tree(clk_arcs, ctypes, fmax)
dist, pred, nolclk = hf.earliest(arcs, launch, lpin, carr)
d = json.load(open(crpr))
spread = [e[1] - e[0] for e in d["elements"]]
paths = {k: v["path"] for k, v in d["sinks"].items()}
legsp = {k: sum(spread[i] for i in p) for k, p in paths.items()}
def credit(lk, ck):
    p1, p2 = paths.get(lk), paths.get(ck)
    if p1 is None or p2 is None:
        return None
    s = 0
    for x, y in zip(p1, p2):
        if x != y:
            break
        s += spread[x]
    return s
rsucc = collections.defaultdict(list)
for s_, d_, w in arcs:
    rsucc[d_].append((s_, max(w, 0.0)))
A = {}
for n, cq in launch.items():
    c = carr.get(lpin[n])
    if c is not None:
        A[n] = c[0] + cq
amin = min(A.values())
fails = []
for n, hv in hold.items():
    c = carr.get(cpin[n]); dn = dist.get(n)
    if c is None or dn is None:
        continue
    ck = hf.key(cpin[n]); bound = dn + legsp.get(ck, 0.0)
    seen = {n: 0.0}; hq = [(0.0, 0, n)]; cnt = 1
    while hq:
        t, _, u = heapq.heappop(hq)
        if t > seen.get(u, 1e18):
            continue
        if u in A and A[u] + t <= bound + 1e-6:
            cr = credit(hf.key(lpin[u]), ck)
            cr = 0.0 if cr is None else cr
            sl = A[u] + t - (c[1] - cr + hv)
            if sl < 0:
                fails.append((sl, n, u, t, launch[u], carr[lpin[u]][0], c[0], c[1], cr, hv))
        for v, w in rsucc[u]:
            nt = t + w
            if nt + amin <= bound + 1e-6 and nt < seen.get(v, 1e18):
                seen[v] = nt; heapq.heappush(hq, (nt, cnt, v)); cnt += 1
# names and classes from the routed JSON
J = json.load(open(os.path.join(B, "gls", "san_routed.json")))
m = list(J["modules"].values())[0]
cells, nets = m["cells"], m["netnames"]
b2n = collections.defaultdict(list)
for nn, nt in nets.items():
    for b in nt["bits"]:
        if isinstance(b, int):
            b2n[b].append((nt.get("hide_name", 0), nn))
def net(cell, pin):
    c = cells.get(cell)
    bs = (c or {}).get("connections", {}).get(pin) or []
    if not bs or not isinstance(bs[0], int):
        return "-"
    return sorted(b2n.get(bs[0], [(1, "?")]))[0][1]
def cls(cell):
    c = cells.get(cell, {})
    src = c.get("attributes", {}).get("src", "").split("|")[0].split(":")[0]
    if "/v/" in src:
        return "kernel"
    if os.path.basename(src) == "dynsil_top.v":
        return "wrapper"
    return os.path.basename(src) or c.get("type", "?")
seen_pairs = set()
for sl, n, u, t, cq, lclk, cmin, cmax, cr, hv in sorted(fails):
    lc, cc = hf.unescape(u[0]), hf.unescape(n[0])
    pr = (lc, cc, n[1])
    if pr in seen_pairs:
        continue
    seen_pairs.add(pr)
    a, b = cls(lc), cls(cc)
    kind = ("kernel-internal" if a == b == "kernel" else "kernel->wrapper" if (a, b) == ("kernel", "wrapper") else
            "wrapper->kernel" if (a, b) == ("wrapper", "kernel") else "wrapper-internal" if a == b == "wrapper" else
            "other(%s->%s)" % (a, b))
    print("\t".join(map(str, [ROW, K, S, kind, "%.1f" % sl, hf.key(u), cells.get(lc, {}).get("type", "?"),
                              cells.get(lc, {}).get("attributes", {}).get("NEXTPNR_BEL", "?"), a, net(lc, "Q"),
                              hf.key(n), cells.get(cc, {}).get("type", "?"),
                              cells.get(cc, {}).get("attributes", {}).get("NEXTPNR_BEL", "?"), b, net(cc, n[1]), net(cc, "Q"),
                              "%.1f" % lclk, "%.1f" % cq, "%.1f" % (t), "%.1f" % cmax, "%.1f" % cr, "%.1f" % hv])))
