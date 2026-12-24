#!/usr/bin/env python3
"""sta_bench.py ENV ROUTED_JSON [--period PS] [--out FILE] [--top N] -- static timing of the GLS bench's own clocked
domain (helper benchclk, 2026-12-23), on the delays the GLS itself simulates.

ENV: a gen.py environment (cells/gls/ps/build_ps.sh / bench_gate.sh WORK/COL): netlist_baked.v (the bits-decoded netlist
with the route's prjxray SDF baked in at ONE corner: GLS_SDF_FIELD max / band 1.0 = SLOW_MAX, min = FAST_MIN), names.map,
nets.map.  ROUTED_JSON: nextpnr's routed json (for the harness / kernel split and register names).

Model (the same arrival model as cells/gls/ps/gsplit.py's interior timing check, extended to every bench flop and to
the PS7 model's input pins):
  clock      the BUFGCTRL output; a pin's clock arrival = the ICBUF delays from it (the BUFG's own delay is common).
  launch     a bench flop on that clock: Q at its clock arrival + TCKQ (the baked SLICE_FFX TCKQ);
             the PS7 model (ps7_bench.v): every output TCO = 100 ps after its MAXIGP0ACLK pin's edge.
  through    ICBUF (D), SLICE_LUTX / SELMUX2_1 / CARRY4 arcs T<in><out> (baked, else prims.v's nominal); min and max
             over every path.
  async      kernel cells (bridge_i.udut.), latches, RAMB18 / DSP48 outputs, harness comb loops, flops on another clock
             and flops asynchronously reset from an async source: no arrival (a pin whose cone reaches one is counted,
             not timed: those are synchronised or bundled-data paths, not bench-clock paths).
  endpoints  every bench flop on the clock: D, CE and (synchronous) SR, against the capture flop's own clock arrival:
               setup slack = PERIOD + ick_capture - TSU - latest arrival
               hold  slack = earliest arrival - (ick_capture + THD)
             (TSU/THD the baked SETUPHOLD; 25 ps when absent, as gsplit);
             the PS7 model's input pins (RDATA, RVALID, BVALID, ARREADY, AWREADY, WREADY, BID, RID), sampled at its
             MAXIGP0ACLK pin edge with no setup / hold window (the behavioural model reads the value at the edge):
               setup slack = PERIOD + pck - latest arrival;  hold slack = earliest arrival - pck.
Not modelled: recovery / removal of asynchronous resets, RAMB18 / DSP48 pin checks (their bench-side registers are
reported as async sources), clock uncertainty / jitter (none in the GLS either).
Prints a summary line and the failing endpoints (and the --top worst) with the register name (the flop's Q net in
the routed json) and the latest path (cells and per-stage arrival)."""
import sys, os, re, collections, json
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__))))
GLS = os.environ.get("GLS_DIR", "/tmp/bot/tmp/wt_benchclk/cells/gls")
sys.path.insert(0, os.path.join(GLS, "ps"))
from gsplit_lib import parse_netlist, kernel_names, KPFX

args = sys.argv[1:]
def opt(k, d):
    if k in args:
        i = args.index(k); v = args[i + 1]; del args[i:i + 2]; return v
    return d
PERIOD = int(opt("--period", "12000")); OUT = opt("--out", None); TOP = int(opt("--top", "15"))
env, rj = args[0], args[1]
head, wires, insts, tail = parse_netlist(os.path.join(env, "netlist_baked.v"))
orig = kernel_names(os.path.join(env, "names.map"), rj)
netname = {}
for ln in open(os.path.join(env, "nets.map")):
    if not ln.startswith("#"):
        a, _, b = ln.strip().partition(" ")
        netname[a] = b
drv = {}
for i in insts:
    for p, n in i.outs().items():
        drv[n] = (i, p)
def src(n):
    while n in drv and drv[n][0].typ == "ICBUF":
        n = drv[n][0].ports["I"]
    return n
def icd(n):
    d = 0
    while n in drv and drv[n][0].typ == "ICBUF":
        d += int(drv[n][0].param("D", "0")); n = drv[n][0].ports["I"]
    return d
cells = [i for i in insts if i.typ != "ICBUF"]
byname = {i.name: i for i in cells}
_DEF = {}
for _m in re.finditer(r"module (\w+)\b(.*?)endmodule", open(os.path.join(GLS, "prims.v")).read(), re.S):
    for _k, _v in re.findall(r"\b(T[A-Z0-9]+)\s*=\s*(\d+)", _m.group(2)):
        _DEF.setdefault(_m.group(1), {}).setdefault(_k, int(_v))
