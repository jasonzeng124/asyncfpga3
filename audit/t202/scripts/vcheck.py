#!/usr/bin/env python3
"""T202 own check of bdc's emitted Verilog (not ptcheck): does the kernel netlist wire the ring as the Lean premises say?
Usage: vcheck.py KNOB_ON.v KNOB_OFF.v KERNEL [--mutate polarity|nojoin|cond|end|chain]
Reads only the kernel module bdc_<KERNEL>. Every check below is on nets/instances of the emitted Verilog."""
import re, sys

def body(path, kernel):
    t = open(path).read()
    m = re.search(r"^module bdc_%s\b.*?^endmodule" % re.escape(kernel), t, re.S | re.M)
    return m.group(0)

def parse(txt):
    txt = re.sub(r"//[^\n]*", "", txt)
    insts, assigns = {}, {}
    for st in txt.split(";"):
        st = st.strip()
        m = re.match(r"assign\s+([\w\[\]:]+)\s*=\s*(.+)$", st, re.S)
        if m:
            assigns[m.group(1).strip()] = m.group(2).strip(); continue
        m = re.match(r"(\w+)\s*(#\((?:[^()]|\([^()]*\))*\))?\s*(\w+)\s*\((.*)\)$", st, re.S)
        if not m or m.group(1) in ("module", "wire", "input", "output", "reg"):
            continue
        ports = {p: v.strip() for p, v in re.findall(r"\.(\w+)\(([^()]*)\)", m.group(4))}
        insts[m.group(3)] = (m.group(1), ports)
    return insts, assigns

def nets(expr):
    """a port expression -> list of nets, index 0 = bit 0 (concatenations are MSB first)"""
    e = expr.strip()
    if e.startswith("{"):
        return [x.strip() for x in e[1:-1].split(",")][::-1]
    return [e]

OUTS = {"bd_fork": ["req_out"], "bd_join": ["req"], "bd_steer": ["req0", "req1"], "bd_mux": ["z_req"],
        "bd_link": ["req_out"], "bd_pipe": ["req_out"]}
def outs_of(typ):
    if typ in OUTS: return OUTS[typ]
    if typ.startswith(("bdc_store", "bdc_load", "bdc_amerge")): return ["z_req"]
    return []

class G:
    def __init__(s, txt):
        s.insts, s.assigns = parse(txt)
        s.drv, s.rd = {}, {}
        for n, (typ, ports) in s.insts.items():
            for p, e in ports.items():
                if not p.endswith("req") and p not in ("req", "req0", "req1", "req_in", "req_out"):
                    continue
                for i, net in enumerate(nets(e)):
                    if p in outs_of(typ): s.drv[net] = (n, p, i)
                    else: s.rd.setdefault(net, []).append((n, p, i))
        for l, r in s.assigns.items():
            if l.endswith("_req") and re.fullmatch(r"\w+", r):
                s.drv[l] = ("=", r, 0); s.rd.setdefault(r, []).append(("=", l, 0))
    def typ(s, n): return s.insts[n][0] if n in s.insts else "none"
    def port(s, n, p): return s.insts[n][1].get(p) if n in s.insts else None
    def readers(s, net, thru_buf=True):
        """the instances reading this req net, looking through assigns and bd_link/bd_pipe buffers"""
        res = []
        for (n, p, i) in s.rd.get(net, []):
            if n == "=": res += s.readers(p, thru_buf)
            elif thru_buf and s.typ(n) in ("bd_link", "bd_pipe"): res += s.readers(s.port(n, "req_out"), thru_buf)
            else: res.append((n, p, i))
        return res
    def source(s, net):
        """the driver of a req net, looking back through assigns and buffers"""
        d = s.drv.get(net)
        while d and (d[0] == "=" or s.typ(d[0]) in ("bd_link", "bd_pipe")):
            net = d[1] if d[0] == "=" else s.port(d[0], "req_in")
            d = s.drv.get(net)
        return (d or ("?undriven", None, 0)), net
    def data_src(s, expr):
        """the data net a data expression comes from, looking back through assigns and bd_link/bd_pipe data"""
        strip = lambda x: re.sub(r"\[\d+(:\d+)?\]$", "", x.strip())
        bufd = {strip(p["data_out"]): strip(p["data_in"]) for n, (t, p) in s.insts.items()
                if t in ("bd_link", "bd_pipe") and p.get("data_out")}
        e, seen = strip(expr), 0
        while (e in s.assigns or e in bufd) and seen < 30:
            e = strip(s.assigns[e]) if e in s.assigns else bufd[e]; seen += 1
        return e

