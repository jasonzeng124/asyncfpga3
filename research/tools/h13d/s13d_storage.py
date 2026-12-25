#!/usr/bin/env python3
"""s13d_storage.py GRAPHDIR SIZES_VH [--farm-search FILE] [--json OUT] -- helper h13d (PROGRAM 13 d, first step): what
storage buys a routed timed event graph (eventgraph.py's nodes / arcs / kernel.v), and what binds after it.
Library use of research/tools/eventgraph/{whatif,search}.py (memo-key files: read, never edited; set EG=<dir>).

Rows (each: period, edits, knobs, the critical cycle after them by instance and cell type, where it changes polarity):
  base       the graph as routed (its period equals the measured one: eventgraph.py's own CHECK)
  flow       search.py exactly as auto_size.sh's search phase runs it (--all-sites --buildable-only --wire 1000,
             greedy single edits, stop under 300 ps); on an it-0 route it must reproduce the farm's auto/search.txt
             (--farm-search: base and chosen period equal to the ps, same edit list) -- a check that can fail
  pair_b1000 greedy, buildable edits only, --wire 1000, and when no single edit gains 300 ps the best PAIR of edits
             (pairs among the edits that move the critical cycle x every modelled edit)
  pair_b0    the same at --wire 0 (the graph's own charge for a new stage: optimistic by ~1-3 ns per stage)
  pair_all0  the same, all sites (NEEDS-BDC: storage bdc cannot emit today, e.g. a mux / steer / fused-cell output), wire 0
  fifo_all0  pair_all0, then bound(): rounds of (greedy single / pair edits at 100 ps steps, FIFO slots behind any stage
             or link on the binding cycle at 100 ps steps) until a round gains < 100 ps: the storage bound of the graph
  split_b1000 / split_all0  the recurrence split (NEW emission, not a knob): every fused cell on the worst rising-only
             cycle with off-cycle inputs keeps its ring-dependent elements (ring_keep: 24 per add, 64 per multiply that
             reads the loop-carried value) and the rest moves in front of a new latch on each off-ring input (unfuse);
             then the buildable storage row (wire 1000) / the storage bound (all sites, wire 0, FIFO slots)
  sat_all0   storage saturated: a stage on every candidate channel at once (wire 0): what binds when storage is not
             the limit (local handshake cycles and the rings' own passes); storage is not free
Per row also: the rising-only floor (worst cycle with no polarity change) and the two-phase bound (every fall 0).
Iterations in flight: L_iter / P, L_iter = the longest rising path of one iteration, from the loop header (control
merge outputs) through the body back to the loop-carried mux / merge inputs (arcs into muxes / merges cut).
"""
import sys, os, re, json, itertools, collections
EG = os.environ.get("EG", "/tmp/bot/tmp/wt_s13d/research/tools/eventgraph")
sys.path.insert(0, EG)
sys.argv_saved = list(sys.argv)
import whatif  # noqa: E402
from whatif import G, polarity_floor  # noqa: E402

MIN_GAIN = 300


def load_search(argv):
    """import search.py with its module-level flags set as argv says (it reads sys.argv at import)"""
    old = sys.argv
    sys.argv = ["search.py"] + argv
    if "search" in sys.modules: del sys.modules["search"]
    import search  # noqa
    sys.argv = old
    return search


def cands_of(search, g, sizes, argv):
    """search.all_candidates reads --buildable-only from sys.argv at call time"""
    old = sys.argv; sys.argv = ["search.py"] + argv
    try:
        return search.all_candidates(g, sizes)
    finally:
        sys.argv = old


def cell_type(g, inst):
    vl = g.verilog()
    if inst in vl: return vl[inst][0]
    if inst.startswith("S["): return "NEWSTAGE"
    return "?"


def describe(g, cyc):
    by, flips = g.describe(cyc)
    rows = []
    for k, (r, f) in by.items():
        rows.append((k, cell_type(g, k), r, f))
    fl = []
    for i in cyc:
        a = g.arcs[i]; u, v = g.nodes[a["u"]], g.nodes[a["v"]]
        if u["edge"] != v["edge"]:
            fl.append("%s(%s)%s->%s(%s)%s" % (u["inst"], cell_type(g, u["inst"]), u["edge"], v["inst"], cell_type(g, v["inst"]), v["edge"]))
    tok = sum(g.arcs[i]["o"] for i in cyc)
    return rows, fl, tok