SEQ, COMB = ("SLICE_FFX",), ("SLICE_LUTX", "SELMUX2_1", "CARRY4")
kind = {}
for i in cells:
    on = orig.get(i.name, "?")
    if on.startswith(KPFX): kind[i.name] = "K"
    elif i.typ in SEQ: kind[i.name] = "HS"
    elif i.typ in COMB: kind[i.name] = "HC"
    elif i.typ in ("SLICE_LATX", "RAMB18E1_RAMB18E1", "DSP48E1_DSP48E1"): kind[i.name] = "K"
    else: kind[i.name] = "G"
CLK = [i.ports["O"] for i in cells if i.typ == "BUFGCTRL"]
assert len(CLK) == 1, CLK
CLK = CLK[0]
# harness comb loops (Tarjan, iterative) -> async
rdr = collections.defaultdict(list)
for i in cells:
    for p, n in i.ins().items():
        rdr[src(n)].append((i, p))
hc = [i.name for i in cells if kind[i.name] == "HC"]
succ = {c: [r.name for n in byname[c].outs().values() for r, _ in rdr.get(n, []) if kind[r.name] == "HC"] for c in hc}
idx, low, onst, stk, cnt, loops = {}, {}, set(), [], [0], set()
for v0 in hc:
    if v0 in idx: continue
    work = [(v0, 0)]
    while work:
        v, k = work.pop()
        if k == 0:
            idx[v] = low[v] = cnt[0]; cnt[0] += 1; stk.append(v); onst.add(v)
        recurse = False
        for j in range(k, len(succ[v])):
            w = succ[v][j]
            if w not in idx:
                work.append((v, j + 1)); work.append((w, 0)); recurse = True; break
            elif w in onst:
                low[v] = min(low[v], idx[w])
        if recurse: continue
        if low[v] == idx[v]:
            sc = []
            while True:
                w = stk.pop(); onst.discard(w); sc.append(w)
                if w == v: break
            if len(sc) > 1 or v in succ[v]: loops.update(sc)
        if work:
            u = work[-1][0]
            low[u] = min(low[u], low[v])
for c in loops: kind[c] = "K"
ICK = {i.name: icd(i.ports["CK"]) for i in cells if i.typ in SEQ}
PS7 = [i for i in cells if i.typ == "PS7_PS7"]
PCK = icd(PS7[0].ports["MAXIGP0ACLK"]) if PS7 else 0
ASY = "ASY"

def arrivals(qasync):
    arr, pred = {}, {}
    for i in cells:
        if i.typ in SEQ:
            if kind[i.name] == "K" or src(i.ports["CK"]) != CLK or i.name in qasync:
                arr[i.ports["Q"]] = ASY
            else:
                t = ICK[i.name] + int(i.param("TCKQ", "100")); arr[i.ports["Q"]] = (t, t); pred[i.ports["Q"]] = None
        elif i.typ == "PS7_PS7":
            for n in i.outs().values():
                arr[n] = (PCK + 100, PCK + 100); pred[n] = None
        elif kind[i.name] == "K" or i.typ == "BUFGCTRL":
            for n in i.outs().values():
                arr[n] = ASY
        elif i.typ in ("PSEUDO_GND", "PSEUDO_VCC"):
            for n in i.outs().values():
                arr[n] = None        # constant: no arrival
    def at(n):
        d, n0 = 0, n
        while n in drv and drv[n][0].typ == "ICBUF":
            d += int(drv[n][0].param("D", "0")); n = drv[n][0].ports["I"]
        a = arr.get(n, "UNK")
        if a == "UNK" or a is None: return a if a is None else None
        if a == ASY: return ASY
        return (a[0] + d, a[1] + d, n)
    hcs = [i for i in cells if kind[i.name] == "HC"]
    hdep = {i.name: set() for i in hcs}
    for i in hcs:
        for n in i.ins().values():
            s_ = src(n)
            if s_ in drv and drv[s_][0].name in hdep: hdep[i.name].add(drv[s_][0].name)
    order, seen = [], set()
    for v0 in hdep:
        if v0 in seen: continue
        st = [(v0, iter(sorted(hdep[v0])))]; seen.add(v0)
        while st:
            u, it = st[-1]; w = next(it, None)
            if w is None: st.pop(); order.append(u)
            elif w not in seen: seen.add(w); st.append((w, iter(sorted(hdep[w]))))
    for nm in order:
        i = byname[nm]
        for op, on in i.outs().items():
            mn, mx, asy, pm = None, None, False, None
            for ip, inet in i.ins().items():
                if inet.startswith("1'b"): continue
                a = at(inet)
                if a is None: continue
                k = "T%s%s" % (ip, op)
                dl = i.param(k); dl = int(dl) if dl is not None else _DEF.get(i.typ, {}).get(k)
                if dl is None: continue
                if a == ASY: asy = True; continue
                if mn is None or a[0] + dl < mn: mn = a[0] + dl
                if mx is None or a[1] + dl > mx: mx, pm = a[1] + dl, (i.name, ip, inet, a[1])
            if asy: arr[on] = ASY
            elif mn is not None: arr[on] = (mn, mx); pred[on] = pm
    return at, arr, pred

