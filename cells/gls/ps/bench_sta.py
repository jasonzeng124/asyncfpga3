#!/usr/bin/env python3
"""bench_sta.py ENV ROUTED_JSON [--period PS] [--top N] [--neg-hold PS | --neg-period PS] -- static timing of the GLS
bench's own clocked domain on the delays the GLS simulates, and the bench clock period that meets them
(helper benchclk, 2026-12-23).

Why.  The bench (cells/hw/gen_bench.py: the AXI slave, the batch FSM, the counters and result registers) is test
equipment in the same fabric as the kernel, simulated with the same corner's delays.  At SLOW_MAX it can miss its 12 ns
clock: twoloops s1 x8 (sdf 74c3cb5c, npnr_a18 8eb763d9512916cd) misses on 8 flop pins, worst -1095 ps; lat_min[6]'s CE
(-142 ps) samples the hazard of the S_WAIT_ACK -> S_WAIT_RES state change inside its setup window, the FID flop
resolves it to "load" on one run in two, and LATMIN reads 64 cycles short (kwin_hr/1 batches 2 and 5).  A synchronous
circuit is correct only at a period its paths meet at that corner, and the bench's clock is the test's to choose, so
bench_gate.sh runs the bench at the period printed here.

ENV: a gen.py environment at ONE corner (cells/gls/ps/build_ps.sh WORK: netlist_baked.v, names.map, nets.map).
Arrival model (cells/gls/ps/gsplit.py's interior check, extended to every bench flop and the PS7 model's inputs):
  clock      the BUFGCTRL output; a pin's clock arrival = the ICBUF delays from it (the BUFG delay is common).
  launch     a bench flop on that clock: Q at its clock arrival + TCKQ; the PS7 model (ps7_bench.v): every output
             TCO = 100 ps after its MAXIGP0ACLK pin's edge.
  through    ICBUF D and the baked SLICE_LUTX / SELMUX2_1 / CARRY4 arcs T<in><out> (else prims.v's nominal), min / max.
  async      kernel cells (bridge_i.udut.), latches, RAMB18 / DSP48 outputs, harness comb loops, flops on another
             clock or reset from an async source: no arrival; a pin whose cone reaches one is counted, not timed
             (synchronised or bundled-data paths, not bench-clock paths).
  endpoints  every bench flop on the clock, D / CE / synchronous SR: needs  P >= latest - ick + TSU  (setup) and
             earliest >= ick + THD (hold; TSU / THD the baked SETUPHOLD, 25 ps when absent, as gsplit);
             the PS7 model's inputs, read at its MAXIGP0ACLK pin edge: RVALID / BVALID / *READY / BID one cycle
             (P >= latest - pck); RDATA / RID two cycles from axi_araddr / axi_rid (ps7_bench.v reads RDATA on the edge
             it sees RVALID, two edges after the address register) and one cycle from every other source (a register
             that moves while it is read: BSTATUS during the poll).
Not modelled: recovery / removal of async resets, RAMB18 / DSP48 pin checks, any setup / hold of the real PS7 pins.
Prints SUMMARY, one line per failing endpoint (and the --top worst of each kind) with the register (the flop's Q net in
the routed json) and the latest path, the VERDICT line (the registers bench_gate.sh's verdict reads, their worst slack,
whether a failing flop reaches them through the bench's registers, and the failing bench flops that drive the
kernel), and LAST one line:
  BENCHSTA period_ps=P req_ps=R worst_setup_ps=S setup_fail=N hold_fail=H worst_hold_ps=W
P = PERIOD when every endpoint meets it, else 1000 x ceil(1.10 x R / 1000): the smallest whole-ns period above R with a
10 % margin (a period too long only costs simulated time).  H > 0 cannot be fixed by a period.
--neg-hold PS (negative control only; no flow passes it): every earliest arrival PS earlier, so the hold check must
fire; --neg-period PS (negative control only; no flow passes it): print period_ps=PS whatever the paths need (the run
before the fix with PS = 12000).  Both say so in SUMMARY."""
import sys, os, re, collections, math
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from gsplit_lib import parse_netlist, kernel_names, KPFX

args = sys.argv[1:]
def opt(k, d):
    if k in args:
        i = args.index(k); v = args[i + 1]; del args[i:i + 2]; return v
    return d