def check(on, off, kernel, mutate=None):
    g, g0 = G(body(on, kernel)), G(body(off, kernel))
    if mutate:
        apply_mut(g, mutate)
    rep, ok = [], True
    def need(c, msg):
        nonlocal ok
        rep.append(("ok  " if c else "FAIL") + " " + msg); ok = ok and c
        return c
    stores = [n for n, (t, _) in g.insts.items() if t.startswith("bdc_store")]
    loads = [n for n, (t, _) in g.insts.items() if t.startswith("bdc_load")]
    rep.append(f"stores {stores}, loads {loads}")
    J = None
    for st in stores:
        comp = g.port(st, "z_req")
        r = g.readers(comp)
        if not need(len(r) == 1 and g.typ(r[0][0]) == "bd_join",
                    f"[joinS] completion {comp} of {st} has exactly one reader, a bd_join: {r}"):
            return ok, rep
        J = J or r[0][0]
        need(r[0][0] == J, f"[joinS] all completions go into one join {J}")
    jin = nets(g.port(J, "req_in"))
    rep.append(f"     ring join {J} reads {jin}")
    # the ring join's output: read by exactly one steer's input join
    r = g.readers(g.port(J, "req"))
    if not need(len(r) == 1 and g.typ(r[0][0]) == "bd_join", f"[steer] ring join output has one reader, a join: {r}"):
        return ok, rep
    SJ = r[0][0]
    RS = [n for n, (t, p) in g.insts.items() if t == "bd_steer" and p.get("req") == g.port(SJ, "req")]
    if not need(len(RS) == 1, f"[steer] {SJ} feeds one bd_steer: {RS}"):
        return ok, rep
    RS = RS[0]
    sj_in = nets(g.port(SJ, "req_in"))
    cond_req = [x for x in sj_in if x != g.port(J, "req") and g.source(x)[1] != g.port(J, "req")]
    need(len(sj_in) == 2 and len(cond_req) == 1, f"[steer] ring steer {RS} = cond_br(cond, ring join): inputs {sj_in}")
    # tap: the steer's condition is a fork output; the fork's other output is T's condition
    (fk, fp, fi), _ = g.source(cond_req[0])
    need(g.typ(fk) == "bd_fork" and len(nets(g.port(fk, "req_out"))) == 2,
         f"[tapS] ring steer's condition {cond_req[0]} is output {fi} of 2-way fork {fk}")
    C = g.port(fk, "req")
    other = nets(g.port(fk, "req_out"))[1 - fi]
    tr = g.readers(other)
    TJ = tr[0][0] if len(tr) == 1 else None
    T = [n for n, (t, p) in g.insts.items() if t == "bd_steer" and TJ and p.get("req") == g.port(TJ, "req")]
    if not need(len(T) == 1 and T[0] != RS, f"[tapT] fork {fk}'s other output {other} is the condition of one other cond_br: {T}"):
        return ok, rep
    T = T[0]
    dS, dT, dC = g.data_src(g.port(RS, "s")), g.data_src(g.port(T, "s")), g.data_src(C.replace("_req", "_data"))
    need(dS == dT == dC, f"[tapS/tapT] steer s data <- {dS}; T s data <- {dT}; fork input data {dC}")
    # T's original condition in the knob-off netlist is the same channel C
    T0 = g0.insts.get(T)
    if T0:
        t0j = [n for n, (t, p) in g0.insts.items() if t == "bd_join" and p.get("req") == T0[1].get("req")]
        t0in = nets(g0.port(t0j[0], "req_in")) if t0j else []
        need(C in t0in, f"[tapT] knob off, T={T} read condition {C} directly: T's join inputs {t0in}")
    # polarity: which output of T is its back edge (reaches T again); the ring steer's exit must be the same port
    def reach_T(net, lim=12):
        frontier, seen = [net], set()
        for _ in range(lim):
            nxt = []
            for x in frontier:
                for (n, p, i) in g.readers(x, True):
                    if n in (T, TJ): return True
                    if n in seen: continue
                    seen.add(n)
                    for op in outs_of(g.typ(n)):
                        nxt += nets(g.port(n, op)) if g.port(n, op) else []
            frontier = nxt
        return False
    back = [p for p in ("req0", "req1") if reach_T(g.port(T, p))]
    if not need(len(back) == 1, f"[xb] exactly one output of T={T} loops back to T: {back}"):
        return ok, rep
    xport = "req1" if back[0] == "req0" else "req0"
    x, cexit, cback = g.port(T, xport), g.port(RS, xport), g.port(RS, back[0])
    rep.append(f"     T={T}: back={back[0]}, exit x={x} ({xport}); ring steer exit = {cexit}, back = {cback}")
    # the ring steer's back output goes (through the back-edge buffer) to a mux that feeds the ring join
    rb = g.readers(cback)
    need(len(rb) == 1 and g.typ(rb[0][0]) == "bd_mux" and g.port(rb[0][0], "z_req") in jin,
         f"[polarity] ring steer's {back[0]} (T's back polarity) returns to the ring's mux {rb} feeding {J}")
    # exit side
    U = [n for n, (t, p) in g.insts.items() if t == "bd_join" and "n_memEnd_req" == p.get("req")]
    U0 = [n for n, (t, p) in g0.insts.items() if t == "bd_join" and "n_memEnd_req" == p.get("req")]
    if not need(len(U) == 1 and len(U0) == 1, f"[memJ] memEnd is a bd_join's output: {U} (knob off {U0})"):
        return ok, rep
    uin, uin0 = nets(g.port(U[0], "req_in")), nets(g0.port(U0[0], "req_in"))
    started = [n for n in uin if "started" in n]
    ctrlend0 = [n for n in uin0 if "started" not in n]
    need(len(uin) == 2 and len(started) == 1 and len(ctrlend0) == 1,
         f"[memJ] memEnd = join({uin}); knob off memEnd = join({uin0})")
    ce1 = [n for n in uin if "started" not in n][0]
    (E, _, _), _ = g.source(ce1)
    ein = nets(g.port(E, "req_in")) if g.typ(E) == "bd_join" else []
    need(g.typ(E) == "bd_join" and len(ein) == 2 and ctrlend0[0] in ein,
         f"[endJ] ctrlEnd' = {E} = join({ein}) contains the knob-off ctrlEnd {ctrlend0[0]}")
    fin = [n for n in ein if n != ctrlend0[0]][0]
    (F, Fp, _), _ = g.source(fin)
    if F == RS:
        need(Fp == xport, f"[ExitD] ctrlEnd' reads the ring steer's exit {cexit} directly (port {Fp})")
        shape = "ExitD"
    else:
        shape = "ExitM"
        need(g.typ(F) == "bd_mux", f"[ExitM] c_fin is a bd_mux {F}")
        mx_in = {"x_req": 0, "y_req": 1}
        pos = [mx_in[p] for p in mx_in if g.source(g.port(F, p))[0][0] == RS and g.source(g.port(F, p))[0][1] == xport]
        need(len(pos) == 1, f"[zx] the ring's exit is mux {F}'s input {pos}")
        # M: the merge that reads x; x's position among M's operands; the mux's select is a fork copy of M's index
        mr = g.readers(x)
        M = mr[0][0] if len(mr) == 1 else None
        need(M and g.typ(M).startswith("bdc_amerge") and mr[0][1] == f"in{pos[0]}_req",
             f"[zx] T's exit x={x} is operand {mr[0][1] if mr else None} of merge {M} (mux position {pos})")
        (sk, sp, si), _ = g.source(g.port(F, "ctl_req"))
        idx_data = g.data_src(g.port(F, "s"))
        midx = g.data_src(g.port(M, "index"))
        (mf, _, _), _ = g.source(g.port(sk, "req")) if g.typ(sk) == "bd_fork" else ((None, 0, 0), 0)
        need(mf is not None and g.typ(mf) == "bd_fork" and g.port(mf, "req") == g.port(M, "z_req"),
             f"[tapI] the select fork {sk} reads a copy of M's own firing stream (fork {mf} of {M}.z_req)")
        need(g.typ(sk) == "bd_fork" and idx_data == midx,
             f"[tapI] mux select is fork {sk}'s output carrying M's index data ({idx_data} == {midx})")
    # out_after_stores: every data result port is driven through a join that reads memEnd
    outs = [l for l in g.assigns if re.fullmatch(r"out\d+_data", l)]
    for o in outs:
        rq = o.replace("_data", "_req")
        (ef, _, _), _ = g.source(rq)
        (ej, _, _), _ = g.source(g.port(ef, "req")) if g.typ(ef) == "bd_fork" else ((ef, 0, 0), 0)
        need(g.typ(ej) == "bd_join" and "n_memEnd_req" in nets(g.port(ej, "req_in")),
             f"[out_after_stores] {rq} <- fork {ef} <- join {ej} reading n_memEnd")
    # in-place chain: the store station's program-order token is the load's completion
    for st in stores:
        c = g.port(st, "c_req")
        if c is None: continue
        (fz, fzp, fzi), _ = g.source(c)
        lz = g.port(fz, "req") if g.typ(fz) == "bd_fork" else None
        ld = [l for l in loads if g.port(l, "z_req") == lz]
        bufs = []
        d = g.drv.get(c)
        while d and d[0] != "=" and g.typ(d[0]) in ("bd_link", "bd_pipe"):
            bufs.append(d[0]); d = g.drv.get(g.port(d[0], "req_in"))
        need(len(ld) == 1, f"[chain] {st}.c_req={c} <- buffers {bufs} <- fork {fz} output {fzi} <- load {ld} z_req {lz}")
    return ok, rep, shape