def classify(g, rows, fl):
    """what the cycle is: 'ring' (no polarity change: a ring's own rising / falling pass), 'port' (a memory port's
    lines on it), else 'handshake' (polarity changes: a stage waits for the return to zero of a neighbour)"""
    types = [t for _, t, _, _ in rows]
    port = any(t.startswith("bdc_memport") or t.startswith("bdc_load") or t.startswith("bdc_store") for t in types)
    if not fl: return "ring" + ("+port" if port else "")
    return ("port-" if port else "") + "handshake"


def node_ids(g, pred):
    return [n["id"] for n in g.nodes if pred(n)]


def l_iter(g):
    """longest rising-only path of one iteration (ps): from the output of a loop-header mux / merge (an R node of a
    bd_mux / bdc_amerge instance) forward through the body to the next mux / merge it enters (the path ends there:
    it cannot go round a ring).  Returns (ps, instance where it ends)."""
    vl = g.verilog()
    cut = {i for i, (t, p, ports) in vl.items() if t.startswith("bdc_amerge") or t == "bd_mux"}
    succ = collections.defaultdict(list)
    for a in g.arcs:
        if g.nodes[a["u"]]["edge"] == "R" and g.nodes[a["v"]]["edge"] == "R":
            succ[a["u"]].append((a["v"], a["w"]))
    starts = [n["id"] for n in g.nodes if n["edge"] == "R" and n["inst"] in cut]
    memo, onstack = {}, set()
    sys.setrecursionlimit(100000)

    def lp(u, home):
        if (u, home) in memo: return memo[(u, home)]
        onstack.add(u)
        b = (0, u)
        for v, w in succ[u]:
            iv = g.nodes[v]["inst"]
            if iv in cut and iv != home:
                c = (w, v)                      # entered the next mux / merge: the iteration's path ends
            elif v in onstack or iv == home and g.nodes[u]["inst"] != home:
                continue                        # back into the start's own mux, or a cycle not through any mux
            else:
                x = lp(v, home); c = (w + x[0], x[1])
            if c[0] > b[0]: b = c
        onstack.discard(u)
        memo[(u, home)] = b
        return b
    best = (0, None)
    for s0 in starts:
        x = lp(s0, g.nodes[s0]["inst"])
        if x[0] > best[0]: best = (x[0], g.nodes[x[1]]["inst"])
    return best if best[1] else (None, None)


_orig_insert = G._insert


def _rec_insert(self, rn, an, F, B, sdelay, dack, fastrise, tag):
    """G._insert, recording per inserted stage the consumer instances its request arcs go to (deepen needs them)"""
    cons = {self.nodes[self.arcs[i]["v"]]["inst"] for i in F}
    out = _orig_insert(self, rn, an, F, B, sdelay, dack, fastrise, tag)
    self.stage_cons = dict(getattr(self, "stage_cons", {})); self.stage_cons[tag] = cons
    return out


G._insert = _rec_insert


def deepen(g, tag, sdelay=1, dack=1, fastrise=True):
    """one more stage behind an inserted stage S (tag 'S[<req>]'): a FIFO slot on the same channel"""
    S = {n["edge"]: n["id"] for n in g.nodes if n.get("name") == tag + ".c"}
    if set(S) != {"R", "F"}: raise ValueError("deepen: %s not found" % tag)
    into = [a for a in g.arcs if a["v"] in S.values() and a.get("kind") == "edit"]
    # the ack side's arcs into S are the ones whose source is not S's producer request (S's R <- producer R, same edge)
    an = {}
    for a in into:
        u = g.nodes[a["u"]]
        if u["edge"] != g.nodes[a["v"]]["edge"]: an[u["edge"]] = a["u"]
    if set(an) != {"R", "F"}: raise ValueError("deepen: %s ack nodes %s" % (tag, an))
    cons = g.stage_cons[tag]
    F = [i for i, a in enumerate(g.arcs) if a["u"] in S.values() and g.nodes[a["v"]]["inst"] in cons]
    B = [i for i, a in enumerate(g.arcs) if a["u"] in an.values() and a["v"] in S.values()]
    if not F or not B: raise ValueError("deepen: %s F %d B %d" % (tag, len(F), len(B)))
    base = re.sub(r"(\+\d+)+$", "", tag)
    k = sum(1 for n in g.nodes if re.match(re.escape(base) + r"\+\d+\.c$", n.get("name", ""))) // 2 + 1
    return g._insert(S, an, F, B, sdelay, dack, fastrise, "%s+%d" % (base, k))


