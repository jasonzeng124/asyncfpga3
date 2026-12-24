#!/usr/bin/env python3
"""gsplit.py ENV ROUTED_JSON OUT.v [MONITOR.v ...] -- the clocked bench harness out of the gate-level simulation
(owner 2026-12-04 19:00, "this gls is so slow").

Reads gen.py's netlist_baked.v (ENV, the bits-decoded netlist with its SDF delays baked in), names.map and nextpnr's
routed JSON (for the kernel's cell names), and writes OUT.v: the same `module top` in which
  - GATE LEVEL, unchanged (same instance, same delays, same ICBUFs): the kernel (cells under bridge_i.udut.), every
    harness combinational cell on a combinational loop (the bridge's own C-elements), the latches, every RAMB18 /
    DSP48 whole (a RAM's bench-side port registers then become boundary flops), and the BOUNDARY:
    the harness's combinational fan-in of every kernel input back to the first flops (the LAUNCH cone and its flops),
    its combinational fan-out of every kernel output up to the first flops (the CAPTURE cone and its flops), and the
    same fan-in cones of every boundary flop's asynchronous pins (an ASYNC SR, a clock that is not the bench clock).
    The PS7 model, the clock buffer and the constants stay as they are.
  - CYCLE LEVEL: every other harness cell (the interior: flops all on the bench clock, LUTs, F7/F8 muxes, carry
    chains), as ONE process on the bench clock's rising edge at the clock buffer's output.  At the edge it reads the
    gate-level nets it depends on (boundary flops, launch-cone LUTs, PS7 outputs: all launched by the same clock, so
    they hold their pre-edge values at that instant), evaluates the interior LUTs in topological order at zero delay,
    and clocks the interior flops (SR ? SRVAL : CE ? D : Q; an ASYNC flop's SR also applies after the edge and at
    time 0, as the gate's async clear does).  Each interior net that a gate-level cell (or a monitor) reads is driven
    after the edge by a delayed assignment: a flop's Q at its own clock pin arrival + TCKQ (exactly when the gate's
    Q moved); a combinational net is evaluated again half a bench period after the edge and driven then (it may
    read gate-level nets that move after the edge: a boundary flop's Q, a PS7 output; its readers sample it at the
    next edge).  The routed ICBUFs from that net to its gate-level readers are kept.
Exact as long as the interior is synchronous and closes timing at the bench clock (the boundary flops still sample
with their own setup / hold / metastability model).  What this does not model: an interior flop's own setup / hold
check (it cannot fail when timing closes; a run that violates one would differ) and its runt / metastability model.
Writes OUT.v.split.txt (the counts, the boundary, the delays used) and OUT.v.class.tsv (cell -> class).
Env: GSPLIT_MODE=event (the interior as zero-delay structural LUTs + one flop process: evaluates only what changes;
see the MODE event block), GSPLIT_NETLIST=netlist.v (the annotated build, research/tools/gsplit/annotate_split.sh),
GSPLIT_NEG=cap_early | early | nohalf | noedge | nodrive, or several joined by commas (negative controls: the model captures
the kernel's outputs one cycle early / drives its outputs inside the boundary flops' hold window / skips the half-period
read / edge read / half drive check; nohalf,noedge,nodrive is the split as it was before all three; an unknown name refuses),
GSPLIT_DEBUG=T (print every x model net at T ps).
research/data/gsplit (owner 2026-12-04 19:00; gsplitval_61: 61 / 61 routes IDENTICAL). cells/gls/ps/build_ps.sh runs it on
every gen_bench.py bench (PS_HOST=ps7_bench.v): the only path since flow v19."""
import sys, os, re, collections
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from gsplit_lib import parse_netlist, kernel_names, KPFX

env, rj, out = sys.argv[1:4]
mons = sys.argv[4:]
NETLIST = os.environ.get("GSPLIT_NETLIST", "netlist_baked.v")
TLATE_DEFAULT = 6000      # (unused since benchclk v2: the first edge waits PERIOD / 2, the later ones the measured half)
NEG = set(filter(None, os.environ.get("GSPLIT_NEG", "").split(",")))   # negative controls (see the README)
if NEG - {"cap_early", "early", "nohalf", "noedge", "nodrive"}:
    sys.exit("gsplit: GSPLIT_NEG: unknown negative control(s) %s" % ",".join(sorted(NEG - {"cap_early", "early", "nohalf", "noedge", "nodrive"})))
head, wires, insts, tail = parse_netlist(os.path.join(env, NETLIST))
orig = kernel_names(os.path.join(env, "names.map"), rj)
drv = {}
for i in insts:
    for p, n in i.outs().items():
        assert n not in drv, (n, i.name)
        drv[n] = (i, p)


def src(n):
    while n in drv and drv[n][0].typ == "ICBUF":
        n = drv[n][0].ports["I"]
    return n


cells = [i for i in insts if i.typ != "ICBUF"]
byname = {i.name: i for i in cells}
SEQ = ("SLICE_FFX",)
COMB = ("SLICE_LUTX", "SELMUX2_1", "CARRY4")
kind = {}
for i in cells:
    on = orig.get(i.name, "?")
    if on.startswith(KPFX):
        kind[i.name] = "K"
    elif i.typ in SEQ:
        kind[i.name] = "HS"
    elif i.typ in COMB:
        kind[i.name] = "HC"
    elif i.typ in ("SLICE_LATX", "RAMB18E1_RAMB18E1", "DSP48E1_DSP48E1"):
        kind[i.name] = "K"          # a latch is level-sensitive, a RAM / DSP has a kernel-side port: kept at gate level,
                                    # and its pins seed both cones (its bench-side port's registers become boundary)
    else:
        kind[i.name] = "G"          # PS7, BUFG, constants, pads
unknown = [i.typ for i in cells if kind[i.name] == "G" and i.typ not in
           ("PS7_PS7", "BUFGCTRL", "PSEUDO_GND", "PSEUDO_VCC", "PAD", "IOB33_OUTBUF")]
if unknown:
    sys.exit("gsplit: no cycle model for %s" % collections.Counter(unknown))
rdr = collections.defaultdict(list)
for i in cells:
    for p, n in i.ins().items():
        rdr[src(n)].append((i, p))

# harness comb cells on a combinational loop (Tarjan over HC -> HC edges): async state, kept at gate level
hc = [i.name for i in cells if kind[i.name] == "HC"]
succ = {c: [r.name for n in byname[c].outs().values() for r, _ in rdr.get(n, []) if kind[r.name] == "HC"] for c in hc}
idx, low, onst, stk, comp, cnt = {}, {}, set(), [], {}, [0]
sys.setrecursionlimit(100000)