PERIOD = int(opt("--period", "12000")); TOP = int(opt("--top", "10"))
NEGH = int(opt("--neg-hold", "0")); NEGP = int(opt("--neg-period", "0"))
NEG = ("neg-hold %d " % NEGH if NEGH else "") + ("neg-period %d" % NEGP if NEGP else "")
env, rj = args[0], args[1]
_, _, insts, _ = parse_netlist(os.path.join(env, "netlist_baked.v"))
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
for _m in re.finditer(r"module (\w+)\b(.*?)endmodule", open(os.path.join(HERE, "..", "prims.v")).read(), re.S):
    for _k, _v in re.findall(r"\b(T[A-Z0-9]+)\s*=\s*(\d+)", _m.group(2)):
        _DEF.setdefault(_m.group(1), {}).setdefault(_k, int(_v))
SEQ, COMB = ("SLICE_FFX",), ("SLICE_LUTX", "SELMUX2_1", "CARRY4")
kind = {}
for i in cells:
    if orig.get(i.name, "?").startswith(KPFX): kind[i.name] = "K"
    elif i.typ in SEQ: kind[i.name] = "HS"
    elif i.typ in COMB: kind[i.name] = "HC"
    elif i.typ in ("SLICE_LATX", "RAMB18E1_RAMB18E1", "DSP48E1_DSP48E1"): kind[i.name] = "K"
    else: kind[i.name] = "G"
CLK = [i.ports["O"] for i in cells if i.typ == "BUFGCTRL"]
if len(CLK) != 1:
    sys.exit("bench_sta: %d BUFGCTRL outputs (one bench clock expected)" % len(CLK))
CLK = CLK[0]
rdr = collections.defaultdict(list)
for i in cells:
    for p, n in i.ins().items():
        rdr[src(n)].append((i, p))
# harness comb cells on a combinational loop (iterative Tarjan): asynchronous state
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
        down = False
        for j in range(k, len(succ[v])):
            w = succ[v][j]
            if w not in idx:
                work.append((v, j + 1)); work.append((w, 0)); down = True; break
            elif w in onst:
                low[v] = min(low[v], idx[w])
        if down: continue
        if low[v] == idx[v]:
            sc = []
            while True:
                w = stk.pop(); onst.discard(w); sc.append(w)
                if w == v: break
            if len(sc) > 1 or v in succ[v]: loops.update(sc)
        if work: low[work[-1][0]] = min(low[work[-1][0]], low[v])
for c in loops: kind[c] = "K"
ICK = {i.name: icd(i.ports["CK"]) for i in cells if i.typ in SEQ}
PS7 = [i for i in cells if i.typ == "PS7_PS7"]
PCK = icd(PS7[0].ports["MAXIGP0ACLK"]) if PS7 else 0
ASY = "ASY"
def qname(i):
    return netname.get(i.ports.get("Q", ""), orig.get(i.name, i.name))
MC2 = re.compile(r"(^|\.)(axi_araddr|axi_rid)\[|^rid\[")   # RDATA / RID's address-side sources: two cycles
hcs = [i for i in cells if kind[i.name] == "HC"]
hdep = {i.name: set() for i in hcs}
for i in hcs:
    for n in i.ins().values():
        s_ = src(n)
        if s_ in drv and drv[s_][0].name in hdep: hdep[i.name].add(drv[s_][0].name)
ORDER, seen = [], set()
for v0 in hdep:
    if v0 in seen: continue
    st = [(v0, iter(sorted(hdep[v0])))]; seen.add(v0)
    while st:
        u, it = st[-1]; w = next(it, None)
        if w is None: st.pop(); ORDER.append(u)
        elif w not in seen: seen.add(w); st.append((w, iter(sorted(hdep[w]))))