def apply_mut(g, kind):
    ins = g.insts
    st = [n for n in ins if ins[n][0] == "bd_steer" and n.startswith("uslt_steer")][0]
    if kind == "polarity":
        p = ins[st][1]; p["req0"], p["req1"] = p["req1"], p["req0"]
    elif kind == "nojoin":
        J = [n for n in ins if n.startswith("uslt_join")][0]
        ins[J][1]["req_in"] = re.sub(r"n_addressResult\w*_stdone_req", "n_cut_req", ins[J][1]["req_in"])
    elif kind == "cond":   # the steer reads the loop merge's index copy instead of T's test
        jn = st + "_j"
        ins[jn][1]["req_in"] = re.sub(r"n_slt_cond_\w+__1_req", "n_slt_idx_mem_controller1__1_req", ins[jn][1]["req_in"])
        ins[st][1]["s"] = "n_slt_idx_mem_controller1__1_data[0]"
    elif kind == "end":
        E = [n for n in ins if n.startswith("uslt_end")][0]
        ins[E][1]["req_in"] = re.sub(r"n_slt_(steer|muxm)_\w+_req", "n_cut_req", ins[E][1]["req_in"])
    elif kind == "chain":
        s = [n for n in ins if ins[n][0].startswith("bdc_store")][0]
        ins[s][1]["c_req"] = "n_cut_req"
    g.__init__.__func__  # rebuild driver/reader maps from the mutated instances
    G.rebuild(g)