def strong(v):
    idx[v] = low[v] = cnt[0]; cnt[0] += 1; stk.append(v); onst.add(v)
    for w in succ[v]:
        if w not in idx:
            strong(w); low[v] = min(low[v], low[w])
        elif w in onst:
            low[v] = min(low[v], idx[w])
    if low[v] == idx[v]:
        sc = []
        while True:
            w = stk.pop(); onst.discard(w); sc.append(w)
            if w == v:
                break
        if len(sc) > 1 or v in succ[v]:
            for w in sc:
                comp[w] = 1


for v in hc:
    if v not in idx:
        strong(v)
loops = set(comp)
for c in loops:
    kind[c] = "K"

CLK = None
for i in cells:
    if i.typ == "BUFGCTRL":
        CLK = i.ports["O"]
L, C, BF = set(), set(), set()


def launch(nets):
    st = list(nets)
    while st:
        n = src(st.pop())
        if n not in drv:
            continue
        d = drv[n][0]
        k = kind[d.name]
        if k == "HC" and d.name not in L:
            L.add(d.name); st.extend(d.ins().values())
        elif k == "HS" and d.name not in BF:
            BF.add(d.name); new_bf.append(d.name)


CBF = set()                            # flops the capture cone reaches (the first flop after a kernel output)


def capture(nets):
    st = list(nets)
    seen = set()
    while st:
        n = st.pop()
        if n in seen:
            continue
        seen.add(n)
        for r, p in rdr.get(n, []):
            k = kind[r.name]
            if k == "HC" and r.name not in C:
                C.add(r.name); st.extend(r.outs().values())
            elif k == "HS" and r.name not in BF:
                BF.add(r.name); new_bf.append(r.name); CBF.add(r.name)
            elif k == "HS":
                CBF.add(r.name)


new_bf = []
kc = [i for i in cells if kind[i.name] == "K"]
launch([n for i in kc for n in i.ins().values()])
capture([n for i in kc for n in i.outs().values()])
# async pins of boundary flops (and of the interior: an ASYNC SR not driven by the clocked logic) -> launch cone
done = set()
while new_bf:
    b = byname[new_bf.pop()]
    pins = []
    if b.param("ASYNC") == "1'b1":
        pins.append(b.ports["SR"])
    if src(b.ports["CK"]) != CLK:
        pins.append(b.ports["CK"])
    launch(pins)
G = {i.name for i in cells if kind[i.name] in ("K", "G")} | L | C | BF

# ---- the interior's own timing (2026-12-06; research/data/gsplit/README.md section 8) ----
# The model is exact only where the interior closes timing at the bench clock: at an edge, each interior flop takes
# what its sources launched at the PREVIOUS edge (the model's pre-edge read).  The gate samples something else if a
# source launched at THIS edge reaches a pin before the pin's hold window closes (arrival <= clock arrival + THD), or
# one launched at the previous edge lands inside the setup window (arrival >= T + clock arrival - TSU).  Seen:
# dumpval_61's cmpchain s1 at the min column, sync_o_reql[1]'s D 9 ps inside its 262 ps hold window, one call one
# bench cycle shorter in the whole netlist.  Static check on the baked delays (min / max over every path through the
# harness's combinational cells, ICBUFs included); each flop that fails it is kept at gate level with the whole
# combinational fan-in cone of its D / CE / SR (back to flops and gate-level nets), so it samples what the gate
# samples, with the same flop model, delays and seed.  A pin whose cone reaches an asynchronous source (the kernel, a
# loop, a latch, a RAM / DSP output, a flop on another clock or reset from one) is counted, not moved: those cones are
# the boundary's by construction (the asserts below).  GSPLIT_PERIOD (ps, default 12000: the benches' FCLK_PS).
PERIOD = int(os.environ.get("GSPLIT_PERIOD", "12000"))
_DEF = {}
for _m in re.finditer(r"module (\w+)\b(.*?)endmodule", open(os.path.join(os.path.dirname(os.path.abspath(__file__)),
                                                                     "..", "prims.v")).read(), re.S):
    for _k, _v in re.findall(r"\b(T[A-Z0-9]+)\s*=\s*(\d+)", _m.group(2)):
        _DEF.setdefault(_m.group(1), {}).setdefault(_k, int(_v))
ICK0 = {}
for i in cells:
    if i.typ in SEQ:
        w = i.ports["CK"]
        ICK0[i.name] = int(drv[w][0].param("D", "0")) if w in drv and drv[w][0].typ == "ICBUF" else 0
ASY = (0, 0, True)


def sta_arrivals(qasync):
    arr = {}
    for i in cells:
        if i.typ in SEQ:
            if src(i.ports["CK"]) != CLK or i.name in qasync:
                arr[i.ports["Q"]] = ASY
            else:
                t = ICK0[i.name] + int(i.param("TCKQ", "100")); arr[i.ports["Q"]] = (t, t, False)
        elif i.typ == "PS7_PS7":     # ps7_bench.v: outputs TCO = 100 ps after its MAXIGP0ACLK pin's edge
            w = i.ports.get("MAXIGP0ACLK")
            t = (int(drv[w][0].param("D", "0")) if w in drv and drv[w][0].typ == "ICBUF" else 0) + 100
            for n in i.outs().values():
                arr[n] = (t, t, False)
        elif kind[i.name] == "K" or i.typ == "BUFGCTRL":
            for n in i.outs().values():
                arr[n] = ASY
    def at(n):
        d = 0
        while n in drv and drv[n][0].typ == "ICBUF":
            d += int(drv[n][0].param("D", "0")); n = drv[n][0].ports["I"]
        a = arr.get(n)
        return None if a is None else (a[0] + d, a[1] + d, a[2])
    hcs = [i for i in cells if kind[i.name] == "HC"]
    hdep = {i.name: set() for i in hcs}
    for i in hcs:
        for n in i.ins().values():
            s_ = src(n)
            if s_ in drv and drv[s_][0].name in hdep:
                hdep[i.name].add(drv[s_][0].name)
    seen, todo = set(), []
    def topo(v):
        st_ = [(v, iter(sorted(hdep[v])))]
        seen.add(v)
        while st_:
            u, it = st_[-1]
            w = next(it, None)
            if w is None:
                st_.pop(); todo.append(u)
            elif w not in seen:
                seen.add(w); st_.append((w, iter(sorted(hdep[w]))))
    for i in hcs:
        if i.name not in seen:
            topo(i.name)
    for nm in todo:
        i = byname[nm]
        for op, on in i.outs().items():
            mn, mx, asy = None, None, False
            for ip, inet in i.ins().items():
                a = at(inet)
                if a is None:
                    continue
                k = "T%s%s" % (ip, op)
                dl = i.param(k)
                dl = int(dl) if dl is not None else _DEF.get(i.typ, {}).get(k)
                if dl is None:
                    continue
                asy = asy or a[2]
                mn = a[0] + dl if mn is None else min(mn, a[0] + dl)
                mx = a[1] + dl if mx is None else max(mx, a[1] + dl)
            if mn is not None:
                arr[on] = (mn, mx, asy)
    return at