FIFO_GAIN = 100


def fifo_greedy(g, maxdepth=8, log=None):
    """FIFO slots, greedily, on the current critical cycle while a step gains FIFO_GAIN ps (100: this row is a bound, what
    storage could reach, not a build list): one more stage behind an inserted stage (deepen), or a first extra stage on
    an existing link of the cycle (BDC_LINK_DEPTHS +1, priced with a 1-element stage line)"""
    cur, cyc = g.period(); depth = collections.Counter()
    while True:
        cands = []
        vl = g.verilog()
        for i in cyc:
            for x in (g.arcs[i]["u"], g.arcs[i]["v"]):
                nm = g.nodes[x].get("name", ""); inst = g.nodes[x]["inst"]
                if nm.startswith("S[") and nm.endswith(".c"):
                    t = re.sub(r"\+\d+$", "", nm[:-2])
                    if ("deepen", t) not in cands: cands.append(("deepen", t))
                elif inst in vl and vl[inst][0] in ("bd_link", "bd_pipe") and not inst.endswith("_folink"):
                    p = vl[inst][2]
                    if p.get("req_in") and p.get("ack_in"):
                        t = "S[%s]" % p["req_in"][0]
                        if ("deepen", t) not in cands and ("depth", inst) not in cands and depth[t] == 0 and \
                                not any(n.get("name") == t + ".c" for n in g.nodes):
                            cands.append(("depth", inst))
        best = None
        for kind, t in cands:
            try:
                g2 = g.copy()
                if kind == "deepen":
                    if depth[t] + 2 > maxdepth: continue
                    last = t if depth[t] == 0 else "%s+%d" % (t, depth[t])
                    deepen(g2, last); tag = t
                else:
                    p = vl[t][2]
                    g2.stage(p["req_in"][0], p["ack_in"][0], 1, 0); tag = "S[%s]" % p["req_in"][0]
                l2, c2 = g2.period()
            except (ValueError, KeyError, IndexError):
                continue
            if best is None or l2 < best[0]: best = (l2, kind, t, tag, g2, c2)
        if best is None or cur - best[0] < FIFO_GAIN:
            break
        cur, kind, t, tag, g, cyc = best
        if kind == "deepen": depth[tag] += 1
        else: depth[tag] = 0; depth["link:" + t] += 1
        if log is not None: log.append("fifo: %s %s -> %.0f" % (kind, t, cur))
    return g, {k: v for k, v in depth.items() if v}


def bound(s, g, sizes, argv, log, rounds=3):
    """storage until it stops paying: rounds of (greedy single / pair edits on the current graph, then FIFO slots)"""
    eds = []; cur = g.period()[0]
    for r in range(rounds):
        cands = cands_of(s, g, sizes, argv)
        ch, p = greedy(s, g, cands, pairs=True, log=log, min_gain=FIFO_GAIN)   # a bound: 100 ps steps, as the FIFO slots
        g = apply_all(s, g, ch); eds += ch
        g, dep = fifo_greedy(g, log=log); eds += ["fifo:%s=%d" % kv for kv in dep.items()]
        new = g.period()[0]
        log.append("round %d -> %.0f" % (r + 1, new))
        if cur - new < FIFO_GAIN: break
        cur = new
    return g, eds


ADD_ELEMS = 24    # one 32-bit add's share of a fused line: share_test_2 x2 s1's acc region (4 serial adds) is 96 elements


