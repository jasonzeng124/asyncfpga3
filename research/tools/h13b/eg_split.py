#!/usr/bin/env python3
"""eg_split.py GRAPHDIR... -- the critical cycle of a timed event graph (research/tools/eventgraph/eventgraph.py's
nodes.tsv / arcs.tsv, as the flow's lane2_run.sh writes them) split into the matched delay's rise and the handshake,
by cell class, edge by edge (helper h13b, PROGRAM 13 b).  The same split as hs_an.py, on a loop kernel's graph.

Each arc (u -> v) has wire_ps (the interconnect into v's pin) + arc_ps (v's cell arc); it is classed by v's cell:
  line_rise   a matched-delay element of a region / mux / merge / select (`.udly.chain`) on a RISING edge, and the
              region's uor anchor rising: the computation's matched delay;
  line_fall   the same cells on a FALLING edge (fast fall: 1 element; a slow-fall mux line: N elements);
  linkdelay   a link's request line (`.rdly.chain`, the pipe's last stage or a single link) -- rise / fall;
  sdelay      a bd_pipe inner stage's request line (`.rdly.chain` of stage i < N-1);
  dack        a link stage's acknowledge line (`.uack.chain`, fast rise, slow fall by design: rule H);
  memline     a memory port's lines (`.us.chain`, usetup / uco / bd_mem_ff);
  linkC       a link stage's C-element (`.ctl.u.u`);
  ctl         every other control LUT (join / fork C-trees, steers, mux / merge select logic, arbiters);
and its wire as inter (between kernel instances) or intra.
B bound (fast fall where it is off): a chain on the cycle whose fall walks element by element (>= 3 falling elements;
a fast-fall line falls from its taps in 1-2): its falling arcs minus one element (what bd_link RFAST / bd_mux FASTFALL would remove on THIS cycle; the edit's own effect on the
whole graph is whatif.py fastfall:INST).
Cw (ESTIMATE, option C: a wire-dominated handshake): the handshake's wires above the median wire between two elements of
the cycle's own matched-delay line rising (the RLOC'd line's element-to-element hop: what the placer gives a hop it is
told to keep short), summed, over the FREE arcs only: a rising arc on a forward request path (into a join C-tree, uor,
line, steer, mux / merge, memory control, or a link C-element from its request side) is matched against data -- the
data launches when the source stage's C rises, and the line is sized so the request arrives after it -- so a shorter
control wire there only makes the sizer add elements; falling arcs and the acknowledge path (DACK, fork C-trees,
steer ack ORs, a link C-element from its acknowledge side) are free.  Cw_all counts every handshake wire (upper
reference, ignoring the re-sizing).  Cd: the cycle's DACK elements with the wire into them.
RISE (what a stage split divides) = every matched delay on a rising edge: line_rise, plus memline+ (a memory port's
setup / clock-to-out lines rising) and linkdelay+ (a link's request padding rising); their falls are handshake.
CHECK (can fail): the classes' sum must equal tokens x the measured period (eventgraph.py's check.txt: the interval the
simulation measured, not the graph's own cycle ratio; a stride-2 graph's period is 2 iterations) to 1 ps; eventgraph's
own check (graph period = measured, cycle = trace.py's) is printed beside it.  --plant drop removes the cycle's largest arc before
classing; --plant offset adds 1000 ps to one arc's wire: either must make it FAIL.
"""
import os, re, statistics as st, sys
if "--tools" in sys.argv:          # the eventgraph tools (maxplus.py, whatif.py): --tools DIR, default the repo's
    _i = sys.argv.index("--tools"); TOOLS = sys.argv[_i + 1]; del sys.argv[_i:_i + 2]
else:
    TOOLS = "research/tools/eventgraph"
sys.path.insert(0, TOOLS)
import maxplus  # noqa: E402
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

from eg_cls import CH, inst_of, stage_of, klass, matched  # noqa: E402


args = sys.argv[1:]
hops = "--hops" in args
args = [a for a in args if a != "--hops"]
plant = None
if args and args[0] == "--plant":
    plant, args = args[1], args[2:]