qasync = set()
while True:                  # a flop reset asynchronously from an asynchronous source moves at any time
    at = sta_arrivals(qasync)
    more = {i.name for i in cells if i.typ in SEQ and i.param("ASYNC") == "1'b1" and i.name not in qasync
            and (lambda a: a is not None and a[2])(at(i.ports["SR"]))}
    if not more:
        break
    qasync |= more
PROM, sta_viol, sta_async = set(), [], 0
for i in cells:
    if i.typ not in SEQ or i.name in G or src(i.ports["CK"]) != CLK:
        continue
    tsu = int(i.param("TSU", "0")) or 25; thd = int(i.param("THD", "0")) or 25
    for p in ("D", "CE", "SR"):
        if p not in i.ports or (p == "SR" and i.param("ASYNC") == "1'b1"):
            continue
        a = at(i.ports[p])
        if a is None:
            continue
        if a[2]:
            sta_async += 1; continue
        hs, ss = a[0] - (ICK0[i.name] + thd), (PERIOD + ICK0[i.name] - tsu) - a[1]
        if hs <= 0 or ss <= 0:
            sta_viol.append((i.name, p, hs, ss)); PROM.add(i.name)
pst = [n for f in PROM for p, n in byname[f].ins().items() if p in ("D", "CE", "SR")]
while pst:
    s_ = src(pst.pop())
    if s_ in drv and drv[s_][0].name not in G and drv[s_][0].name not in PROM and kind[drv[s_][0].name] == "HC":
        PROM.add(drv[s_][0].name); pst.extend(drv[s_][0].ins().values())
G |= PROM

# ---- the half-period read (2026-12-23, helper tlfail: twoloops s1 x8 at SLOW_MAX) ----
# An interior combinational net that a gate-level cell reads is evaluated again half a bench period after the edge
# (gs_ocomb below), and what it reads from the gate level it reads AT THAT TIME.  That is the gate's value only if every
# gate-level net it reads has settled by then.  twoloops s1 x8 at SLOW_MAX: the timing island above put three LUTs
# between st[0] and bench_o_ack's enable at gate level; their output settled 8.4 ns after the edge, the model read the
# old value at 6 ns, enabled bench_o_ack in the first S_WAIT_RES cycle with no o_req, the bench acknowledged the
# kernel's result the moment it rose (a 12.7 ns o_req pulse: hold_fallback on 4 of 11 batches) -- and the whole
# netlist, the same delays, passes 11 / 11.  The check: every input of a combinational cell in the outside readers'
# cones that is read from the gate level must have its LATEST arrival (from the clock buffer, the baked delays and
# ICBUFs; a net the model itself drives counts from when the model drives it) before PERIOD / 2.  A cell that fails is
# kept at gate level with the interior combinational fan-in cone of its inputs (back to the flops, whose Q the model
# drives at the gate's own time), as the timing island is, until no cell fails.  An input whose cone reaches an
# asynchronous source has no latest arrival: counted, not moved, as in the timing check.  A route where nothing fails
# is split exactly as before.
HALF = PERIOD // 2
INF = float("inf")


def half_read_late():
    ins_ = {i.name for i in cells if i.name not in G}
    memo = {}

    def base(n):
        if n not in drv:
            return None
        i, p = drv[n]
        if i.typ in SEQ:
            if src(i.ports["CK"]) != CLK or i.name in qasync:
                return INF
            return ICK0[i.name] + int(i.param("TCKQ", "100"))
        if i.typ == "PS7_PS7":
            w = i.ports.get("MAXIGP0ACLK")
            return (int(drv[w][0].param("D", "0")) if w in drv and drv[w][0].typ == "ICBUF" else 0) + 100
        if i.typ in ("PSEUDO_GND", "PSEUDO_VCC"):
            return None
        if kind[i.name] != "HC":
            return INF                   # the kernel, a loop, a latch, a RAM / DSP, the clock, a pad: no bench-clock time
        if i.name in ins_:
            return HALF                  # driven by the model at the half period (gs_outc)
        m = None
        for ip, inet in i.ins().items():
            a = arr(inet)
            if a is None:
                continue
            k = "T%s%s" % (ip, p)
            dl = i.param(k)
            dl = int(dl) if dl is not None else _DEF.get(i.typ, {}).get(k)
            if dl is None:
                continue
            m = a + dl if m is None else max(m, a + dl)
        return m

    def arr(n):
        d = 0
        while n in drv and drv[n][0].typ == "ICBUF":
            d += int(drv[n][0].param("D", "0")); n = drv[n][0].ports["I"]
        if n not in memo:
            memo[n] = None                # (a gate-level combinational cycle is a loop, kind K: not reached)
            memo[n] = base(n)
        v = memo[n]
        return None if v is None else v + d

    need_ = set()
    for i in cells:
        if i.name in G:
            for n in i.ins().values():
                s_ = src(n)
                if s_ in drv and drv[s_][0].name in ins_:
                    need_.add(s_)
    for m_ in mons:
        for n in re.findall(r"tb_ps\.dut\.(n\d+)", open(m_).read()):
            if n in drv and drv[n][0].name in ins_:
                need_.add(n)
    oc, st_ = set(), [n for n in need_ if drv[n][0].typ in COMB]
    while st_:
        s_ = src(st_.pop())
        if s_ in drv and drv[s_][0].name in ins_ and drv[s_][0].typ in COMB and drv[s_][0].name not in oc:
            oc.add(drv[s_][0].name); st_.extend(drv[s_][0].ins().values())
    late = []
    for c in sorted(oc):
        for p, n in byname[c].ins().items():
            s_ = src(n)
            if s_ in drv and drv[s_][0].name in ins_:
                continue                  # an interior net: gs_ocomb evaluates it in the same pass
            a = arr(n)
            if a == INF:
                asy_.add((c, p))          # an asynchronous source: counted, not moved (as in the timing check above)
            elif a is not None and a >= HALF:
                late.append((c, p, a))
    return late