def fused_on_ring(g):
    """the fused compute cell on the worst rising-only cycle (the recurrence's own pass) that has inputs OFF that cycle:
    [(inst, ring input port, [off-ring input ports], line elements)] -- the shape the sink-class split keeps together
    (bdc/emit.py: a member read by a C member joins its read component), e.g. dot2's s + a*b"""
    lam, arcs = polarity_floor(g)["R"]
    on = {g.nodes[a["u"]]["inst"] for a in arcs} | {g.nodes[a["v"]]["inst"] for a in arcs}
    out = []
    vl = g.verilog()
    for inst in on:
        if inst not in vl or not vl[inst][0].startswith("bdc_fused_"): continue
        t, par, ports = vl[inst]
        ins = sorted(k[:-4] for k in ports if re.match(r"e\d+_req$", k))
        if len(ins) < 2: continue
        ring_nets = set()
        for x in arcs:
            u, v = g.nodes[x["u"]], g.nodes[x["v"]]
            if v["inst"] == inst and u["inst"] != inst:
                ring_nets.add(u["name"].replace("bridge_i.udut.", ""))
        al = g.aliases()
        ring, off = [], []
        for e in ins:
            net = ports[e + "_req"][0]
            names = {net} | set(al.get(net, ()))
            (ring if names & ring_nets else off).append((e, net))
        m = re.search(r"\.DELAY\((\d+)\)", par) or re.search(r"DELAY\s*=\s*(\d+)", par)
        n_el = int(m.group(1)) if m else None
        if n_el is None:
            src = open(g.dir + "/kernel.v").read()
            mm = re.search(r"module %s #\(parameter DELAY = (\d+)\)" % t, src)
            n_el = int(mm.group(1)) if mm else None
        # worth a split only when the members off the ring cost at least one add's line (a multiply, an add chain)
        if ring and off and n_el and n_el - min(n_el, ring_keep(g, inst, ring)) >= ADD_ELEMS:
            out.append((inst, ring, off, n_el))
    return out


MUL_ELEMS = 64    # dot2 s1's uaddi0 (s + a*b) is 88 elements: 88 - one add


def ring_keep(g, inst, ring):
    """elements the recurrence keeps after the split: the ops of the fused cell's datapath that read (directly or through
    other members) a ring input, priced ADD_ELEMS per add / sub, MUL_ELEMS per multiply, 0 for casts, shifts by a
    constant, logic (the cell's Verilog in kernel.v)"""
    t = g.verilog()[inst][0]
    src = open(g.dir + "/kernel.v").read()
    m = re.search(r"module %s\b.*?endmodule" % re.escape(t), src, re.S)
    if not m: return ADD_ELEMS
    body = m.group(0)
    dep = {e + "_data" for e, _ in ring}
    asg = re.findall(r"wire\s*(?:\[[^\]]*\])?\s*(w_\w+)\s*=\s*([^;]*);", body) + \
          [("z_data", x) for x in re.findall(r"assign\s+z_data\s*=\s*([^;]*);", body)]
    changed = True
    while changed:
        changed = False
        for w, ex in asg:
            if w not in dep and any(re.search(r"\b%s\b" % re.escape(d), ex) for d in dep):
                dep.add(w); changed = True
    adds = muls = 0
    for w, ex in asg:
        if w in dep and w != "z_data":
            adds += len(re.findall(r"(?<![<>])[+-](?![<>])", ex)); muls += ex.count("*")
    return ADD_ELEMS * adds + MUL_ELEMS * muls or ADD_ELEMS


