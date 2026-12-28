#!/usr/bin/env python3
"""cap_static.py ROUTED_JSON XRAY_SDF [K ...] -- static margin of every RAM capture (bdc load station `ucap`) on one route,
from xray_delay.py's four-value SDF, at the GLS corners (no scatter):
  min = every arc FAST_MIN; max = every arc SLOW_MAX; worst = bench_gate's worst without its scatter (delay-chain cells
  `.chain.g[i].u` and the interconnect into them at band 0.21, RAMB18 IOPATH at 1.0, every other arc 0.288).
Per RAM k (bd_mem umemK, port A) and each load station's ucap latch LUT fed by its DOADO bits:
  data  = ubuf/O6 -> RAMB CLKARDCLK + CLK->DO + DO -> the LUT's data pin       (latest bit)
  close = ubuf/O6 -> uco chain -> ... -> the LUT's enable pin (shortest path through the netlist: the ack join, udone,
          ucapen; at a C-element this assumes RAM k's ack is the last one, so the true close is never earlier)
  margin = close - data: the predicted CAP clmin of gen_cap_mon.py (> 0: the word was stable when the latch closed).
  el = the uco line's mean element delay (IOPATH + interconnect into it); kN = the margin with N fewer elements.
The static number is a prediction, not a verdict: the GLS adds the worst corner's per-wire scatter and the real order of
the gang's acks."""
import json, re, sys, heapq, collections
rj, sdf = sys.argv[1:3]; SH = [int(x) for x in sys.argv[3:]]
cells = json.load(open(rj))["modules"]["top"]["cells"]
IC = re.compile(r"\(INTERCONNECT (\S+)/(\S+) (\S+)/(\S+) \((\d+):(\d+):(\d+)\) \((\d+):(\d+):(\d+)\)\)\s*/\* FAST_MAX (\d+)")
IOP = re.compile(r"\(IOPATH (\S+) (\S+) \((\d+):(\d+):(\d+)\) \((\d+):(\d+):(\d+)\)\)\s*/\* FAST_MAX (\d+)")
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
def band(corner, kind):
    return {"min": 0.0, "max": 1.0}.get(corner, {"chain": 0.21, "ram": 1.0}.get(kind, 0.288))
def v(lohi, b): return lohi[0] + b * (lohi[1] - lohi[0])
def icd(dst, lohi, c): return v(lohi, band(c, "chain" if isch(dst) else "x"))
def iod(cell, lohi, c): return v(lohi, band(c, "chain" if isch(cell) else ("ram" if ctype.get(cell, "").startswith("RAMB") else "x")))
def orig(cn):
    r = {}
    for k, val in cells[cn]["attributes"].items():
        if k.startswith("X_ORIG_PORT_A"):
            for o in val.split(): r[o] = k[len("X_ORIG_PORT_"):]
    return r
def shortest(src, targets, c, maxd=6000 * 4):
    """Dijkstra from output pin src=(cell,pin) to any (cell,pin) in targets; returns {target: delay}"""
    dist = {src: 0.0}; out = {}; pq = [(0.0, src)]
    while pq:
        d, (cl, p) = heapq.heappop(pq)
        if d > dist.get((cl, p), 1e18) or d > maxd: continue
        for (dc, dp, lohi) in fan.get((cl, p), []):          # output pin -> input pins
            nd = d + icd(dc, lohi, c)
            if (dc, dp) in targets and nd < out.get((dc, dp), 1e18): out[(dc, dp)] = nd
            if ctype.get(dc, "").startswith("RAMB"): continue
            for (ip, op, l2) in iops.get(dc, []):            # input pin -> output pins
                if ip == dp:
                    n2 = nd + iod(dc, l2, c)
                    if n2 < dist.get((dc, op), 1e18): dist[(dc, op)] = n2; heapq.heappush(pq, (n2, (dc, op)))
    return out
caps = [cn for cn in cells if re.search(r"\.ucap\.", cn)]
rams = sorted(cn for cn in cells if cells[cn]["type"].startswith("RAMB") and cn.startswith("bridge_i.udut."))
for ram in rams:
    mem = ram.rsplit(".", 1)[0]
    ub = mem + ".gplain.ubuf"; L = mem + ".uco"
    n = len([c for c in cells if c.startswith(L + ".chain.g[")])
    if n == 0 or ub not in cells: print(f"{mem}: no uco chain / ubuf"); continue
    last = f"{L}.chain.g[{n-1}].u"
    # which ucap LUTs read this RAM's DOADO, on which pin; their enable pins
    dsink = collections.defaultdict(list)
    for (sc, sp), lst in fan.items():
        if sc == ram and sp.startswith("DOADO"):
            for (dc, dp, lohi) in lst:
                if ".ucap." in dc: dsink[dc].append((dp, lohi))
    if not dsink: print(f"{mem.replace('bridge_i.udut.','')}: no ucap reads its DOADO"); continue
    en = {dc: "A" + orig(dc)["I1"][1:] if False else orig(dc).get("I1") for dc in dsink}
    res = []
    for c in ("min", "worst", "max"):
        clk = [icd(dc, lohi, c) for (dc, dp, lohi) in fan.get((ub, "O6"), []) if dc == ram and dp.startswith("CLKARDCLK")]
        tco = max(iod(ram, l2, c) for (ip, op, l2) in iops[ram] if ip.startswith("CLKARDCLK") and op.startswith("DOADO"))
        # the chain's own mean element
        el = []; prev = (ub, "O6")
        for i in range(n):
            e = f"{L}.chain.g[{i}].u"
            a = [(dp, lohi) for (dc, dp, lohi) in fan.get(prev, []) if dc == e]
            if not a: break
            io = [l2 for (ip, op, l2) in iops[e] if ip == a[0][0]]
            el.append(icd(e, a[0][1], c) + (iod(e, io[0], c) if io else 0)); prev = (e, "O6")
        chain = sum(el)
        tg = {(dc, en[dc]) for dc in dsink if en[dc]}
        sp = shortest((last, "O6"), tg, c)
        worstm = None
        for dc in dsink:
            if (dc, en[dc]) not in sp: continue
            close = chain + sp[(dc, en[dc])]
            data = max(clk) + tco + max(icd(dc, lohi, c) for (dp, lohi) in dsink[dc])
            m = close - data
            if worstm is None or m < worstm[0]: worstm = (m, dc, close, data)
        if worstm is None: res.append(f"{c}: no path"); continue
        e_ = chain / len(el) if el else 0
        res.append(f"{c}: el {e_:.0f} close {worstm[2]:.0f} data {worstm[3]:.0f} margin {worstm[0]:.0f}"
                   + "".join(f" k{k}:{worstm[0] - k * e_:.0f}" for k in SH))
    print(f"{mem.replace('bridge_i.udut.', '')} uco n={n} | " + " | ".join(res))