# ---- the edge read and the half drive (2026-12-23, helper benchclk v2; audit T272 A1-3b) ----
# The half-period read above covers what the model reads HALF a period after the edge.  Two more reads cross the boundary:
#  EDGE READ.  At the edge the model evaluates the interior comb at zero delay and clocks the interior flops: every
#    gate-level net in an interior flop's D / CE / SR cone is read AT THE EDGE (the clock buffer's output, where the model's
#    process runs).  The gate flop takes the value that reaches its pin before its own clock arrival minus setup, which the
#    timing check above lets run to PERIOD + ICK - TSU; the model's value is the gate's only if the net settled before the
#    edge.  Audit T272 A1-3b, pert2 (tl1, one ICBUF +3708 ps): n671 settles at 12300, the timing check passes it (12409 <=
#    12914), the model reads the old value and the interior flop it feeds rises one cycle late.  The check: the latest
#    arrival of the net the model reads (the source net: ref() strips the ICBUFs, whose delay to the flop's pin is the
#    timing check's business; a net the model drives counts from when it drives it) must be before PERIOD - TSU of the
#    flop it feeds.
#  HALF DRIVE.  A combinational net the model drives (gs_outc) changes once, at the half period, with its final value;
#    the gate's net settles at its own time.  A gate-level flop that reads it (a launch register's enable, a capture
#    cone LUT) samples the same value in both only if both arrivals meet its setup and hold: the split's (half period +
#    the gate-level path) and the whole netlist's (the timing check's arrivals).  Audit pert4: an ICBUF 105 -> 7800 ps
#    into a boundary flop's D: the split's arrival 13800 misses setup, the whole netlist's 12039 does not, gsplit was silent.
# A failure moves the reader to gate level (an edge read: the flop with its interior comb fan-in; a half drive: the
# model's comb cone behind the net), and the three checks run again until none fails (a fixed point, as A1-3a found the
# half-period read needs).  Fails closed: an input the model reads at the edge with no bench-clock time (an asynchronous
# source, a flop on another clock, a gate-level driver the walk does not time: loop, latch, RAM / DSP) moves its reader
# to gate level, where the gate's own flop model samples it.  A cell input with no delay arc to the output (prims.v's
# arcs, read as the timing check above reads them) is not a dependence; a cell with none at all is a constant.
# GSPLIT_NEG=noedge / nodrive (negative controls): that check off.


def split_arrivals():
    """the split's view: (earliest, latest) ps after the clock buffer's edge at a net (ICBUFs to the reading pin
    included), INF for no bench-clock time (async source), None for a constant"""
    ins_ = {i.name for i in cells if i.name not in G}
    memo = {}

    def base(n):
        if n not in drv:
            return None
        i, p = drv[n]
        if i.typ in SEQ:
            if src(i.ports["CK"]) != CLK or i.name in qasync:
                return INF
            t = ICK0[i.name] + int(i.param("TCKQ", "100"))
            return (t, t)
        if i.typ == "PS7_PS7":
            w = i.ports.get("MAXIGP0ACLK")
            t = (int(drv[w][0].param("D", "0")) if w in drv and drv[w][0].typ == "ICBUF" else 0) + 100
            return (t, t)
        if i.typ in ("PSEUDO_GND", "PSEUDO_VCC"):
            return None
        if kind[i.name] != "HC":
            return INF
        if i.name in ins_:
            return (HALF, HALF)           # the model drives it at the half period (gs_outc)
        mn = mx = None
        for ip, inet in i.ins().items():
            a = sarr(inet)
            if a is None:
                continue
            k = "T%s%s" % (ip, p)
            dl = i.param(k)
            dl = int(dl) if dl is not None else _DEF.get(i.typ, {}).get(k)
            if dl is None:
                continue                  # no arc from this pin to this output: no dependence
            if a == INF:
                return INF
            mn = a[0] + dl if mn is None else min(mn, a[0] + dl)
            mx = a[1] + dl if mx is None else max(mx, a[1] + dl)
        return None if mn is None else (mn, mx)

    def sarr(n):
        d = 0
        while n in drv and drv[n][0].typ == "ICBUF":
            d += int(drv[n][0].param("D", "0")); n = drv[n][0].ports["I"]
        if n not in memo:
            memo[n] = INF                 # (a gate-level combinational cycle is a loop, kind K: not reached; INF if it were)
            memo[n] = base(n)
        v = memo[n]
        return v if v is None or v == INF else (v[0] + d, v[1] + d)
    return sarr


def sync_pins(i):
    return [p for p in ("D", "CE", "SR") if p in i.ports and not i.ports[p].startswith("1'b")
            and not (p == "SR" and i.param("ASYNC") == "1'b1")]


def edge_read_late():
    sarr = split_arrivals()
    late = []
    for f in cells:
        if f.typ not in SEQ or f.name in G or src(f.ports["CK"]) != CLK:
            continue
        lim = PERIOD - (int(f.param("TSU", "0")) or 25)
        for p in sync_pins(f):
            st_, seen = [f.ports[p]], set()
            while st_:
                n = st_.pop()
                s_ = src(n)
                if s_ not in drv:
                    continue
                d = drv[s_][0]
                if d.name not in G:
                    if d.typ in COMB and d.name not in seen:
                        seen.add(d.name); st_.extend(d.ins().values())   # evaluated by the model at the edge
                    continue                                             # (an interior flop: the model's own state)
                a = sarr(s_)                     # the model reads the source net (ref()); the pin is the timing check's
                if a is not None and (a == INF or a[1] >= lim):
                    late.append((f.name, p, s_, a[1] if a != INF else INF, lim))
    return late


def half_drive_late():
    """gate-level flops reading (through gate-level comb) a net the model drives at the half period: the arrival over the
    paths through such nets, in the split (driven at PERIOD / 2) and in the whole netlist (the timing check's arrivals)"""
    ins_ = {i.name for i in cells if i.name not in G}
    memo = ({}, {})

    def via(n, w):                        # w = 0: the split's view, 1: the whole netlist's; None: no path through the model
        d = 0
        while n in drv and drv[n][0].typ == "ICBUF":
            d += int(drv[n][0].param("D", "0")); n = drv[n][0].ports["I"]
        if n not in memo[w]:
            memo[w][n] = None
            v = None
            if n in drv:
                i, p = drv[n]
                if i.name in ins_ and i.typ in COMB:
                    if w == 0:
                        v = (HALF, HALF)
                    else:
                        a = at(n)
                        v = INF if a is None or a[2] else (a[0], a[1])
                elif i.name not in ins_ and kind[i.name] == "HC":
                    mn = mx = None
                    for ip, inet in i.ins().items():
                        a = via(inet, w)
                        if a is None:
                            continue
                        k = "T%s%s" % (ip, p)
                        dl = i.param(k)
                        dl = int(dl) if dl is not None else _DEF.get(i.typ, {}).get(k)
                        if dl is None:
                            continue
                        if a == INF:
                            mn = mx = INF; break
                        mn = a[0] + dl if mn is None else min(mn, a[0] + dl)
                        mx = a[1] + dl if mx is None else max(mx, a[1] + dl)
                    v = None if mn is None else (INF if mn == INF else (mn, mx))
            memo[w][n] = v
        v = memo[w][n]
        return v if v is None or v == INF else (v[0] + d, v[1] + d)

    late = []
    for g in cells:
        if g.typ not in SEQ or g.name not in G or kind[g.name] != "HS" or src(g.ports["CK"]) != CLK or g.name in qasync:
            continue
        lim_s = PERIOD + ICK0[g.name] - (int(g.param("TSU", "0")) or 25)
        lim_h = ICK0[g.name] + (int(g.param("THD", "0")) or 25)
        for p in sync_pins(g):
            why, mc = [], set()
            for w, nm in ((0, "split"), (1, "whole")):
                a = via(g.ports[p], w)
                if a == INF:
                    why.append("%s: no bench-clock time" % nm)
                elif a is not None and (a[1] >= lim_s or a[0] <= lim_h):
                    why.append("%s %d..%d" % (nm, a[0], a[1]))
            if why:
                st_, seen = [g.ports[p]], set()
                while st_:
                    s_ = src(st_.pop())
                    if s_ not in drv:
                        continue
                    d = drv[s_][0]
                    if d.name in ins_:
                        if d.typ in COMB:
                            mc.add(s_)
                    elif kind[d.name] == "HC" and d.name not in seen:
                        seen.add(d.name); st_.extend(d.ins().values())
                late.append((g.name, p, mc, "; ".join(why), lim_h, lim_s))
    return late