def unfuse(g, inst, off, n_el, keep=ADD_ELEMS):
    """the recurrence split of one fused cell: its matched line keeps `keep` of its n_el elements (the ops that read the
    loop-carried input), and each off-ring input gets a stage whose forward line is the other n_el - keep elements (the
    ops that read only off-ring values, their own region + link).  Chain arcs of inst scaled by keep / n_el (both
    edges); new stages priced as whatif prices any stage (median element)."""
    f = min(1.0, keep / float(n_el))
    # the cell's rising weight on the recurrence's own pass (the worst rising-only cycle): its line, as routed
    chain_rise = sum(a["w"] for a in polarity_floor(g)["R"][1] if g.nodes[a["v"]]["inst"] == inst
                     and whatif.CHAIN.search(g.nodes[a["v"]].get("cell", "")))
    m_delay = int(round((1 - f) * chain_rise))      # the moved ops' share of the cell's own measured line
    for a in g.arcs:
        v = g.nodes[a["v"]]
        if v["inst"] == inst and whatif.CHAIN.search(v.get("cell", "")):
            a["w"] = int(round(a["w"] * f))
    eR, eF = g.elem()
    for e, net in off:
        ack = net[:-4] + "_ack"
        g.stage(net, ack, 1, 1, True)
        # the off-ring ops' own region sits IN FRONT of the new latch: its line rises in n_el - keep elements and falls
        # fast (a compute cell's bd_delay_gated: the fused line's own fall is ~1 element), on the request into the latch
        tag = "S[%s]" % net
        sR = [n["id"] for n in g.nodes if n.get("name") == tag + ".c" and n["edge"] == "R"][0]
        for a in g.arcs:
            if a["v"] == sR and a.get("kind") == "edit" and g.nodes[a["u"]]["edge"] == "R":
                a["w"] += m_delay
    return g


def category(inst, t):
    if "uztok" in inst or "tok" in inst.split("_")[-1]: return "memorder"
    if t.startswith("bdc_memport"): return "memport"
    if t.startswith("bdc_load") or t.startswith("bdc_store"): return "loadstore"
    if t.startswith("bdc_fused") or t.startswith("bdc_div") or t.startswith("bdc_mul"): return "compute"
    if t in ("bd_mux",) or t.startswith("bdc_amerge") or t.startswith("bdc_muxn"): return "muxmerge"
    if t in ("bd_fork", "bd_join", "bd_steer", "bd_snk", "bd_src"): return "forkjoinsteer"
    if t in ("bd_link", "bd_pipe"): return "link"
    if t == "NEWSTAGE": return "newstage"
    return "other"


def composition(rows):
    c = collections.OrderedDict()
    for k, t, r, f in rows:
        x = category(k, t); c[x] = c.get(x, 0) + r + f
    return c


def row(g, name, eds, knobs, base_P):
    lam, cyc = g.period()
    rows, fl, tok = describe(g, cyc)
    fr = polarity_floor(g)["R"][0]
    tp = g.copy().nofall().period()[0]
    L, end = l_iter(g)
    return dict(row=name, period=lam, gain=base_P / lam, edits=eds, knobs=knobs, cycle=[list(r) for r in rows],
                comp=composition(rows),
                flips=fl, tokens=tok, cls=classify(g, rows, fl), floorR=fr, twophase=tp, L_iter=L, L_end=end,
                fu=(L / lam if L else None))


def apply_all(search, base, eds):
    g = base.copy()
    for e in sorted(eds, key=lambda e: e.startswith("fastfall")):
        search.apply(g, e)
    return g


def greedy(search, base, cands, pairs=True, steps=8, log=None, min_gain=None):
    min_gain = MIN_GAIN if min_gain is None else min_gain
    chosen = []
    cur, cyc0 = base.period()
    for step in range(steps):
        res = []
        for c in cands:
            if c in chosen: continue
            try:
                g2 = apply_all(search, base, chosen + [c]); lam, cyc = g2.period()
            except (ValueError, KeyError, IndexError):
                continue
            res.append((lam, c, frozenset((g2.arcs[i]["u"], g2.arcs[i]["v"]) for i in cyc)))
        if not res: break
        res.sort(key=lambda r: r[0])
        if cur - res[0][0] >= min_gain:
            chosen.append(res[0][1]); cur = res[0][0]
            if log is not None: log.append("step %d single %s -> %.0f" % (step + 1, res[0][1], cur))
            continue
        if not pairs: break
        # pairs: edits that move the critical cycle (another cycle binds within 300 ps) x every modelled edit
        g0 = apply_all(search, base, chosen); l0, c0 = g0.period()
        key0 = frozenset((g0.arcs[i]["u"], g0.arcs[i]["v"]) for i in c0)
        # not capped: a cap on the best singles (tried 23:30Z: 10 movers x 25) lost share_test_2 s2's pair_b0 pair, whose
        # partner ties with every other single (no single gains) -- capchk/ in the run tree
        movers = [c for lam, c, key in res if key != key0]
        modelled = [c for lam, c, key in res]
        bestp = None
        for a in movers:
            for b in modelled:
                if b == a or (bestp and False): continue
                try:
                    g2 = apply_all(search, base, chosen + [a, b]); lam, _ = g2.period()
                except (ValueError, KeyError, IndexError):
                    continue
                if bestp is None or lam < bestp[0]: bestp = (lam, a, b)
        if bestp is None or cur - bestp[0] < min_gain:
            if log is not None: log.append("step %d stop: best single %.0f, best pair %s (movers %d, modelled %d)" % (
                step + 1, res[0][0], "%.0f" % bestp[0] if bestp else "-", len(movers), len(modelled)))
            break
        chosen += [bestp[1], bestp[2]]; cur = bestp[0]
        if log is not None: log.append("step %d pair %s + %s -> %.0f" % (step + 1, bestp[1], bestp[2], cur))
    return chosen, cur