out_tab = []
for d in args:
    rows = [l.rstrip("\n").split("\t") for l in open(os.path.join(d, "nodes.tsv"))]
    nodes = [dict(zip(rows[0], r)) for r in rows[1:]]
    rows = [l.rstrip("\n").split("\t") for l in open(os.path.join(d, "arcs.tsv"))]
    arcs = []
    for r in rows[1:]:
        a = dict(zip(rows[0], r))
        arcs.append(dict(u=int(a["u"]), v=int(a["v"]), w=int(a["w_ps"]), o=int(a["offset"]), wire=int(a["wire_ps"]),
                         arc=int(a["arc_ps"])))
    ck = open(os.path.join(d, "check.txt")).read()
    P = int(re.search(r"period P = (\d+)", ck).group(1))
    m2 = re.search(r"auto stride (\d+): \d+ iterations = (\d+) ps", ck)
    stride, Pm = (int(m2.group(1)), int(m2.group(2))) if m2 else (1, P)
    egck = re.search(r"CHECK period equal: (\w+); cycle equal to trace.py's[^:]*: (\w+)", ck)
    egck = "eventgraph check: period %s, cycle %s" % egck.groups() if egck else "eventgraph check: -"
    lam, cyc = maxplus.mcr(len(nodes), arcs)
    tok = sum(arcs[i]["o"] for i in cyc)
    if plant == "drop":
        cyc = [i for i in cyc if i != max(cyc, key=lambda j: arcs[j]["w"])]
    elif plant == "offset":
        arcs[cyc[len(cyc) // 2]]["wire"] += 1000
    laststage = {}
    for n in nodes:
        s = stage_of(n.get("cell", ""))
        if s is not None:
            laststage[inst_of(n["cell"])] = max(laststage.get(inst_of(n["cell"]), 0), s)
    tot = 0
    agg = {}
    perinst = {}
    chains_fall = {}
    chainw, hsw, cd = [], [], 0
    hsw_free = []
    for i in cyc:
        a = arcs[i]
        nu, nv = nodes[a["u"]], nodes[a["v"]]
        cv = nv.get("cell", "")
        cls = klass(cv, laststage)
        edge = nv["edge"]
        if cls in ("line", "uor"):
            ph = "line_rise" if edge == "R" else "line_fall"
        else:
            ph = cls + ("+" if edge == "R" else "-")
        wk = "wire_inter" if inst_of(nu.get("cell", "")) != inst_of(cv) else "wire_intra"
        agg[(ph, wk)] = agg.get((ph, wk), 0) + a["wire"]
        agg[(ph, "cell")] = agg.get((ph, "cell"), 0) + a["arc"]
        tot += a["wire"] + a["arc"]
        if cls == "line" and edge == "R" and CH.search(nu.get("cell", "")) and inst_of(nu.get("cell", "")) == inst_of(cv):
            chainw.append(a["wire"])
        if not (cls in ("line", "uor", "memline", "linkdelay") and edge == "R"):
            hsw.append(a["wire"])
            if not matched(cls, edge, klass(nu.get("cell", ""), laststage)):
                hsw_free.append(a["wire"])
        if cls == "dack":
            cd += a["wire"] + a["arc"]
        pi = perinst.setdefault(inst_of(cv), {"R": 0, "F": 0})
        pi[edge] += a["wire"] + a["arc"]
        if edge == "F" and cls in ("linkdelay", "line") and CH.search(cv):
            key = (inst_of(cv), CH.search(cv).group(1), stage_of(cv))
            chains_fall.setdefault(key, []).append(a["wire"] + a["arc"])
    RISE = ("line_rise", "memline+", "linkdelay+")
    rise = sum(v for (p, k), v in agg.items() if p in RISE)
    hs = tot - rise
    fall = sum(v for (p, k), v in agg.items() if p.endswith("-") or p == "line_fall")
    wire_hs = sum(v for (p, k), v in agg.items() if p not in RISE and k.startswith("wire"))
    cell_hs = sum(v for (p, k), v in agg.items() if p not in RISE and k == "cell")
    # B: a chain whose fall walks element by element (>= 3 falling elements of one chain on the cycle: a slow-fall
    # line; a fast-fall line falls from its taps in 1-2 elements) costs its falling arcs minus one element
    B = sum(sum(v) - min(v) for v in chains_fall.values() if len(v) >= 3)
    medc = st.median(chainw) if chainw else 0
    cw_all = sum(max(0, w - medc) for w in hsw)
    cw = sum(max(0, w - medc) for w in hsw_free)
    dly = {}
    for (p, k), v in agg.items():
        c = p.rstrip("+-")
        if p in RISE:
            continue
        if c in ("dack", "sdelay", "linkdelay", "memline") or p == "line_fall":
            dly[c if p != "line_fall" else "line_fall"] = dly.get(c if p != "line_fall" else "line_fall", 0) + v
    csum = sum(agg.values())
    ok = abs(csum - Pm * tok) <= 1 and csum == tot
    print("== %s  P=%d per iteration (stride %d: measured %d), graph %.0f, cycle %d arcs, tokens %d, classes sum %d -> CHECK %s (%s)%s" %
          (os.path.basename(d.rstrip("/")), P, stride, Pm, lam, len(cyc), tok, csum, "PASS" if ok else "FAIL", egck,
           "   [planted: %s]" % plant if plant else ""))
    print("   rise (matched delays rising: lines + uor, memory lines, link padding) %d ps (%.1f %%) | handshake %d ps (%.1f %%): wire %d (%.0f %%), cell arcs %d"
          % (rise, 100 * rise / tot, hs, 100 * hs / tot, wire_hs, 100 * wire_hs / max(hs, 1), cell_hs))
    print("   falling-edge arcs (every falling arc 0, two-phase, owner-excluded) %d ps (%.1f %%)" % (fall, 100 * fall / tot))
    print("   handshake delay lines: " + ", ".join("%s %d" % kv for kv in sorted(dly.items())) +
          " | B (slow-fall lines on this cycle: their falling arcs beyond one element) %d ps (%.1f %%)" % (B, 100 * B / tot))
    print("   Cw (ESTIMATE) free handshake wire above the line's median element-to-element wire %d ps: %d ps (%.1f %%) [Cw_all, "
          "every handshake wire: %d ps (%.1f %%)] | Cd (DACK) %d ps (%.1f %%) | handshake hops %d (%d free)"
          % (medc, cw, 100 * cw / tot, cw_all, 100 * cw_all / tot, cd, 100 * cd / tot, len(hsw), len(hsw_free)))
    phs = sorted({p for p, k in agg})
    for p in phs:
        s = sum(v for (pp, k), v in agg.items() if pp == p)
        print("   %-12s %6d  " % (p, s) + " ".join("%s %d" % (k, v) for (pp, k), v in sorted(agg.items()) if pp == p))
    print("   per instance (R / F ps): " + "; ".join("%s %d/%d" % (k, v["R"], v["F"]) for k, v in perinst.items()))
    if chains_fall:
        print("   slow-fall chains on the cycle: " + "; ".join("%s.%s%s %d el %d ps" % (k[0], k[1], "" if k[2] is None else "[%d]" % k[2],
                                                                                  len(v), sum(v)) for k, v in chains_fall.items()))
    if hops:   # the cycle in order, the matched delay's rise folded into one row (--hops)
        print("   hops in cycle order (cell driven, edge: wire + cell ps):")
        run = None
        for i in cyc:
            a = arcs[i]; nv = nodes[a["v"]]; cv = nv.get("cell", ""); cls = klass(cv, laststage)
            if cls in ("line", "uor") and nv["edge"] == "R":
                run = (run or [0, 0, 0, inst_of(cv)]); run[0] += a["wire"]; run[1] += a["arc"]; run[2] += 1
                continue
            if run:
                print("     %-58s %6d + %5d  (%d arcs)" % ("line rise (uor + elements) " + run[3], run[0], run[1], run[2])); run = None
            print("     %-58s %6d + %5d" % ("%s %s%s" % (cls, cv.replace("bridge_i.udut.", "")[:46], "+" if nv["edge"] == "R" else "-"),
                                          a["wire"], a["arc"]))
        if run:
            print("     %-58s %6d + %5d  (%d arcs)" % ("line rise", run[0], run[1], run[2]))
    out_tab.append(dict(d=d, P=P, tok=tok, tot=tot, rise=rise, hs=hs, fall=fall, wire=wire_hs, B=B, ok=ok, cw=cw, cw_all=cw_all, cd=cd, nh=len(hsw),
                        cls={c: sum(v for (pp, k), v in agg.items() if pp.rstrip("+-") == c) for c in {pp.rstrip("+-") for pp, k in agg}},
                        wcls={c: sum(v for (pp, k), v in agg.items() if pp.rstrip("+-") == c and k.startswith("wire")) for c in {pp.rstrip("+-") for pp, k in agg}}))
bad = [os.path.basename(r["d"].rstrip("/")) for r in out_tab if not r["ok"]]
out_tab = [r for r in out_tab if r["ok"]]
if bad:
    print("== left out of the mean (CHECK FAIL): " + ", ".join(bad))
if len(out_tab) > 1:
    def mr(f):
        xs = [f(r) for r in out_tab]
        return "%.1f [%.1f-%.1f]" % (st.mean(xs), min(xs), max(xs))
    print("== MEAN [range] over %d graphs: P %s ns; handshake %s %%; falling arcs %s %%; handshake wire %s %%; B %s %%; Cw (free) %s %%; Cw_all %s %%; Cd %s %%" % (
        len(out_tab), mr(lambda r: r["P"] / 1000), mr(lambda r: 100 * r["hs"] / r["tot"]),
        mr(lambda r: 100 * r["fall"] / r["tot"]), mr(lambda r: 100 * r["wire"] / max(r["hs"], 1)),
        mr(lambda r: 100 * r["B"] / r["tot"]), mr(lambda r: 100 * r["cw"] / r["tot"]), mr(lambda r: 100 * r["cw_all"] / r["tot"]), mr(lambda r: 100 * r["cd"] / r["tot"])))
    print("   per class (both edges), ns mean [range] | % of P mean | of which wire ns mean:")
    for c in sorted({c for r in out_tab for c in r["cls"]}, key=lambda c: -st.mean(r["cls"].get(c, 0) for r in out_tab)):
        xs = [r["cls"].get(c, 0) / 1000 for r in out_tab]
        print("     %-12s %6.2f [%.2f-%.2f] | %5.1f %% | wire %.2f" % (c, st.mean(xs), min(xs), max(xs),
              st.mean(100 * r["cls"].get(c, 0) / r["tot"] for r in out_tab), st.mean(r["wcls"].get(c, 0) / 1000 for r in out_tab)))