def cone_back(nets, new):
    """the interior comb fan-in of NETS (back to the flops, whose Q the model drives at the gate's own time) into NEW"""
    pst = list(nets)
    while pst:
        s_ = src(pst.pop())
        if s_ in drv and drv[s_][0].name not in G and drv[s_][0].name not in new and drv[s_][0].typ in COMB:
            new.add(drv[s_][0].name); pst.extend(drv[s_][0].ins().values())
    return new


HPROM, half_late, asy_ = set(), [], set()
EPROM, edge_late, DPROM, drive_late, passes = set(), [], set(), [], 0
while True:              # NEGATIVE CONTROLS GSPLIT_NEG=nohalf / noedge / nodrive: that check off (nohalf: the split as before it)
    passes += 1
    lt = half_read_late() if "nohalf" not in NEG else []
    if lt:
        half_late += lt
        new = cone_back([n for c, _, _ in lt for n in byname[c].ins().values()], {c for c, _, _ in lt})
        HPROM |= new; G |= new
        continue
    le = edge_read_late() if "noedge" not in NEG else []
    if le:
        edge_late += le
        new = {f for f, _, _, _, _ in le}
        new = cone_back([byname[f].ports[p] for f in new for p in sync_pins(byname[f])], new)
        EPROM |= new; G |= new
        continue
    ld = half_drive_late() if "nodrive" not in NEG else []
    if ld:
        drive_late += ld
        new = cone_back([n for _, _, mc, _, _, _ in ld for n in mc], set())
        if not new:
            sys.exit("gsplit: half drive check: nothing to move for %s" % (ld[:3],))   # fail closed, never a silent pass
        DPROM |= new; G |= new
        continue
    break
interior = [i for i in cells if i.name not in G]
iset = {i.name for i in interior}
ffs = [i for i in interior if i.typ in SEQ]
bad = [i.name for i in ffs if src(i.ports["CK"]) != CLK]
if bad:
    sys.exit("gsplit: interior flops not on the bench clock: %s" % bad[:5])
# interior must not read the kernel or the capture cone (it would be in C): check
async_src = {n for i in cells if kind[i.name] == "K" for n in i.outs().values()} | \
            {n for c in C for n in byname[c].outs().values()}
for i in interior:
    for p, n in i.ins().items():
        assert src(n) not in async_src, (i.name, p, n)

# ---- the cycle model ----
def ref(n):
    s = src(n)
    if "cap_early" in NEG and s in drv and drv[s][0].name in CBF and drv[s][1] == "Q":
        # NEGATIVE CONTROL: the model reads what a capture flop is about to sample (its D) instead of its Q, i.e.
        # it captures the kernel's outputs one bench cycle early
        return ref(drv[s][0].ports["D"])
    if s in drv and drv[s][0].name in iset:
        return "m_" + s
    return s                           # a gate-level net (boundary flop, launch LUT, PS7, constant): read at the edge

ICK = {}                               # clock pin arrival after the clock buffer, per flop
for i in cells:
    if i.typ in SEQ:
        w = i.ports["CK"]
        ICK[i.name] = int(drv[w][0].param("D", "0")) if w in drv and drv[w][0].typ == "ICBUF" else 0

comb = [i for i in interior if i.typ in COMB]
dep = {i.name: set() for i in comb}
for i in comb:
    for n in i.ins().values():
        s = src(n)
        if s in drv and drv[s][0].name in dep:
            dep[i.name].add(drv[s][0].name)
order, state = [], {}


def visit(v):
    if state.get(v) == 2:
        return
    if state.get(v) == 1:
        sys.exit("gsplit: combinational loop in the interior at %s" % v)
    state[v] = 1
    for w in sorted(dep[v]):
        visit(w)
    state[v] = 2
    order.append(v)


for i in comb:
    visit(i.name)


def lut_expr(i):
    init = i.param("INIT")
    ouse = i.param("OUSE", "0")
    p = i.ports
    if "O6" in i.outs():
        sel = "{%s}" % ", ".join(ref(p["A%d" % k]) for k in (6, 5, 4, 3, 2, 1))
        return [(i.outs()["O6"], "L%s[%s]" % (i.name, sel))], init
    sel = "{%s}" % ", ".join(ref(p["A%d" % k]) for k in (5, 4, 3, 2, 1))
    return [(i.outs()["O5"], "L%s[%s]" % (i.name, sel))], init


lines, decl, lparams = [], [], []
evals = {}
for nm in order:
    i = byname[nm]
    o = i.outs()
    if i.typ == "SLICE_LUTX":
        ex, init = lut_expr(i)
        w = 64 if "O6" in o else 32
        v = int(init.split("'h")[1], 16)
        if w == 32:
            v &= 0xffffffff
        lparams.append("  localparam [%d:0] L%s = %d'h%x;" % (w - 1, i.name, w, v))
        # the index is the fast path; an x / z on any pin takes the gate's own ?: tree (fid_core.vh FID_LUT6: x out
        # only where the selected entries differ), e.g. a read mux past a capture register that is still x
        evals[nm] = []
        for n, e in ex:
            sel = e[e.index("[") + 1:-1]
            arg = ("L%s, %s" % (i.name, sel)) if w == 64 else ("{32'b0, L%s}, {1'b0, %s}" % (i.name, sel))
            evals[nm].append("m_%s = %s; if (m_%s === 1'bx) m_%s = gs_lut6(%s);" % (n, e, n, n, arg))
    elif i.typ == "SELMUX2_1":
        evals[nm] = ["m_%s = %s ? %s : %s;" % (o["OUT"], ref(i.ports["S0"]), ref(i.ports["D1"]), ref(i.ports["D0"]))]
    elif i.typ == "CARRY4":
        P = lambda k: ref(i.ports[k]) if k in i.ports else "1'b0"
        e = ["c4_ = %s | %s;" % (P("CIN"), P("CYINIT"))]
        for k in range(4):
            if "O%d" % k in o:
                e.append("m_%s = %s ^ c4_;" % (o["O%d" % k], P("S%d" % k)))
            e.append("c4_ = %s ? c4_ : %s;" % (P("S%d" % k), P("DI%d" % k)))
            if "CO%d" % k in o:
                e.append("m_%s = c4_;" % o["CO%d" % k])
        evals[nm] = e
    for n in o.values():
        decl.append("  reg m_%s;" % n)