def main():
    a = sys.argv[1:]
    d, sizes = a[0], a[1]
    farm = a[a.index("--farm-search") + 1] if "--farm-search" in a else None
    jout = a[a.index("--json") + 1] if "--json" in a else None
    out = dict(graph=d)
    chk = open(d + "/check.txt").read()
    out["check_pass"] = ("CHECK period equal: PASS" in chk)
    m = re.search(r"period P = (\d+)", chk); out["P_meas"] = int(m.group(1))

    # flow row: search.py's own main logic (as auto_size.sh calls it), captured
    s_flow = load_search(["--all-sites", "--buildable-only", "--wire", "1000"])
    gF = G(d); gF.use_aliases = True; gF.stage_wire = 1000
    base_P = gF.period()[0]
    out["P_graph"] = base_P
    cands = cands_of(s_flow, gF, sizes, ["--all-sites", "--buildable-only", "--wire", "1000"])
    out["n_cands_buildable"] = len(cands)
    log = []
    ch, cur = greedy(s_flow, gF, cands, pairs=False, log=log)
    out["rows"] = [row(G_with(d, 0), "base", [], [], base_P)]
    gx = apply_all(s_flow, gF, ch)
    out["rows"].append(row(gx, "flow", ch, s_flow.to_env(gF, ch), base_P)); out["rows"][-1]["log"] = log
    if farm and os.path.exists(farm):
        ft = open(farm).read()
        fb = int(re.search(r"^base (\d+) ps", ft, re.M).group(1))
        mc = re.search(r"^chosen: (.*) -> (\d+) ps", ft, re.M)
        fe = [] if mc.group(1).strip() == "-" else mc.group(1).split()
        out["farm_check"] = dict(farm_base=fb, farm_chosen=fe, farm_period=int(mc.group(2)),
                                 ok=(fb == round(base_P) and fe == ch and int(mc.group(2)) == round(cur)))
    # pair rows
    for name, argv, wire in (("pair_b1000", ["--all-sites", "--buildable-only", "--wire", "1000"], 1000),
                             ("pair_b0", ["--all-sites", "--buildable-only", "--wire", "0"], 0),
                             ("pair_all0", ["--all-sites", "--wire", "0"], 0)):
        s = load_search(argv)
        g = G(d); g.use_aliases = True; g.stage_wire = wire
        cands = cands_of(s, g, sizes, argv)
        log = []
        ch, cur = greedy(s, g, cands, pairs=True, log=log)
        r = row(apply_all(s, g, ch), name, ch, s.to_env(g, ch), base_P); r["log"] = log; r["n_cands"] = len(cands)
        out["rows"].append(r)
        if name == "pair_all0":
            flog = []
            gf, eds = bound(s, apply_all(s, g, ch), sizes, argv, flog)
            r2 = row(gf, "fifo_all0", ch + eds, s.to_env(g, ch), base_P)
            r2["log"] = flog; out["rows"].append(r2)
    # the recurrence split (an emission change, NEEDS-BDC: bdc/emit.py's sink-class split keeps a C member's readers in its
    # region) of every fused cell on the recurrence's own pass, then storage: buildable knobs at wire 1000, and the bound
    # (all sites, wire 0, FIFO slots)
    g0 = G(d); g0.use_aliases = True
    fz = fused_on_ring(g0)
    out["fused_on_ring"] = [(i, [e for e, _ in r], [e for e, _ in o], n) for i, r, o, n in fz]
    for keep in ("ring",):
        for name, argv, wire, fifo in (("split_b1000", ["--all-sites", "--buildable-only", "--wire", "1000"], 1000, False),
                                       ("split_all0", ["--all-sites", "--wire", "0"], 0, True)):
            if not fz: break
            s = load_search(argv)
            g = G(d); g.use_aliases = True
            kp = {}
            try:
                for inst, ring, off, n_el in fz:
                    kp[inst] = min(n_el, ring_keep(g, inst, ring))
                    unfuse(g, inst, off, n_el, kp[inst])
            except (ValueError, KeyError, IndexError) as e:     # a split the model cannot place: say so, no row
                out.setdefault("split_errors", []).append("%s: %s" % (name, e))
                continue
            g.stage_wire = wire
            gs = g.copy()
            log = []
            eds = ["split:%s:keep%d/%d" % (i, kp[i], n) for i, _, _, n in fz]
            if fifo:
                g2, e2 = bound(s, gs, sizes, argv, log); eds += e2; ch = [e for e in e2 if e.startswith("stage:")]
            else:
                cands = cands_of(s, gs, sizes, argv)
                ch, cur = greedy(s, gs, cands, pairs=True, log=log)
                g2 = apply_all(s, gs, ch); eds += ch
            r = row(g2, name, eds, s.to_env(gs, ch), base_P); r["log"] = log
            out["rows"].append(r)
    # saturation
    s = load_search(["--all-sites", "--wire", "0"])
    g = G(d); g.use_aliases = True; g.stage_wire = 0
    cands = cands_of(s, g, sizes, ["--all-sites", "--wire", "0"])
    g2 = g.copy(); ok = []
    for c in cands:
        try:
            g3 = g2.copy(); s.apply(g3, c); g3.period(); g2 = g3; ok.append(c)
        except (ValueError, KeyError, IndexError):
            pass
    r = row(g2, "sat_all0", ok, [], base_P); r["n_cands"] = len(cands); r["n_applied"] = len(ok)
    out["rows"].append(r)
    if jout:
        json.dump(out, open(jout, "w"), indent=1, default=str)
    pr(out)