def arrivals(qasync, keep=lambda i: True):
    """keep(flop or PS7 cell): launches; the others are treated as constants (no arrival)"""
    arr, pred = {}, {}
    for i in cells:
        if i.typ in SEQ:
            if kind[i.name] == "K" or src(i.ports["CK"]) != CLK or i.name in qasync:
                arr[i.ports["Q"]] = ASY
            elif keep(i):
                t = ICK[i.name] + int(i.param("TCKQ", "100")); arr[i.ports["Q"]] = (t, t); pred[i.ports["Q"]] = None
        elif i.typ == "PS7_PS7":
            if keep(i):
                for n in i.outs().values():
                    arr[n] = (PCK + 100, PCK + 100); pred[n] = None
        elif kind[i.name] == "K" or i.typ == "BUFGCTRL":
            for n in i.outs().values():
                arr[n] = ASY
    def at(n):
        d = 0
        while n in drv and drv[n][0].typ == "ICBUF":
            d += int(drv[n][0].param("D", "0")); n = drv[n][0].ports["I"]
        a = arr.get(n)
        if a is None or a == ASY: return a
        return (a[0] + d, a[1] + d)
    for nm in ORDER:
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
                if mx is None or a[1] + dl > mx: mx, pm = a[1] + dl, inet
            if asy: arr[on] = ASY
            elif mn is not None: arr[on] = (mn, mx); pred[on] = pm
    return at, arr, pred

qasync = set()
while True:      # a flop reset asynchronously from an asynchronous source moves at any time
    at, arr, pred = arrivals(qasync)
    more = {i.name for i in cells if i.typ in SEQ and i.param("ASYNC") == "1'b1" and i.name not in qasync
            and kind[i.name] != "K" and at(i.ports["SR"]) == ASY}
    if not more: break
    qasync |= more
at_a, _, _ = arrivals(qasync, lambda i: i.typ in SEQ and bool(MC2.search(qname(i))))
at_o, _, _ = arrivals(qasync, lambda i: not (i.typ in SEQ and MC2.search(qname(i))))

def path(n, lim=30):
    out = []
    while lim > 0:
        lim -= 1
        s_ = src(n); a = arr.get(s_)
        if not isinstance(a, tuple): break
        c, _ = drv[s_]
        out.append("%s(%s %s)@%d" % (netname.get(s_, s_), c.typ, c.name, a[1]))
        n = pred.get(s_)
        if not n: break
    return " <- ".join(out)

# endpoint: (kind, cell, pin, name, req_period, setup_slack_at_PERIOD, hold_slack, net)
ends, nasync, nconst = [], 0, 0
for i in cells:
    if i.typ in SEQ and kind[i.name] == "HS" and src(i.ports["CK"]) == CLK and i.name not in qasync:
        tsu = int(i.param("TSU", "0")) or 25; thd = int(i.param("THD", "0")) or 25
        for p in ("D", "CE", "SR"):
            if p not in i.ports or (p == "SR" and i.param("ASYNC") == "1'b1"): continue
            a = None if i.ports[p].startswith("1'b") else at(i.ports[p])
            if a is None: nconst += 1; continue
            if a == ASY: nasync += 1; continue
            req = a[1] - ICK[i.name] + tsu
            ends.append(("FF", i.name, p, qname(i), req, PERIOD - req, a[0] - NEGH - (ICK[i.name] + thd), i.ports[p]))
    elif i.typ == "PS7_PS7":
        for p, n in i.ins().items():
            m = re.match(r"MAXIGP0(RDATA|RVALID|BVALID|ARREADY|AWREADY|WREADY|BID|RID)", p)
            if not m: continue
            a = at(n)
            if a is None: nconst += 1; continue
            if a == ASY: nasync += 1; continue
            if m.group(1) in ("RDATA", "RID"):
                aa, ao = at_a(n), at_o(n)
                req = max((aa[1] - PCK) / 2.0 if isinstance(aa, tuple) else 0, ao[1] - PCK if isinstance(ao, tuple) else 0)
            else:
                req = a[1] - PCK
            ends.append(("PS7", i.name, p, "PS7." + p, req, PERIOD - req, a[0] - NEGH - PCK, n))