for i in ffs:
    decl.append("  reg m_%s = 1'b%s;" % (i.ports["Q"], i.param("INIT", "1'b0")[-1]))

# nets an outside reader needs: gate-level cells (through their ICBUFs) and the monitors
need = set()
for i in cells:
    if i.name in G:
        for n in i.ins().values():
            s = src(n)
            if s in drv and drv[s][0].name in iset:
                need.add(s)
mon_nets = set()
for m in mons:
    for n in re.findall(r"tb_ps\.dut\.(n\d+)", open(m).read()):
        mon_nets.add(n)
        if n in drv and drv[n][0].name in iset:
            need.add(n)
qdel = {}
for i in ffs:
    qdel[i.ports["Q"]] = ICK[i.name] + int(i.param("TCKQ", "100"))
dff_max = max(qdel.values()) if qdel else 0
odel = {n: qdel[n] for n in need if n in qdel}

# async SR flops: their SR cone, evaluated again after the edge and at time 0
asy = [i for i in ffs if i.param("ASYNC") == "1'b1"]
acone = set()
st = [i.ports["SR"] for i in asy]
while st:
    s = src(st.pop())
    if s in drv and drv[s][0].name in dep and drv[s][0].name not in acone:
        acone.add(drv[s][0].name); st.extend(drv[s][0].ins().values())
aorder = [nm for nm in order if nm in acone]
# after the edge, only the comb cells some outside reader sees need evaluating again (the next edge does all)
ocone = set()
st = [n for n in need if drv[n][0].typ in COMB]
while st:
    s_ = src(st.pop())
    if s_ in drv and drv[s_][0].name in dep and drv[s_][0].name not in ocone:
        ocone.add(drv[s_][0].name); st.extend(drv[s_][0].ins().values())
oorder = [nm for nm in order if nm in ocone]

B = []
B.append("  // ---- gsplit: the bench harness's interior as a cycle-level model (cells/gls/ps/gsplit.py) ----")
B += lparams + decl
B.append("  reg c4_;")
B.append("  function gs_lut6(input [63:0] t, input [5:0] a);   // {A6..A1}: FID_LUT6's mux tree")
B.append("    reg [31:0] w5; reg [15:0] w4; reg [7:0] w3; reg [3:0] w2; reg [1:0] w1;")
B.append("    begin w5 = a[5] ? t[63:32] : t[31:0]; w4 = a[4] ? w5[31:16] : w5[15:0]; w3 = a[3] ? w4[15:8] : w4[7:0];")
B.append("          w2 = a[2] ? w3[7:4] : w3[3:0]; w1 = a[1] ? w2[3:2] : w2[1:0]; gs_lut6 = a[0] ? w1[1] : w1[0]; end")
B.append("  endfunction")
for n in sorted(need, key=lambda x: int(x[1:])):
    B.append("  reg mo_%s = 1'bx;" % n)
    B.append("  assign %s = mo_%s;" % (n, n))


def ff_next(i, edge):
    q = "m_" + i.ports["Q"]
    sr, ce, d = ref(i.ports["SR"]), ref(i.ports["CE"]), ref(i.ports["D"])
    srv = "1'b" + i.param("SRVAL", "1'b0")[-1]
    return "n_%s = (%s === 1'b1) ? %s : (%s ? %s : %s);" % (i.ports["Q"], sr, srv, ce, d, q)


for i in ffs:
    B.append("  reg n_%s;" % i.ports["Q"])
B.append("  task gs_comb; begin")
for nm in order:
    B += ["    " + x for x in evals[nm]]
B.append("  end endtask")
B.append("  task gs_async; begin")
for nm in aorder:
    B += ["    " + x for x in evals[nm]]
for i in asy:
    B.append("    if (%s === 1'b1) m_%s = 1'b%s;" % (ref(i.ports["SR"]), i.ports["Q"], i.param("SRVAL", "1'b0")[-1]))
B.append("  end endtask")
B.append("  task gs_ocomb; begin")
for nm in oorder:
    B += ["    " + x for x in evals[nm]]
B.append("  end endtask")
# outputs: a flop's Q at its own clock arrival + TCKQ (exactly when the gate's Q moves); a combinational net half a
# bench period after the edge, evaluated THEN: it may read gate-level nets that move after the edge (a boundary
# flop's Q, a PS7 output), and its gate-level readers only sample it at the next edge
qneed = sorted((n for n in need if n in qdel), key=lambda x: int(x[1:]))
cneed = sorted((n for n in need if n not in qdel), key=lambda x: int(x[1:]))
B.append("  task gs_outq(input integer now); begin")
for n in qneed:
    d = 1 if "early" in NEG else odel[n]   # NEG early: 1 ps after the clock buffer's edge, inside the hold window
    B.append("    if (now) mo_%s = m_%s; else mo_%s <= #(%d) m_%s;" % (n, n, n, d, n))
B.append("  end endtask")
B.append("  task gs_outc; begin")
for n in cneed:
    B.append("    mo_%s = m_%s;" % (n, n))
B.append("  end endtask")
B.append("  time gs_tprev = 0, gs_half = %d;" % HALF)   # the first edge too: the period the checks above used (A1-3c a)
B.append("  initial begin #2000; gs_comb; gs_async; gs_comb; gs_outq(1); gs_outc; end")
if os.environ.get("GSPLIT_DEBUG"):   # GSPLIT_DEBUG=T: at T ps, name every model net that is x
    B.append("  initial begin #%s;" % os.environ["GSPLIT_DEBUG"])
    for nm in order:
        for n in byname[nm].outs().values():
            ins_ = sorted(byname[nm].ins().items())
            B.append("    if (m_%s === 1'bx) $display(\"GSX comb %s %s %s\", %s);" % (n, n, nm,
                     " ".join("%s=%s:%%b" % (p_, ref(w_)) for p_, w_ in ins_), ", ".join(ref(w_) for p_, w_ in ins_)))
    for i in ffs:
        n = i.ports["Q"]
        B.append("    if (m_%s === 1'bx) $display(\"GSX ff %s %s\");" % (n, n, i.name))
    B.append("  end")