def G_with(d, wire):
    g = G(d); g.use_aliases = True; g.stage_wire = wire
    return g


def pr(out):
    print("graph %s  P_meas %d  P_graph %.0f  CHECK %s%s" % (out["graph"], out["P_meas"], out["P_graph"],
          "PASS" if out["check_pass"] else "FAIL",
          ("  farm-search %s" % ("REPRODUCED" if out["farm_check"]["ok"] else "DIFFERS %s" % out["farm_check"])) if "farm_check" in out else ""))
    for e in out.get("split_errors", []): print("split not modelled: " + e)
    for r in out["rows"]:
        print("%-10s %8.0f ps %5.3fx  floorR %6.0f  2P %6.0f  L_iter %s Fu %s  cls %s tok %s  edits %d %s" % (
            r["row"], r["period"], r["gain"], r["floorR"], r["twophase"], "%.0f" % r["L_iter"] if r["L_iter"] else "-",
            "%.2f" % r["fu"] if r["fu"] else "-", r["cls"], r["tokens"], len(r["edits"]), " ".join(r["knobs"])[:200]))
        print("           cycle: %s" % ", ".join("%s(%s) %d/%d" % (k, t.replace("bdc_", "").replace("bd_", ""), rr, ff) for k, t, rr, ff in r["cycle"]))
        print("           flips: %s" % "; ".join(r["flips"]))
        print("           comp(ps): %s" % ", ".join("%s %d" % kv for kv in r.get("comp", {}).items()))
        for l in r.get("log", []): print("           " + l)


if __name__ == "__main__":
    main()
