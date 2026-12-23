#!/usr/bin/env python3
"""hold_dump.py HOLD_FAST_DIR XRAY_SDF ARCS_TSV CRPR_JSON OUT_TSV -- every endpoint of research's hold_fast.py exact check
(U = 0), one row per capture pin, in the TSV format nextpnr's NEXTPNR_HOLD_REPORT writes: capture, launch (the worst),
exact_ps, same_ps, data_ps, hold_ps, clk_fmin, clk_crpr, clk_fmax.  hold_fast.py's own functions (imported from
HOLD_FAST_DIR) and its crpr_exact() search loop, copied, keeping every endpoint instead of the worst only."""
import collections, heapq, json, sys
sys.path.insert(0, sys.argv[1])
import hold_fast as hf

sdf, arcs_tsv, crpr, out = sys.argv[2:6]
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
rows = []
for n, hv in hold.items():
    c = carr.get(cpin[n]); dn = dist.get(n)
    if c is None or dn is None:
        continue
    ck = hf.key(cpin[n]); bound = dn + legsp.get(ck, 0.0)
    best, bl = 1e18, None
    seen = {n: 0.0}; hq = [(0.0, 0, n)]; cnt = 1
    while hq:
        t, _, u = heapq.heappop(hq)
        if t > seen.get(u, 1e18):
            continue
        if u in A and A[u] + t <= bound + 1e-6:
            arr = A[u] + t
            cr = credit(hf.key(lpin[u]), ck)
            if cr is None:
                cr = 0.0
            sl = arr - (c[1] - cr + hv)
            if sl < best:
                best, bl = sl, u
        for v, w in rsucc[u]:
            nt = t + w
            if nt + amin <= bound + 1e-6 and nt < seen.get(v, 1e18):
                seen[v] = nt; heapq.heappush(hq, (nt, cnt, v)); cnt += 1
    if bl is None:
        continue
    rows.append((hf.key(n), hf.key(bl), best, dn - (c[0] + hv), dn, hv, c[0], c[1], c[2]))
with open(out, "w") as f:
    f.write("capture\tlaunch\texact_ps\tsame_ps\tdata_ps\thold_ps\tclk_fmin\tclk_crpr\tclk_fmax\n")
    for r in rows:
        f.write("\t".join(str(x) if isinstance(x, str) else ("%g" % x) for x in r) + "\n")
print("hold_dump: %d endpoints, %d < 0, worst %.1f" % (len(rows), sum(1 for r in rows if r[2] < 0), min(r[2] for r in rows)))