B.append("  always @(posedge %s) begin" % CLK)
B.append("    if (gs_tprev > 0) gs_half = ($time - gs_tprev) / 2;")
B.append("    gs_tprev = $time;")
B.append("    gs_comb;")
for i in ffs:
    B.append("    " + ff_next(i, 1))
for i in ffs:
    B.append("    m_%s = n_%s;" % (i.ports["Q"], i.ports["Q"]))
B.append("    gs_async;")
B.append("    gs_outq(0);")
B.append("    #%s;" % ("1" if "early" in NEG else "(gs_half)"))
B.append("    gs_ocomb;")
B.append("    gs_outc;")
B.append("  end")


# ---- MODE event (GSPLIT_MODE=event): the same interior, evaluated only where something changed ----
# The levelized process above evaluates every interior LUT at every edge although ~65 of 5600 interior cells change per
# bench cycle (research/tools/gsplit/vcd_split.py on collatz).  Here the interior LUTs / F7-F8 muxes / carry chains are
# zero-delay structural models (the gate's own ?: tree, so the same x behaviour), driven by the flops' VISIBLE
# outputs; the flops are one process at the edge (next state from the settled comb values, then each flop's visible
# Q moves at its own clock arrival + TCKQ, scheduled only when it changes); an ASYNC flop's SR acts whenever its
# (zero-delay) SR net rises; and each interior net a gate-level cell reads is a transport copy GSPLIT_DC ps (default
# 2000) after the zero-delay value, so it can never enter a boundary flop's hold window ahead of the gate's own path.
if os.environ.get("GSPLIT_MODE") == "event":
    DC = int(os.environ.get("GSPLIT_DC", "2000"))
    def eref(n):
        s_ = src(n)
        if s_ in drv and drv[s_][0].name in iset:
            return "m_" + s_
        return s_
    if "cap_early" in NEG:
        _eref0 = eref
        def eref(n):
            s_ = src(n)
            if s_ in drv and drv[s_][0].name in CBF and drv[s_][1] == "Q":
                return eref(drv[s_][0].ports["D"])
            return _eref0(n)
    B = ["  // ---- gsplit (event mode): the bench harness's interior at the cycle level (cells/gls/ps/gsplit.py) ----"]
    for i in comb:
        o = i.outs()
        if i.typ == "SLICE_LUTX":
            init = i.param("INIT"); v = int(init.split("'h")[1], 16)
            if "O6" in o:
                sel = ", ".join(eref(i.ports["A%d" % k]) for k in (6, 5, 4, 3, 2, 1))
                B.append("  GS_LUT6 #(.INIT(64'h%016x)) g%s (.a({%s}), .o(m_%s));" % (v, i.name, sel, o["O6"]))
            else:
                sel = ", ".join(eref(i.ports["A%d" % k]) for k in (5, 4, 3, 2, 1))
                B.append("  GS_LUT6 #(.INIT(64'h%016x)) g%s (.a({1'b0, %s}), .o(m_%s));" % (v & 0xffffffff, i.name, sel, o["O5"]))
            B.append("  wire m_%s;" % list(o.values())[0])
        elif i.typ == "SELMUX2_1":
            B.append("  wire m_%s = %s ? %s : %s;" % (o["OUT"], eref(i.ports["S0"]), eref(i.ports["D1"]), eref(i.ports["D0"])))
        elif i.typ == "CARRY4":
            P = lambda k: eref(i.ports[k]) if k in i.ports else "1'b0"
            c = "(%s | %s)" % (P("CIN"), P("CYINIT"))
            B.append("  wire g%s_c0 = %s;" % (i.name, c))
            prev = "g%s_c0" % i.name
            for k in range(4):
                if "O%d" % k in o:
                    B.append("  wire m_%s = %s ^ %s;" % (o["O%d" % k], P("S%d" % k), prev))
                B.append("  wire g%s_c%d = %s ? %s : %s;" % (i.name, k + 1, P("S%d" % k), prev, P("DI%d" % k)))
                prev = "g%s_c%d" % (i.name, k + 1)
                if "CO%d" % k in o:
                    B.append("  wire m_%s = %s;" % (o["CO%d" % k], prev))
    for i in ffs:
        q = i.ports["Q"]
        B.append("  reg m_%s = 1'b%s; reg n_%s;" % (q, i.param("INIT", "1'b0")[-1], q))
    B.append("  always @(posedge %s) begin" % CLK)
    for i in ffs:
        q = i.ports["Q"]
        sr, ce, d = eref(i.ports["SR"]), eref(i.ports["CE"]), eref(i.ports["D"])
        srv = "1'b" + i.param("SRVAL", "1'b0")[-1]
        e = d if (ce == "n3" and sr == "n2") else "(%s === 1'b1) ? %s : (%s ? %s : m_%s)" % (sr, srv, ce, d, q)
        B.append("    n_%s = %s;" % (q, e))
    for i in ffs:
        q = i.ports["Q"]
        dl = 1 if "early" in NEG else qdel[q]
        B.append("    if (n_%s !== m_%s) m_%s <= #(%d) n_%s;" % (q, q, q, dl, q))
    B.append("  end")
    # ASYNC flops: SR clears / presets at once (the visible Q after the flop's TCKQ, as the gate's SR -> Q)
    for i in asy:
        q = i.ports["Q"]; srv = "1'b" + i.param("SRVAL", "1'b0")[-1]
        B.append("  always @(%s) if (%s === 1'b1 && m_%s !== %s) m_%s <= #(%s) %s;" % (
            eref(i.ports["SR"]), eref(i.ports["SR"]), q, srv, q, i.param("TCKQ", "100"), srv))
    for n in sorted(need, key=lambda x: int(x[1:])):
        if n in qdel:
            B.append("  assign %s = m_%s;" % (n, n))         # a flop's visible Q already moves at the gate's time
        else:
            B.append("  reg mo_%s = 1'bx; always @(m_%s) mo_%s <= #(%d) m_%s; assign %s = mo_%s;" % (n, n, n, DC, n, n, n))
    TAILMOD = """
module GS_LUT6 (input wire [5:0] a, output wire o);   // gsplit: zero-delay LUT, FID_LUT6's ?: tree (a = {A6..A1})
    parameter [63:0] INIT = 64'h0;
    wire [31:0] w5 = a[5] ? INIT[63:32] : INIT[31:0];
    wire [15:0] w4 = a[4] ? w5[31:16] : w5[15:0];
    wire [ 7:0] w3 = a[3] ? w4[15:8] : w4[7:0];
    wire [ 3:0] w2 = a[2] ? w3[7:4] : w3[3:0];
    wire [ 1:0] w1 = a[1] ? w2[3:2] : w2[1:0];
    assign o = a[0] ? w1[1] : w1[0];
endmodule
"""
else:
    TAILMOD = ""