fs = [e for e in ends if e[5] < 0]; fh = [e for e in ends if e[6] < 0]
R = max(e[4] for e in ends) if ends else 0
P = PERIOD if R <= PERIOD else int(1000 * math.ceil(1.10 * R / 1000.0))
if NEGP: P = NEGP
w = lambda es, k: min((e[k] for e in es), default=0)
print("SUMMARY %s period %d ps: endpoints %d (FF %d, PS7 %d), async pins %d, constant pins %d; setup FAIL %d (FF %d, PS7 %d), "
      "worst setup slack %d ps; hold FAIL %d, worst hold slack %d ps%s; clock arrival PS7 %d ps, flops %d..%d ps" % (
          env, PERIOD, len(ends), sum(1 for e in ends if e[0] == "FF"), sum(1 for e in ends if e[0] == "PS7"), nasync,
          nconst, len(fs), sum(1 for e in fs if e[0] == "FF"), sum(1 for e in fs if e[0] == "PS7"), w(ends, 5), len(fh),
          w(ends, 6), " (NEGATIVE CONTROL: %s)" % NEG.strip() if NEG else "", PCK, min(ICK.values()), max(ICK.values())))
for tag, k in (("SETUP", 5), ("HOLD", 6)):
    lst = sorted(ends, key=lambda e: e[k])
    for e in [x for x in lst if x[k] < 0] + [x for x in lst[:TOP] if x[k] >= 0]:
        print("%s %s slack %d ps: %s %s pin %s (%s) needs period %d ps" % (tag, "FAIL" if e[k] < 0 else "ok", e[k], e[0], e[1],
                                                                       e[2], e[3], e[4]))
        if tag == "SETUP" and e[k] < 0:
            print("   path: %s" % path(e[7]))
# the registers bench_gate.sh's verdict reads (BSTATUS done / completed, ODATA, MISM_ST, SIG, CYCLES; MEMSTAT and the host
# port's read data on memory kernels), their worst slack, and the failing flops that reach them through bench registers
VRX = re.compile(r"^bridge_i\.(result_hold|hold_valid|o_data_capture|runs_done|bench_done|mismatch_sticky|hold_fallback|sig|"
                 r"cycles|mem_rd|mem_count|mem_timeout|mem_refused|mem_busy)(\[\d+\])?$")
vff = {i.name for i in cells if i.typ in SEQ and kind[i.name] == "HS" and VRX.match(qname(i))}
def srcflops(f, nets=None):
    out, sn = set(), set()
    todo = list(nets) if nets is not None else [byname[f].ports[p] for p in ("D", "CE", "SR") if p in byname[f].ports]
    while todo:
        s_ = src(todo.pop())
        if s_ in sn or s_ not in drv: continue
        sn.add(s_); c = drv[s_][0]
        if c.typ in SEQ:
            if kind[c.name] == "HS": out.add(c.name)
        elif kind[c.name] == "HC": todo.extend(c.ins().values())
    return out
clos, todo = set(vff), list(vff)
while todo:
    for g in srcflops(todo.pop()):
        if g not in clos: clos.add(g); todo.append(g)
failff = {e[1] for e in fs + fh if e[0] == "FF"}
# the bench flops that drive the kernel (operands, the request): a wrong one changes what the kernel computes, which the
# verdict compares with the expected value; the closure above stops at the kernel (asynchronous), so they are listed apart
kin = srcflops(None, [n for i in cells if orig.get(i.name, "?").startswith(KPFX) for n in i.ins().values()])
ve = [e for e in ends if e[0] == "FF" and e[1] in vff]
groups = collections.Counter(re.sub(r"\[\d+\]$", "", qname(byname[f])).replace("bridge_i.", "") for f in vff)
print("VERDICT registers %d (%s); worst setup slack %d ps, worst hold slack %d ps; bench flops that can reach them %d; failing "
      "flops among those %d%s" % (len(vff), " ".join("%s:%d" % kv for kv in sorted(groups.items())), w(ve, 5), w(ve, 6),
                                  len(clos), len(failff & clos),
                                  (" (" + ", ".join(sorted(qname(byname[f]) for f in failff & clos)) + ")") if failff & clos else "")
      + "; bench flops driving the kernel %d, failing %d%s" % (
          len(kin), len(failff & kin), (" (" + ", ".join(sorted(qname(byname[f]) for f in failff & kin)) + ")") if failff & kin else ""))
print("BENCHSTA period_ps=%d req_ps=%d worst_setup_ps=%d setup_fail=%d hold_fail=%d worst_hold_ps=%d" % (
    P, round(R), w(ends, 5), len(fs), len(fh), w(ends, 6)))
