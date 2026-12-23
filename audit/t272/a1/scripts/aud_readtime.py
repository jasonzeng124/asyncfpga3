#!/usr/bin/env python3
"""aud_readtime.py NETLIST_BAKED NETLIST_SPLIT CLASS_TSV PRIMS_V [PERIOD] -- auditor's own exactness check of a gsplit
split: WHEN does the cycle model read each gate-level net, and has that net settled by then (latest arrival, transport
arcs, computed on the split as simulated: model-driven comb nets arrive at the half period, model flop Qs at their
gs_outq delay)?
  E  gs_comb / ff_next read at the edge T (pre-edge value wanted): needs arrival < PERIOD
  H  gs_ocomb read at T + PERIOD/2: needs arrival < PERIOD/2
  A  gs_async read at T AFTER the flops updated (post-edge value wanted, gate-level net still holds pre-edge): any
     non-constant gate-level read is one cycle stale
  D  gate-level flop sync pin whose cone holds a model-driven comb net: split arrival vs setup (PERIOD + ICK - TSU),
     and whether the whole netlist met it
Independent of gsplit.py's code (own parser, own arrival code); reads only the files."""
import re, sys, collections
sys.path.insert(0, "/tmp/bot/t272/a1/scripts")
import aud_net
NB, NS, CT, PV = sys.argv[1:5]
P = int(sys.argv[5]) if len(sys.argv) > 5 else 12000
H = P // 2
INF = float("inf")
import os
ASYQ = os.environ.get("AUD_ASYNCQ", "1") == "1"   # 0: a clocked flop's Q moves only at ICK + TCKQ (gsplit's assumption)
cells = aud_net.parse(NB)
by = {c.name: c for c in cells}
drv = {}
for c in cells:
    for p, n in aud_net.outs(c).items():
        drv[n] = (c, p)
cls = {l.split("\t")[0]: l.split("\t")[1] for l in open(CT)}
# prims.v defaults (GLS_FID branch: the last definition of each module)
DEF = {}
for m in re.finditer(r"module (\w+)\b(.*?)endmodule", open(PV).read(), re.S):
    d = {}
    for k, v in re.findall(r"\b(T[A-Z0-9]+)\s*=\s*(-?\d+)", m.group(2)):
        d.setdefault(k, int(v))
    DEF[m.group(1)] = d
def arc(c, ip, op):
    k = "T%s%s" % (ip, op)
    if k in c.par:
        return int(c.par[k])
    return DEF.get(c.typ, {}).get(k)
def src(n):
    while n in drv and drv[n][0].typ == "ICBUF":
        n = drv[n][0].pins["I"]
    return n
def icd(n):
    d = 0
    while n in drv and drv[n][0].typ == "ICBUF":
        d += int(drv[n][0].par.get("D", "0")); n = drv[n][0].pins["I"]
    return d
CLK = [c.pins["O"] for c in cells if c.typ == "BUFGCTRL"][0]
def ick(c):
    return icd(c.pins["CK"])
# ---- the split: gate-level instances and the model's reads ----
txt = open(NS).read()
gate = set(re.findall(r"^\s*\w+\s*(?:#\(.*?\))?\s+(c_\d+)\s*\(", txt, re.M))
def body(task):
    m = re.search(r"task %s\b.*?begin\n(.*?)\n\s*end endtask" % task, txt, re.S)
    return m.group(1) if m else ""
alw = re.search(r"always @\(posedge (\w+)\) begin\n(.*?)\n  end\n", txt, re.S)
assert alw and alw.group(1) == CLK, "clock"
ffnext = "\n".join(l for l in alw.group(2).splitlines() if re.match(r"\s*n_n\d+ =", l))
outq = body("gs_outq(input integer now)") or body("gs_outq")
qd = {n: int(d) for n, d in re.findall(r"mo_(n\d+) <= #\((\d+)\)", txt)}
cneed = set(re.findall(r"^\s*mo_(n\d+) = m_n\d+;", body("gs_outc"), re.M))
need = set(re.findall(r"assign (n\d+) = mo_\1;", txt))
assert need == cneed | set(qd), (len(need), len(cneed), len(qd))
BARE = re.compile(r"(?<![\w])(n\d+)\b")
def reads(b):
    r = collections.defaultdict(set)
    for l in b.splitlines():
        lhs = re.match(r"\s*(?:m_|n_)(n\d+)", l)
        for n in BARE.findall(l):
            r[n].add(lhs.group(1) if lhs else "?")
    return r