# ---- write: kept instances + ICBUFs into kept cells, the model ----
wread = collections.defaultdict(list)          # net -> cells reading it directly (an ICBUF is one sink pin)
for i in insts:
    for p_, n in i.ins().items():
        wread[n].append(i)


def ic_kept(i, seen=None):
    """an ICBUF is kept when what it feeds (a cell, or another ICBUF) is kept, or a monitor reads its output"""
    o = i.ports["O"]
    if o in mon_nets:
        return True
    for r in wread.get(o, []):
        if r.typ == "ICBUF":
            if ic_kept(r):
                return True
        elif r.name in G:
            return True
    return False


nk = collections.Counter()
with open(out, "w") as f:
    f.writelines(head)
    f.writelines(wires)
    for i in insts:
        if i.typ == "ICBUF":
            k = ic_kept(i)
            nk["ICBUF kept" if k else "ICBUF dropped"] += 1
        else:
            k = i.name in G
            nk[(i.typ, "gate" if k else "model")] += 1
        if k:
            f.write(i.line)
    f.write("\n".join(B) + "\n")
    f.writelines(tail)
    f.write(TAILMOD)
with open(out + ".class.tsv", "w") as f:     # cell -> class, for research/tools/gsplit/vcd_split.py
    for i in cells:
        k = ("kernel" if orig.get(i.name, "").startswith(KPFX) else "loop" if i.name in loops else
             "latch" if i.typ == "SLICE_LATX" else "ram/dsp" if i.typ.startswith(("RAMB", "DSP")) else "bflop" if i.name in BF else "launch" if i.name in L else
             "capture" if i.name in C else "timing" if i.name in PROM else "halfread" if i.name in HPROM else
             "edgeread" if i.name in EPROM else "halfdrive" if i.name in DPROM else "interior" if i.name in iset else
             "clock" if i.typ == "BUFGCTRL" else "ps7" if i.typ == "PS7_PS7" else "other")
        f.write("%s\t%s\t%s\n" % (i.name, k, i.typ))
with open(out + ".split.txt", "w") as f:
    f.write("kernel cells (bridge_i.udut.) %d, harness comb cells on a loop %d, latches %d\n" % (
        sum(1 for i in cells if orig.get(i.name, "").startswith(KPFX)), len(loops),
        sum(1 for i in cells if i.typ == "SLICE_LATX")))
    f.write("boundary: launch-cone comb %d, capture-cone comb %d (both %d), boundary flops %d\n" % (
        len(L), len(C), len(L & C), len(BF)))
    f.write("interior (cycle model): %s\n" % dict(collections.Counter(i.typ for i in interior)))
    f.write("interior timing (GSPLIT_PERIOD %d): %d flop pin(s) fail hold / setup -> %d cells kept at gate level (%s); %d pin(s) read an asynchronous source\n" % (
        PERIOD, len(sta_viol), len(PROM), dict(collections.Counter(byname[c].typ for c in PROM)), sta_async))
    for v in sorted(sta_viol, key=lambda x: min(x[2], x[3])):
        f.write("  TIMING %s %s pin %s: hold slack %d ps, setup slack %d ps\n" % (v[0], orig.get(v[0], "?"), v[1], v[2], v[3]))
    f.write("half-period read (PERIOD / 2 = %d ps): %d interior comb input(s) read a gate-level net settling at or after it -> %d cells kept at gate level (%s); %d input(s) read an asynchronous source%s\n" % (
        HALF, len(half_late), len(HPROM), dict(collections.Counter(byname[c].typ for c in HPROM)), len(asy_),
        " [GSPLIT_NEG=nohalf: NOT CHECKED]" if "nohalf" in NEG else ""))
    for c, p_, a_ in sorted(half_late, key=lambda x: -x[2])[:20]:
        f.write("  HALFREAD %s pin %s: latest arrival %d ps (half period %d)\n" % (c, p_, a_, HALF))
    f.write("edge read (PERIOD - TSU, PERIOD %d): %d interior flop input(s) read a gate-level net settling at or after it (or with no bench-clock time) -> %d cells kept at gate level (%s)%s\n" % (
        PERIOD, len(edge_late), len(EPROM), dict(collections.Counter(byname[c].typ for c in EPROM)),
        " [GSPLIT_NEG=noedge: NOT CHECKED]" if "noedge" in NEG else ""))
    for f_, p_, n_, a_, l_ in sorted(edge_late, key=lambda x: -x[3])[:20]:
        f.write("  EDGEREAD %s pin %s reads %s: latest arrival %s ps (limit %d)\n" % (f_, p_, n_, "async" if a_ == INF else a_, l_))
    f.write("half drive (a gate-level flop reads a net the model drives at PERIOD / 2): %d flop pin(s) differ from the whole netlist's timing -> %d cells kept at gate level (%s)%s\n" % (
        len(drive_late), len(DPROM), dict(collections.Counter(byname[c].typ for c in DPROM)),
        " [GSPLIT_NEG=nodrive: NOT CHECKED]" if "nodrive" in NEG else ""))
    for g_, p_, mc_, why_, lh_, ls_ in drive_late[:20]:
        f.write("  HALFDRIVE %s pin %s (via %s): %s (hold > %d, setup < %d)\n" % (g_, p_, ",".join(sorted(mc_)[:4]), why_, lh_, ls_))
    f.write("fixed point: %d pass(es) of the half-read / edge-read / half-drive checks\n" % passes)
    f.write("interior nets driven out of the model: %d (%d read by monitors); async-SR flops %d, their cone %d\n" % (
        len(need), len(mon_nets & need), len(asy), len(aorder)))
    f.write("comb cells evaluated again after the edge (outside readers cones) %d\n" % len(oorder))
    f.write("clock %s; outputs: flop Q at clock arrival + TCKQ (%d..%d ps; %d nets), comb at half the measured period (%d nets)\n" % (
        CLK, min(qdel.values()), dff_max, len(qneed), len(cneed)))
    for k, v in sorted(nk.items(), key=str):
        f.write("  %s %d\n" % (k, v))
    for b in sorted(BF):
        f.write("BF %s %s %s\n" % (b, byname[b].typ, orig.get(b, "?")))
    for b in sorted(L | C):
        f.write("%s %s %s %s\n" % ("LC" if b in L and b in C else "L" if b in L else "C", b, byname[b].typ, orig.get(b, "?")))
print(open(out + ".split.txt").read().split("BF ")[0])