def _rebuild(s):
    s.drv, s.rd = {}, {}
    for n, (typ, ports) in s.insts.items():
        for p, e in ports.items():
            if not p.endswith("req") and p not in ("req", "req0", "req1", "req_in", "req_out"):
                continue
            for i, net in enumerate(nets(e)):
                if p in outs_of(typ): s.drv[net] = (n, p, i)
                else: s.rd.setdefault(net, []).append((n, p, i))
    for l, r in s.assigns.items():
        if l.endswith("_req") and re.fullmatch(r"\w+", r):
            s.drv[l] = ("=", r, 0); s.rd.setdefault(r, []).append(("=", l, 0))
G.rebuild = _rebuild

if __name__ == "__main__":
    a = sys.argv[1:]
    mut = None
    if "--mutate" in a:
        i = a.index("--mutate"); mut = a[i + 1]; del a[i:i + 2]
    try:
        res = check(a[0], a[1], a[2], mut)
    except Exception as e:
        print(f"{a[2]}{' mutate=' + mut if mut else ''}: FAIL (checker could not follow the netlist: {type(e).__name__}: {e})")
        sys.exit(1)
    ok, rep = res[0], res[1]
    for l in rep: print("  " + l)
    print(f"{a[2]}{' mutate=' + mut if mut else ''}: {'PATTERN ' + res[2] if ok and len(res) > 2 else 'FAIL'}")
    sys.exit(0 if ok and len(res) > 2 else 1)