R = {"E": reads(body("gs_comb")), "Eff": reads(ffnext), "A": reads(body("gs_async")), "H": reads(body("gs_ocomb"))}
CONST = {n for n, (c, p) in drv.items() if c.typ in ("PSEUDO_GND", "PSEUDO_VCC")}
ASYNCCLS = {"kernel", "loop", "latch", "ram/dsp"}
# ---- arrivals on the split ----
memo = {}
def base(n):
    if n in need:
        return H if n in cneed else qd[n]
    if n not in drv or n in CONST:
        return None
    c, p = drv[n]
    if c.name not in gate and c.typ not in ("ICBUF",):
        raise SystemExit("net %s driven by model cell %s but not driven out of the model" % (n, c.name))
    if cls.get(c.name) in ASYNCCLS:
        return INF
    if c.typ == "SLICE_FFX":
        if src(c.pins["CK"]) != CLK:
            return INF
        t = ick(c) + int(c.par.get("TCKQ", DEF["SLICE_FFX"].get("TCKQ", 100)))
        if c.par.get("ASYNC") == "1'b1" and ASYQ:
            a = arr(c.pins["SR"])
            if a is not None:
                t = max(t, a + int(c.par.get("TCKQ", 100)))   # an async clear moves Q whenever SR rises
        return t
    if c.typ == "PS7_PS7":
        return icd(c.pins["MAXIGP0ACLK"]) + 100
    if c.typ == "BUFGCTRL":
        return INF
    if c.typ in ("SLICE_LUTX", "SELMUX2_1", "CARRY4"):
        m = None
        for ip, inet in aud_net.ins(c).items():
            a = arr(inet)
            if a is None:
                continue
            dl = arc(c, ip, p)
            if dl is None:
                continue
            m = a + dl if m is None else max(m, a + dl)
        return m
    return INF
def arr(n):
    d = icd(n); s = src(n)
    if s not in memo:
        memo[s] = None
        memo[s] = base(s)
    v = memo[s]
    return None if v is None else v + d
sys.setrecursionlimit(1000000)
# ---- whole-netlist arrivals (for D: did the whole netlist meet setup?) ----
wmemo = {}
def wbase(n):
    if n not in drv or n in CONST:
        return None
    c, p = drv[n]
    if cls.get(c.name) in ASYNCCLS:
        return INF
    if c.typ == "SLICE_FFX":
        return INF if src(c.pins["CK"]) != CLK else ick(c) + int(c.par.get("TCKQ", 100))
    if c.typ == "PS7_PS7":
        return icd(c.pins["MAXIGP0ACLK"]) + 100
    if c.typ in ("SLICE_LUTX", "SELMUX2_1", "CARRY4"):
        m = None
        for ip, inet in aud_net.ins(c).items():
            a = warr(inet)
            if a is None:
                continue
            dl = arc(c, ip, p)
            if dl is None:
                continue
            m = a + dl if m is None else max(m, a + dl)
        return m
    return INF
def warr(n):
    d = icd(n); s = src(n)
    if s not in wmemo:
        wmemo[s] = None
        wmemo[s] = wbase(s)
    v = wmemo[s]
    return None if v is None else v + d
# ---- report ----
out = []
def fmt(a):
    return "INF" if a == INF else str(a)
res = {}
for k, lim in (("E", P), ("Eff", P), ("H", H)):
    rows = []
    for n, who in R[k].items():
        if n in CONST or n == CLK:
            continue
        a = arr(n)
        if a is None:
            continue
        rows.append((a, n, sorted(who)[:3]))
    late = [r for r in rows if r[0] != INF and r[0] >= lim]
    asy = [r for r in rows if r[0] == INF]
    fin = [r[0] for r in rows if r[0] != INF]
    res[k] = (len(rows), len(late), len(asy), max(fin) if fin else None)
    out.append("%s reads (limit %d ps): %d gate-level nets read, %d LATE (arrival >= limit), %d asynchronous, latest finite arrival %s"
               % (k, lim, len(rows), len(late), len(asy), max(fin) if fin else "-"))
    for a, n, who in sorted([r for r in rows if r[0] != INF], reverse=True)[:int(os.environ.get("AUD_TOP", "0"))]:
        out.append("  TOP-%s %s arrival %s ps (driver %s %s) read for %s" % (k, n, fmt(a), drv[n][0].name, cls.get(drv[n][0].name), ",".join(who)))
    for a, n, who in sorted(late, reverse=True)[:15]:
        out.append("  LATE-%s %s arrival %s ps (driver %s %s) read for %s" % (k, n, fmt(a), drv[n][0].name, cls.get(drv[n][0].name), ",".join(who)))
    for a, n, who in sorted(asy)[:5]:
        out.append("  ASYNC-%s %s (driver %s %s) read for %s" % (k, n, drv[n][0].name, cls.get(drv[n][0].name), ",".join(who)))
