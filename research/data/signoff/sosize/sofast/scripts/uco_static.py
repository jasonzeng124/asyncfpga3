#!/usr/bin/env python3
"""uco_static.py XRAY_SDF [SHORTEN ...] -- static race of every RAM's clock-to-out line (bd_mem uco / uco_b) on one route,
from xray_delay.py's four-value SDF (fast_min:slow_min:slow_max, FAST_MAX in the comment), at the GLS corners:
  min = every arc FAST_MIN; max = every arc SLOW_MAX; worst = bench_gate's worst without the scatter (uco chain cells and
  the interconnect into them at band 0.21, RAMB18 IOPATH at 1.0, every other arc at 0.288; band b = fmin + b (smax - fmin)).
Per RAM line: ack = ubuf/O6 -> chain -> the last element's output (to each sink: min over sinks); data = ubuf/O6 ->
RAMB CLK pin + CLK->DO + DO -> its sinks (max over bits and sinks). lead = data - ack (> 0: the ack reaches its sinks
before the last data bit reaches its sinks; NOT a GLS verdict: the receiving latch closes a handshake phase later).
Also the mean element delay (IOPATH + interconnect into it) of the chain at each corner, and, for SHORTEN k, the lead
with k fewer elements (mean element delay x k): the NEG's sizing number."""
import re, sys, collections
sdf = sys.argv[1]; SH = [int(x) for x in sys.argv[2:]]
IC = re.compile(r"\(INTERCONNECT (\S+)/(\S+) (\S+)/(\S+) \((\d+):(\d+):(\d+)\) \((\d+):(\d+):(\d+)\)\)\s*/\* FAST_MAX (\d+)")
IOP = re.compile(r"\(IOPATH (\S+) (\S+) \((\d+):(\d+):(\d+)\) \((\d+):(\d+):(\d+)\)\)\s*/\* FAST_MAX (\d+)")
ics = collections.defaultdict(list); iops = collections.defaultdict(dict); inst = None; ct = None; ctype = {}
un = lambda s: s.replace("\\", "")
for l in open(sdf):
    m = IC.search(l)
    if m:
        g = m.groups(); v = (int(g[4]), int(g[10]), int(g[5]), int(g[6]))   # fmin fmax smin smax (rise)
        ics[un(g[0])].append((g[1], un(g[2]), g[3], v)); continue
    m = re.search(r"\(CELLTYPE \"(\S+)\"\)", l)
    if m: ct = m.group(1); continue
    m = re.search(r"\(INSTANCE (\S*)\)", l)
    if m: inst = un(m.group(1)); ctype[inst] = ct; continue
    m = IOP.search(l)
    if m and inst:
        g = m.groups(); iops[inst][(g[0], g[1])] = (int(g[2]), int(g[8]), int(g[3]), int(g[4]))
def val(v, b): return v[0] + b * (v[3] - v[0])
CORN = {"min": lambda k: 0.0, "max": lambda k: 1.0, "worst": lambda k: {"chain": 0.21, "ram": 1.0}.get(k, 0.288)}
lines = sorted({m.group(1) for c in iops for m in [re.match(r"^(.*\.uco(?:_b)?)\.chain\.g\[\d+\]\.u$", c)] if m})
for L in lines:
    mem = L.rsplit(".", 1)[0]                     # ...umemK
    n = max(int(re.search(r"g\[(\d+)\]", c).group(1)) for c in iops if c.startswith(L + ".chain.g[")) + 1
    el = [f"{L}.chain.g[{i}].u" for i in range(n)]
    drv = [s for s in ics if s.startswith(mem + ".") and "ubuf" in s]
    ub = drv[0] if drv else None
    rams = [(sp, d, dp, v) for (sp, d, dp, v) in ics.get(ub, []) if ctype.get(d, "").startswith("RAMB") and "CLK" in dp]
    out = {}
    for cn, cf in CORN.items():
        # the ack: walk the chain
        t = None; prev = ub; elsum = 0.0; ok = True
        for i, e in enumerate(el):
            arcs = [(sp, dp, v) for (sp, d, dp, v) in ics.get(prev, []) if d == e]
            if not arcs: ok = False; break
            sp, dp, v = arcs[0]; a = val(v, cf("chain"))
            io = [w for (ip, op), w in iops[e].items() if ip == dp]
            b = val(io[0], cf("chain")) if io else 0.0
            t = (t or 0.0) + a + b; elsum += a + b; prev = e
        if not ok: out[cn] = None; continue
        ack_sinks = [val(v, cf("x")) for (sp, d, dp, v) in ics.get(el[-1], [])]
        ack = t + (min(ack_sinks) if ack_sinks else 0.0)
        data = None
        for (sp, ram, dp, v) in rams:
            tclk = val(v, cf("x"))
            port = "A" if "ARD" in dp else "B"
            for (ip, op), w in iops.get(ram, {}).items():
                if ip.startswith("CLK" + ("ARD" if port == "A" else "BWR")) and op.startswith("DO"):
                    tco = val(w, cf("ram"))
                    for (sp2, d2, dp2, v2) in ics.get(ram, []):
                        if sp2 == op or sp2.startswith(op):
                            x = tclk + tco + val(v2, cf("x")); data = x if data is None or x > data else data
        out[cn] = (n, elsum / n, ack, data)
    s = []
    for cn in ("min", "worst", "max"):
        o = out[cn]
        if o is None: s.append(f"{cn}: chain walk failed"); continue
        n_, e_, ack, data = o
        lead = (data - ack) if data is not None else None
        sh = " ".join(f"k{k}:{lead + k * e_:.0f}" for k in SH) if lead is not None else ""
        s.append(f"{cn}: el {e_:.0f} ack {ack:.0f} data {data if data is None else round(data)} lead {lead if lead is None else round(lead)}{' ' + sh if sh else ''}")
    print(f"{L.replace('bridge_i.udut.', '')} n={n} | " + " | ".join(s))