qasync = set()
while True:
    at, arr, pred = arrivals(qasync)
    more = {i.name for i in cells if i.typ in SEQ and i.param("ASYNC") == "1'b1" and i.name not in qasync
            and kind[i.name] != "K" and at(i.ports["SR"]) == ASY}
    if not more: break
    qasync |= more

def qname(i):
    return netname.get(i.ports.get("Q", ""), orig.get(i.name, i.name))
def path(n, lim=40):
    out = []
    while lim > 0:
        lim -= 1
        s_ = src(n); a = arr.get(s_)
        if not isinstance(a, tuple): break
        c, p = drv[s_]
        out.append("%s(%s %s)@%d" % (netname.get(s_, s_), c.typ, c.name, a[1]))
        pm = pred.get(s_)
        if not pm: break
        n = pm[2]
    return " <- ".join(out)

ends, nasync, nconst = [], 0, 0
for i in cells:
    if i.typ in SEQ and kind[i.name] == "HS" and src(i.ports["CK"]) == CLK:
        tsu = int(i.param("TSU", "0")) or 25; thd = int(i.param("THD", "0")) or 25
        for p in ("D", "CE", "SR"):
            if p not in i.ports or (p == "SR" and i.param("ASYNC") == "1'b1"): continue
            if i.ports[p].startswith("1'b"): nconst += 1; continue
            a = at(i.ports[p])
            if a is None: nconst += 1; continue
            if a == ASY: nasync += 1; continue
            ends.append(("FF", i.name, p, qname(i), PERIOD + ICK[i.name] - tsu - a[1], a[0] - (ICK[i.name] + thd),
                         a[1], ICK[i.name], tsu, thd, i.ports[p]))
    elif i.typ == "PS7_PS7":
        for p, n in i.ins().items():
            if not re.match(r"MAXIGP0(RDATA|RVALID|BVALID|ARREADY|AWREADY|WREADY|BID|RID)", p): continue
            a = at(n)
            if a is None: nconst += 1; continue
            if a == ASY: nasync += 1; continue
            ends.append(("PS7", i.name, p, "PS7." + p, PERIOD + PCK - a[1], a[0] - PCK, a[1], PCK, 0, 0, n))
fs = [e for e in ends if e[4] < 0]; fh = [e for e in ends if e[5] < 0]
o = open(OUT, "w") if OUT else sys.stdout
o.write("# sta_bench.py %s period %d ps; corner = the env's baked SDF column (%s)\n" % (env, PERIOD,
        open(os.path.join(env, "provenance.txt")).read().split("column ")[-1].split("\n")[0] if os.path.exists(os.path.join(env, "provenance.txt")) else "?"))
ffe = [e for e in ends if e[0] == "FF"]; pse = [e for e in ends if e[0] == "PS7"]
def w(es, k): return min((e[k] for e in es), default=None)
o.write("SUMMARY endpoints=%d (FF %d, PS7 %d) async_pins=%d const_pins=%d setup_fail=%d (FF %d, PS7 %d) worst_setup_ps=%s "
        "(FF %s, PS7 %s) hold_fail=%d (FF %d, PS7 %d) worst_hold_ps=%s (FF %s, PS7 %s) pck=%d ick=%d..%d\n" % (
            len(ends), len(ffe), len(pse), nasync, nconst, len(fs), sum(1 for e in fs if e[0] == "FF"),
            sum(1 for e in fs if e[0] == "PS7"), w(ends, 4), w(ffe, 4), w(pse, 4), len(fh),
            sum(1 for e in fh if e[0] == "FF"), sum(1 for e in fh if e[0] == "PS7"), w(ends, 5), w(ffe, 5), w(pse, 5),
            PCK, min(ICK.values()), max(ICK.values())))
for tag, k, lst in (("SETUP", 4, sorted(ends, key=lambda e: e[4])), ("HOLD", 5, sorted(ends, key=lambda e: e[5]))):
    shown = [e for e in lst if e[k] < 0] or []
    shown = shown + [e for e in lst[:TOP] if e not in shown]
    for e in shown:
        o.write("%s %s slack %d ps: %s %s pin %s (%s) arr_max %d ick %d tsu %d thd %d\n" % (
            tag, "FAIL" if e[k] < 0 else "ok", e[k], e[0], e[1], e[2], e[3], e[6], e[7], e[8], e[9]))
        if tag == "SETUP" and (e[k] < 0 or e in lst[:5]):
            o.write("   path: %s\n" % path(e[10]))