rows = []
for n, who in R["A"].items():
    if n in CONST or n == CLK:
        continue
    a = arr(n)
    if a is None:
        continue
    rows.append((a, n, sorted(who)[:3]))
out.append("A reads (gs_async after the flop update): %d non-constant gate-level nets read (each one cycle stale when it changes at the edge)" % len(rows))
res["A"] = len(rows)
for a, n, who in sorted(rows, key=lambda r: (r[0] == INF, r[0]))[:15]:
    out.append("  STALE-A %s arrival %s (driver %s %s) read for %s" % (n, fmt(a), drv[n][0].name, cls.get(drv[n][0].name), ",".join(who)))
# D: gate-level flops on CLK, sync pins, cone holds a model comb net
dv, dn, dsplit, dslack = [], 0, 0, []
def hashalf(n, seen):
    s = src(n)
    if s in cneed:
        return True
    if s in seen or s in need or s not in drv:
        return False
    seen.add(s)
    c, p = drv[s]
    if c.typ in ("SLICE_LUTX", "SELMUX2_1", "CARRY4") and c.name in gate and cls.get(c.name) not in ASYNCCLS:
        return any(hashalf(x, seen) for x in aud_net.ins(c).values())
    return False
for c in cells:
    if c.typ != "SLICE_FFX" or c.name not in gate or src(c.pins["CK"]) != CLK or cls.get(c.name) in ASYNCCLS:
        continue
    tsu = int(c.par.get("TSU", "0")) or 25
    for p_ in ("D", "CE", "SR"):
        if p_ not in c.pins or (p_ == "SR" and c.par.get("ASYNC") == "1'b1"):
            continue
        if not hashalf(c.pins[p_], set()):
            continue
        dn += 1
        a, w = arr(c.pins[p_]), warr(c.pins[p_])
        lim = P + ick(c) - tsu
        if a is not None and a != INF:
            dslack.append((lim - a, c.name, p_, a, w))
        if a is not None and a != INF and a > lim:
            dv.append((lim - a, c.name, p_, a, w, cls.get(c.name)))
out.append("D gate-level flop pins whose cone reads a model comb net (driven at %d): %d, %d miss setup in the split; least slack %s" % (H, dn, len(dv), ("%d ps (%s pin %s, split arrival %s, whole %s)" % min(dslack)) if dslack else "-"))
for v in sorted(dv)[:15]:
    out.append("  HALFDRIVE %s pin %s (%s): slack %d, split arrival %s, whole-netlist arrival %s" % (v[1], v[2], v[5], v[0], fmt(v[3]), fmt(v[4])))
res["D"] = (dn, len(dv))
print("AUD_ASYNCQ=%d (async SR -> Q path %s)" % (ASYQ, "counted" if ASYQ else "ignored, as gsplit does"))
print("aud_readtime: %s | gate cells %d, model-driven nets %d (%d comb, %d flop)" % (NS, len(gate), len(need), len(cneed), len(qd)))
print("\n".join(out))
ok = res["E"][1] == 0 and res["Eff"][1] == 0 and res["H"][1] == 0 and res["D"][1] == 0
print("SUMMARY E_late=%d Eff_late=%d H_late=%d A_stale=%d D_viol=%d async_reads(E/Eff/H)=%d/%d/%d -> %s" % (
    res["E"][1], res["Eff"][1], res["H"][1], res["A"], res["D"][1], res["E"][2], res["Eff"][2], res["H"][2],
    "EXACT-ON-TIMING" if ok and res["A"] == 0 else ("TIMING-OK-BUT-ASYNC-STALE" if ok else "NOT-EXACT")))
