#!/usr/bin/env python3
"""pull.py --json ROUTED.json --graph GRAPHDIR [--out PREFIX] [--en F]... -- npnr place13: what pulls the control cells
of a channel's four-phase loop, under npnr m13's own placer weights (template-free, NEXTPNR_ASYNC_GRAPH unset).

Inputs: the route's routed JSON (each cell's site, every net's users) and the route's timed event graph at SLOW_MAX
(research/data/h13b/loops/graphs/K_sS_max/: nodes.tsv, arcs.tsv; each arc u -> v is the connection from the cell that
drives u's net into the cell that drives v's net, with its routed wire and cell delay in ps).

Criticality per connection, as common/async_timing.cc tf_criticalities (npnr m13) sets it:
  - every connection of a kernel net (driver bridge_i.udut.*) starts at 0;
  - handshake: a kernel net whose driver is not in the data closure, not a latch (.lat.), not RAMB / DSP: every kernel
    user 0.95;
  - DPATH: every unit that owns a delay line (.chain.g[) has its data cone (its kernel cells in the data closure, not
    chain, not latch) timed as a DAG; a connection into / inside / out of the cone gets max(0, 1 - slack / (0.25 D)).
    nextpnr times it with its own cell arcs (x 0.6) and its placement estimate; here: LUT 75 ps, CARRY4 100 (CIN) /
    270, MUXF 160, other 100, wire 150 in a slice else 330 + 55 dx + 95 dy (slices): an APPROXIMATION of DPATH only
    (it sets the latches' and data cells' pull, not the control cells').
  The data closure: forward from latches / RAMB / DSP outputs through kernel cells that are not chain elements, not
  latches and not state (a cell whose output feeds one of its own inputs), as data_closure() does.
Weights:
  - SA refinement (common/placer1.cc, lambda 0.5): timing cost crit^8 x delay per connection, so a connection pulls
    with crit^8 (0.95 -> 0.663, 1.0 -> 1, 0 -> 0); its optimum for one cell (the rest fixed) is the weighted median
    of its partners per axis (delay ~ linear in slice distance).  The HPWL half is left out.
  - HeAP (common/placer_heap.cc build_equations): per net and axis, bound-to-bound arcs from every port to the net's
    two extreme ports, weight 1 / n_users x (1 + 10 crit^7) where crit is the PROCESSED port's own (the driver's arcs
    have no timing factor); the extremes are taken at the final placement.  Optimum = weighted median of the B2B
    partners per axis.
Outputs (PREFIX.*): loop.tsv (the binding cycle's arcs), cells.tsv (per binding-loop cell: groups, weights, optimum),
channels.tsv (every link stage's worst cycle: handshake wire, share of it on arcs with an end pulled mainly by enable
fanout), summary.txt.  --en F (repeatable): re-optimise the binding loop's cells with every enable-fanout connection's
SA weight x F (and, for comparison, the loop's own arcs at crit 1), cells moved to their optimum one at a time until
fixed, others held: the loop's handshake wire under a wire model fitted on the graph's own arcs (ps vs Manhattan).
"""
import argparse, heapq, json, os, re, statistics as st, sys
from collections import defaultdict

ap = argparse.ArgumentParser()
ap.add_argument("--json", required=True)
ap.add_argument("--graph", required=True)
ap.add_argument("--out", default=None)
ap.add_argument("--tools", default="research/tools/eventgraph")
ap.add_argument("--cls", default="research/tools/h13b")
ap.add_argument("--en", type=float, action="append", default=[])
ap.add_argument("--quiet", action="store_true")
ap.add_argument("--ref-graph", default=None, help="another route's graph: its binding cycle's handshake arcs, found "
                "here by their cells (a line element by its place from the line's end) and edges, timed in THIS graph")
A = ap.parse_args()
sys.path.insert(0, A.tools)
sys.path.insert(0, A.cls)
import maxplus  # noqa: E402
from eg_cls import inst_of, klass, stage_of, CH  # noqa: E402

KP = "bridge_i.udut."
OUT = []


def say(s=""):
    OUT.append(s)
    if not A.quiet:
        print(s)


# ---------------------------------------------------------------- the route
j = json.load(open(A.json))
top = j["modules"]["top"]
cells = {}
for n, c in top["cells"].items():
    bel = c.get("attributes", {}).get("NEXTPNR_BEL", "")
    m = re.match(r"([A-Z0-9]+)_X(\d+)Y(\d+)/", bel)
    pos = (int(m.group(2)), int(m.group(3))) if m else None
    cells[n] = dict(type=c["type"], site=m.group(1) if m else "", pos=pos, bel=bel,
                    parent=c.get("attributes", {}).get("CONSTR_PARENT"),
                    pd=c.get("port_directions", {}), conn=c.get("connections", {}))
def root(n):
    seen = 0
    while cells.get(n, {}).get("parent") and seen < 1000:
        n = cells[n]["parent"]
        seen += 1
    return n


members = defaultdict(list)       # RLOC cluster (CONSTR_PARENT tree) root -> its cells: placed as one unit
for n in cells:
    members[root(n)].append(n)


def clus(n):
    return members[root(n)]


bitname = {}
for nn, nv in top["netnames"].items():
    for b in nv["bits"]:
        if isinstance(b, int) and (b not in bitname or nn.startswith("$PACKER") or len(nn) < len(bitname[b])):
            bitname[b] = nn
drv, users = {}, defaultdict(list)
for n, c in cells.items():
    for p, bits in c["conn"].items():
        d = c["pd"].get(p, "input")
        for b in bits:
            if not isinstance(b, int):
                continue
            if d == "output":
                drv[b] = (n, p)
            else:
                users[b].append((n, p))
const = {b for b, nn in bitname.items() if nn in ("$PACKER_GND_NET", "$PACKER_VCC_NET")}
nets = [b for b in users if b in drv and b not in const]
cnets = defaultdict(list)          # cell -> [(bit, role)] role 'out' or ('in', port)
for b in nets:
    cnets[drv[b][0]].append((b, None))
    for (u, p) in users[b]:
        cnets[u].append((b, p))


def kern(n):
    return n.startswith(KP)


def is_lat(n):
    return ".lat." in n


def is_chain(n):
    return ".chain.g[" in n


def short(n):
    return n[len(KP):] if kern(n) else n


# ---------------------------------------------------------------- data closure (async_timing.cc data_closure)
def is_state(n):
    for b, r in cnets[n]:
        if r is None and any(u == n for u, _ in users[b]):
            return True
    return False


state = {n for n in cells if kern(n) and is_state(n)}


def walkable(n):
    return kern(n) and not is_chain(n) and not is_lat(n) and n not in state


def is_source(n):
    return kern(n) and (is_lat(n) or "RAMB" in cells[n]["type"] or "DSP" in cells[n]["type"])


def unit(n):
    i = n.find(".", len(KP))
    return n if i < 0 else n[:i]


def dist(a, b):
    if a not in cells or b not in cells:
        return None
    pa, pb = cells[a]["pos"], cells[b]["pos"]
    if pa is None or pb is None:
        return None
    return abs(pa[0] - pb[0]) + abs(pa[1] - pb[1])


def west(a, b):          # the DPATH wire estimate (see the docstring)
    pa, pb = cells[a]["pos"], cells[b]["pos"]
    if pa is None or pb is None:
        return 300.0
    if pa == pb:
        return 150.0
    return 330.0 + 55 * abs(pa[0] - pb[0]) + 95 * abs(pa[1] - pb[1])


def celld(n, port):
    t = cells[n]["type"]
    if t == "SLICE_LUTX":
        return 75.0
    if t == "CARRY4":
        return 100.0 if port in ("CIN", "CI") else 270.0
    if "MUX" in t:
        return 160.0
    return 100.0



def compute(cnode=False, en_c=None, loop_c=None):
    """data closure + criticality per connection, as tf_criticalities; the place13 knobs: cnode (C-elements never
    data; requests into a C from a data-reached LUT at least the handshake value), en_c (handshake connections into a
    latch at en_c), loop_c (the other handshake connections at loop_c)"""
    def walk(n):
        return walkable(n) and not (cnode and ".ctl.u.u" in n)
    dc = set()
    q = []
    for n in cells:
        if not walk(n):
            continue
        for b, r in cnets[n]:
            if r is not None and is_source(drv[b][0]):
                dc.add(n)
                q.append(n)
                break
    while q:
        n = q.pop()
        for b, r in cnets[n]:
            if r is None:
                for u, _ in users[b]:
                    if walk(u) and u not in dc:
                        dc.add(u)
                        q.append(u)

    # ---------------------------------------------------------------- criticality per connection (bit, user, port)
    crit = {}
    for b in nets:
        if kern(drv[b][0]):
            for (u, p) in users[b]:
                crit[(b, u, p)] = 0.0
    nctrl = 0
    for b in nets:
        d = drv[b][0]
        if not kern(d) or d in dc or is_lat(d) or "RAMB" in cells[d]["type"] or "DSP" in cells[d]["type"]:
            continue
        for (u, p) in users[b]:
            if kern(u):
                c = 0.95
                if is_lat(u) and en_c is not None:
                    c = en_c
                elif not is_lat(u) and loop_c is not None:
                    c = loop_c
                crit[(b, u, p)] = max(crit.get((b, u, p), 0), c)
                nctrl += 1


    if cnode:
        cc = 0.95 if loop_c is None else loop_c
        for b in nets:
            if drv[b][0] in dc:
                for (u, p) in users[b]:
                    if kern(u) and ".ctl.u.u" in u:
                        crit[(b, u, p)] = max(crit.get((b, u, p), 0), cc)
    line_units = {unit(n) for n in cells if kern(n) and is_chain(n)}
    unit_of = {n: unit(n) for n in cells if kern(n) and not is_chain(n) and not is_lat(n) and n in dc
               and unit(n) in line_units}
    # topological arrival inside each cone
    indeg = {}
    for n, u in unit_of.items():
        indeg[n] = sum(1 for b, r in cnets[n] if r is not None and unit_of.get(drv[b][0]) == u)
    order, q = [], [n for n, d in indeg.items() if d == 0]
    while q:
        n = q.pop()
        order.append(n)
        for b, r in cnets[n]:
            if r is None:
                for v, _ in users[b]:
                    if unit_of.get(v) == unit_of[n]:
                        indeg[v] -= 1
                        if indeg[v] == 0:
                            q.append(v)
    arr = {}       # output bit -> arrival
    outb = defaultdict(list)
    for b in nets:
        outb[drv[b][0]].append(b)
    for n in order:
        u = unit_of[n]
        a = 0.0
        for b, r in cnets[n]:
            if r is None or b in const:
                continue
            d = drv[b][0]
            sa = arr.get(b, 0.0) if unit_of.get(d) == u else 0.0
            a = max(a, sa + west(d, n) + celld(n, r))
        for b in outb[n]:
            arr[b] = a
    dep = {}
    for n in reversed(order):
        u = unit_of[n]
        for b in outb[n]:
            d = 0.0
            for v, p in users[b]:
                t = west(n, v)
                if unit_of.get(v) == u:
                    t += celld(v, p) + max([dep.get(ob, 0.0) for ob in outb[v]] or [0.0])
                d = max(d, t)
            dep[b] = d
    conns, D = [], defaultdict(float)
    for b in nets:
        d = drv[b][0]
        du = unit_of.get(d)
        for (v, p) in users[b]:
            su = unit_of.get(v)
            u = su if su is not None else du
            if u is None:
                continue
            path = (arr.get(b, 0.0) if du == u else 0.0) + west(d, v)
            if su == u:
                path += celld(v, p) + max([dep.get(ob, 0.0) for ob in outb[v]] or [0.0])
            conns.append((b, v, p, u, path))
            D[u] = max(D[u], path)
    npath = 0
    for (b, v, p, u, path) in conns:
        if D[u] <= 0:
            continue
        cr = max(0.0, 1.0 - (D[u] - path) / (0.25 * D[u]))
        if cr > crit.get((b, v, p), 0.0):
            crit[(b, v, p)] = min(cr, 1.0)
            npath += 1
    return dc, crit, nctrl, npath


dc, crit, nctrl, npath = compute()

# ---------------------------------------------------------------- per-cell connections and groups
cyc_cells = set()          # filled below from the binding cycle
cyc_chain_inst = set()


def group(me, other, me_drives):
    if not kern(other):
        return "ext"
    if is_lat(other):
        return "enable" if me_drives and re.search(r"\.ctl\.u\.u(\$LUT[56])?$", me) else "latch"
    if is_chain(other):
        m = CH.search(other)
        key = other[:m.start()] if m else other
        return "loopline" if key in cyc_chain_inst else "line"
    if other in cyc_cells:
        return "loop"
    if other in dc or cells[other]["type"] in ("CARRY4",) or "MUX" in cells[other]["type"]:
        return "data"
    return "ctl"


def sa_w(c):
    return c ** 8


def heap_w(c):
    return 1 + 10 * c ** 7


def connections(n):
    """(other, group, crit, bit, me_drives) for every connection of cell n"""
    out = []
    for b, r in cnets[n]:
        if r is None:
            for (v, p) in users[b]:
                if v != n:
                    out.append((v, crit.get((b, v, p), 0.0), b, True))
        else:
            d = drv[b][0]
            if d != n:
                out.append((d, crit.get((b, n, r), 0.0), b, False))
    return [(o, group(n, o, md), c, b, md) for (o, c, b, md) in out]


def wmedian(pairs):
    pairs = sorted((x, w) for x, w in pairs if w > 0)
    tot = sum(w for _, w in pairs)
    if tot <= 0:
        return None
    acc = 0
    for x, w in pairs:
        acc += w
        if acc >= tot / 2:
            return x
    return pairs[-1][0]


def heap_arcs(n, pos):
    """HeAP B2B partners of cell n per axis: [(axis, other, weight)] at positions pos"""
    res = []
    for b, r in cnets[n]:
        ports = [(drv[b][0], None)] + [(u, p) for (u, p) in users[b]]
        ports = [(c, p) for c, p in ports if pos.get(c) is not None]
        if len(ports) < 2:
            continue
        nu = len(users[b])
        for ax in (0, 1):
            lb = min(ports, key=lambda t: pos[t[0]][ax])
            ub = max(ports, key=lambda t: pos[t[0]][ax])

            def f(c, p):
                return 1.0 / nu * (heap_w(crit.get((b, c, p), 0.0)) if p is not None else 1.0)
            me = (n, r)
            for other in (lb, ub):
                if other[0] != n:
                    res.append((ax, other[0], f(*me), b))
            if me[0] in (lb[0], ub[0]):
                for (c, p) in ports:
                    if c != n and (c, p) not in (lb, ub):
                        res.append((ax, c, f(c, p), b))
    return res


# ---------------------------------------------------------------- the event graph and its binding cycle
rows = [l.rstrip("\n").split("\t") for l in open(os.path.join(A.graph, "nodes.tsv"))]
nodes = [dict(zip(rows[0], r)) for r in rows[1:]]
rows = [l.rstrip("\n").split("\t") for l in open(os.path.join(A.graph, "arcs.tsv"))]
arcs = []
for r in rows[1:]:
    a = dict(zip(rows[0], r))
    arcs.append(dict(u=int(a["u"]), v=int(a["v"]), w=int(a["w_ps"]), o=int(a["offset"]), wire=int(a["wire_ps"]),
                     arc=int(a["arc_ps"]), pin=a["pin"]))
lam, cyc = maxplus.mcr(len(nodes), arcs)
laststage = {}
for nd in nodes:
    s = stage_of(nd.get("cell", ""))
    if s is not None:
        laststage[inst_of(nd["cell"])] = max(laststage.get(inst_of(nd["cell"]), 0), s)
missing = sorted({nd["cell"] for nd in nodes if nd["cell"] not in cells})
say("== %s  route %s" % (os.path.basename(os.path.normpath(A.graph)), os.path.basename(A.json)))
say("graph: %d nodes, %d arcs, period %.0f ps, critical cycle %d arcs; graph cells not in the route: %d%s"
    % (len(nodes), len(arcs), lam, len(cyc), len(missing), (" e.g. " + missing[0]) if missing else ""))
say("criticality: %d handshake connections at 0.95, %d DPATH raises (approximate), data closure %d cells, "
    "%d state cells" % (nctrl, npath, len(dc), len(state)))


def is_hs(a):
    """a handshake arc (h13b's split): not a matched delay rising (line / uor / memline / linkdelay on R)"""
    cv = nodes[a["v"]]["cell"]
    k = klass(cv, laststage)
    return not (k in ("line", "uor", "memline", "linkdelay") and nodes[a["v"]]["edge"] == "R")


def ends(a):
    return nodes[a["u"]]["cell"], nodes[a["v"]]["cell"]


def conn_crit(d, v):
    """the criticality of the connection from cell d into cell v (the largest over d's nets that reach v)"""
    best = None
    for b, r in cnets.get(d, []):
        if r is None:
            for (u, p) in users[b]:
                if u == v:
                    c = crit.get((b, u, p), 0.0)
                    best = c if best is None else max(best, c)
    return -1.0 if best is None else best


for i in cyc:
    cu, cv = ends(arcs[i])
    for c in (cu, cv):
        if is_chain(c):
            m = CH.search(c)
            cyc_chain_inst.add(c[:m.start()])
        else:
            cyc_cells.add(c)
# ---- the loop table (step 2)
pairs = {}
for i in cyc:
    a = arcs[i]
    cu, cv = ends(a)
    if is_chain(cu) and is_chain(cv) and CH.search(cu) and CH.search(cv) and \
            cu[:CH.search(cu).start()] == cv[:CH.search(cv).start()]:
        key = ("chain " + short(cu[:CH.search(cu).start()]), "")
    else:
        key = (cu, cv)
    e = pairs.setdefault(key, dict(R=[0, 0, 0], F=[0, 0, 0], kind=klass(cv, laststage), n=0, hs=is_hs(a)))
    ed = nodes[a["v"]]["edge"]
    e[ed][0] += a["wire"]
    e[ed][1] += a["arc"]
    e[ed][2] += 1
    e["hs"] = e["hs"] or is_hs(a)
loop_rows = []
say("\n-- the binding cycle (step 2): arcs in cycle order, both passes; wire / cell ps at SLOW_MAX (the graph's)")
say("%-58s %-58s %-12s %-12s %4s %-11s %11s %11s %5s" % ("from (driver)", "to (cell driven)", "from site", "to site",
                                                          "dist", "kind", "rise w+c", "fall w+c", "crit"))
seen = set()
for i in cyc:
    a = arcs[i]
    cu, cv = ends(a)
    key = None
    for k in pairs:
        if k == (cu, cv) or (k[1] == "" and is_chain(cv) and k[0] == "chain " + short(cv[:CH.search(cv).start()])
                             and is_chain(cu)):
            key = k
    if key in seen:
        continue
    seen.add(key)
    e = pairs[key]
    if key[1] == "":
        fr, to, ds, s1, s2 = key[0], "(%d arcs inside the line)" % (e["R"][2] + e["F"][2]), "", "", ""
    else:
        fr, to = short(cu), short(cv)
        d0 = dist(cu, cv)
        ds = "-" if d0 is None else str(d0)
        s1 = "X%dY%d" % cells[cu]["pos"] if cells.get(cu, {}).get("pos") else "-"
        s2 = "X%dY%d" % cells[cv]["pos"] if cells.get(cv, {}).get("pos") else "-"
    rs = "%d+%d" % (e["R"][0], e["R"][1]) if e["R"][2] else "-"
    fs = "%d+%d" % (e["F"][0], e["F"][1]) if e["F"][2] else "-"
    cc = "" if key[1] == "" else "%.2f" % conn_crit(cu, cv)
    say("%-58s %-58s %-12s %-12s %4s %-11s %11s %11s %5s" % (fr[:58], to[:58], s1, s2, ds, e["kind"], rs, fs, cc))
    loop_rows.append((fr, to, s1, s2, ds, e["kind"], rs, fs, cc, e["hs"]))
hs_wire = sum(arcs[i]["wire"] for i in cyc if is_hs(arcs[i]))
tot = sum(arcs[i]["w"] for i in cyc)
say("cycle sum %d ps (= period %.0f x tokens %d); handshake wire %d ps (%.1f %% of P)"
    % (tot, lam, sum(arcs[i]["o"] for i in cyc), hs_wire, 100.0 * hs_wire / tot))

# ---------------------------------------------------------------- the reference route's binding loop, timed here
def graph_keys(nodes_):
    """per node: (cell with a chain index counted from the chain's end, edge)"""
    last = {}
    for nd in nodes_:
        m = CH.search(nd["cell"])
        if m:
            k = nd["cell"][:m.start()] + "." + m.group(1)
            last[k] = max(last.get(k, 0), int(m.group(2)))
    out = []
    for nd in nodes_:
        c = nd["cell"]
        m = CH.search(c)
        if m:
            k = c[:m.start()] + "." + m.group(1)
            c = "%s.chain.end-%d" % (k, last[k] - int(m.group(2)))
        out.append((c, nd["edge"]))
    return out


if A.ref_graph:
    rr = [l.rstrip("\n").split("\t") for l in open(os.path.join(A.ref_graph, "nodes.tsv"))]
    rnodes = [dict(zip(rr[0], r)) for r in rr[1:]]
    rr = [l.rstrip("\n").split("\t") for l in open(os.path.join(A.ref_graph, "arcs.tsv"))]
    rarcs = []
    for r in rr[1:]:
        a = dict(zip(rr[0], r))
        rarcs.append(dict(u=int(a["u"]), v=int(a["v"]), w=int(a["w_ps"]), o=int(a["offset"]),
                          wire=int(a["wire_ps"]), arc=int(a["arc_ps"])))
    rlam, rcyc = maxplus.mcr(len(rnodes), rarcs)
    rk, hk = graph_keys(rnodes), graph_keys(nodes)
    here = {}
    for a in arcs:
        here[(hk[a["u"]], hk[a["v"]])] = a
    tot_r = tot_h = found = nhs = tot_rf = 0
    refrows = []
    rlast = {}
    for nd in rnodes:
        s_ = stage_of(nd.get("cell", ""))
        if s_ is not None:
            rlast[inst_of(nd["cell"])] = max(rlast.get(inst_of(nd["cell"]), 0), s_)
    for i in rcyc:
        a = rarcs[i]
        cv = rnodes[a["v"]]["cell"]
        kk = klass(cv, rlast)
        if kk in ("line", "uor", "memline", "linkdelay") and rnodes[a["v"]]["edge"] == "R":
            continue
        nhs += 1
        tot_r += a["wire"]
        b = here.get((rk[a["u"]], rk[a["v"]]))
        if b is not None:
            found += 1
            tot_h += b["wire"]
            tot_rf += a["wire"]
        cu = rnodes[a["u"]]["cell"]
        refrows.append((short(cu), short(cv), kk, rnodes[a["v"]]["edge"], a["wire"], b["wire"] if b else "",
                        "X%dY%d" % cells[cu]["pos"] if cells.get(cu, {}).get("pos") else "-",
                        "X%dY%d" % cells[cv]["pos"] if cells.get(cv, {}).get("pos") else "-"))
    if A.out:
        with open(A.out + ".refloop.tsv", "w") as f:
            f.write("from\tto\tkind\tedge\twire_ref\twire_here\tfrom_site_here\tto_site_here\n")
            for r in refrows:
                f.write("\t".join(str(x) for x in r) + "\n")
    say("reference route's binding loop (%s, P %.0f): %d handshake arcs, %d found here; their wire %d ps there "
        "(%d on the arcs found), %d ps here (%+.1f %% like for like)" % (
            os.path.basename(os.path.normpath(A.ref_graph)), rlam, nhs, found, tot_r, tot_rf, tot_h,
            100.0 * (tot_h - tot_rf) / max(tot_rf, 1)))

# ---------------------------------------------------------------- per-cell pull (step 3)
GROUPS = ["enable", "latch", "loop", "loopline", "line", "data", "ctl", "ext"]
pos0 = {n: c["pos"] for n, c in cells.items()}


def pull(n, pos, en_f=1.0, loop_c=None):
    """SA pull on cell n's RLOC cluster (all members' connections to cells outside it; a partner's position is taken
    relative to the member it connects, so the optimum is where n would sit): groups and the weighted-median optimum"""
    mem = clus(n)
    ms = set(mem)
    g = defaultdict(lambda: [0, 0.0, [], []])
    allx, ally = [], []
    for m in mem:
        if pos.get(m) is None or pos.get(n) is None:
            continue
        dx, dy = pos[m][0] - pos[n][0], pos[m][1] - pos[n][1]
        for (o, gr, c, b, md) in connections(m):
            if o in ms:
                continue
            w = sa_w(c if (loop_c is None or gr not in ("loop", "loopline")) else loop_c)
            if gr == "enable":
                w *= en_f
            e = g[gr]
            e[0] += 1
            e[1] += w
            if pos.get(o) is not None:
                x, y = pos[o][0] - dx, pos[o][1] - dy
                e[2].append((x, w))
                e[3].append((y, w))
                allx.append((x, w))
                ally.append((y, w))
    ox, oy = wmedian(allx), wmedian(ally)
    return g, (ox, oy) if ox is not None else None


def heap_pull(n, pos):
    mem = clus(n)
    ms = set(mem)
    gw = defaultdict(float)
    px, py = [], []
    for m in mem:
        if pos.get(m) is None or pos.get(n) is None:
            continue
        dx, dy = pos[m][0] - pos[n][0], pos[m][1] - pos[n][1]
        for ax, o, w, b in heap_arcs(m, pos):
            if o in ms:
                continue
            (px if ax == 0 else py).append((pos[o][ax] - (dx if ax == 0 else dy), w))
            # a latch on a C-element's output net is that C's enable fanout, whoever the B2B arc's other end is
            d = drv[b][0]
            gr = "enable" if is_lat(o) and re.search(r"\.ctl\.u\.u(\$LUT[56])?$", d) else group(m, o, d == m)
            gw[gr] += w / 2
    hx, hy = wmedian(px), wmedian(py)
    return gw, (hx, hy) if hx is not None and hy is not None else None


def ccomp(n):
    """the cluster's make-up, e.g. 'cl4 ctl2 lat2'"""
    mem = clus(n)
    if len(mem) == 1:
        return "single"
    k = defaultdict(int)
    for m in mem:
        k["lat" if is_lat(m) else "chain" if is_chain(m) else "C" if re.search(r"\.ctl\.u\.u", m) else
          "data" if m in dc else "ctl"] += 1
    others = sorted({inst_of(m) for m in mem} - {inst_of(n)})
    return "cl%d %s%s" % (len(mem), " ".join("%s%d" % kv for kv in sorted(k.items())),
                          (" +" + ",".join(others)) if others else "")


def mdist(p, q):
    if p is None or q is None:
        return None
    return abs(p[0] - q[0]) + abs(p[1] - q[1])


loop_cell_list = []
for i in cyc:
    cu, cv = ends(arcs[i])
    for c in (cu, cv):
        if c in cells and c not in loop_cell_list:
            if is_chain(c):      # a line element: only where the cycle enters or leaves the line
                if not (is_chain(cu) and is_chain(cv) and cu[:CH.search(cu).start()] == cv[:CH.search(cv).start()]) \
                        or c not in [x for x in loop_cell_list]:
                    pass
            loop_cell_list.append(c)
# keep line elements only at the line's ends on this cycle
keep = []
for c in loop_cell_list:
    if is_chain(c):
        ins = [arcs[i] for i in cyc if ends(arcs[i])[1] == c]
        outs = [arcs[i] for i in cyc if ends(arcs[i])[0] == c]
        nb = [ends(a)[0] for a in ins] + [ends(a)[1] for a in outs]
        key = c[:CH.search(c).start()]
        if all(is_chain(x) and x[:CH.search(x).start()] == key for x in nb):
            continue
    keep.append(c)
say("\n-- what pulls each binding-loop cell (step 3).  SA weight = crit^8 per connection (enable 0.95 -> 0.663); "
    "groups: n / weight share / their weighted median's distance from the cell")
say("   enable = latches this C-element enables; loop = the cycle's other control cells; loopline = the cycle's line "
    "elements; line = other delay-line elements; data; ctl = other control cells (other channels); ext = harness")
cell_rows = []
dom_of = {}
for n in keep:
    g, opt = pull(n, pos0)
    tw = sum(e[1] for e in g.values()) or 1e-9
    hg, hopt = heap_pull(n, pos0)
    htw = sum(hg.values()) or 1e-9
    gtxt = []
    for gr in GROUPS:
        if gr in g or gr in hg:
            e = g[gr] if gr in g else [0, 0.0, [], []]
            ws = sum(w for _, w in e[2])
            if ws > 0:
                gm = (round(sum(x * w for x, w in e[2]) / ws), round(sum(y * w for y, w in e[3]) / ws))
            elif e[2]:
                gm = (round(st.mean(x for x, _ in e[2])), round(st.mean(y for y, _ in e[3])))
            else:
                gm = None
            gd = mdist(pos0[n], gm) if gm is not None else None
            gtxt.append("%s n%d SA%.0f%% H%.0f%% @%s d%s" % (gr, e[0], 100 * e[1] / tw, 100 * hg.get(gr, 0) / htw,
                                                       "X%dY%d" % gm if gm else "-", "-" if gd is None else gd))
    dom = max(g.items(), key=lambda kv: kv[1][1])[0] if g else "-"
    hdom = max(hg.items(), key=lambda kv: kv[1])[0] if hg else "-"
    dom_of[n] = dom
    p = pos0[n]
    say("%-62s %-10s %-9s [%s] SA opt %s (%s away) dom %-8s | HeAP opt %s (%s) dom %-8s %s | %s"
        % (short(n)[:62], klass(n, laststage), "X%dY%d" % p if p else "-", ccomp(n),
           "X%dY%d" % opt if opt else "-", mdist(p, opt), dom,
           "X%dY%d" % hopt if hopt else "-", mdist(p, hopt), hdom,
           " ".join("%s %.0f%%" % (k, 100 * v / htw) for k, v in sorted(hg.items(), key=lambda kv: -kv[1])[:3]),
           "  ".join(gtxt)))
    cell_rows.append((short(n), klass(n, laststage), "X%dY%d" % p if p else "-", ccomp(n),
                      "X%dY%d" % opt if opt else "-",
                      mdist(p, opt), dom, "X%dY%d" % hopt if hopt else "-", mdist(p, hopt), hdom,
                      ";".join(gtxt)))

# ---------------------------------------------------------------- every channel (step 4): worst cycle through each
# link stage C node, by slack: potentials at the period (longest paths, w - lam o), slack(e) >= 0, shortest cycle
N = len(nodes)
pot = [0.0] * N
for it in range(N + 1):
    ch = False
    for a in arcs:
        nd = pot[a["u"]] + a["w"] - lam * a["o"]
        if nd > pot[a["v"]] + 1e-6:
            pot[a["v"]] = nd
            ch = True
    if not ch:
        break
sl = [max(0.0, pot[a["v"]] - (pot[a["u"]] + a["w"] - lam * a["o"])) for a in arcs]
adj = defaultdict(list)
for k, a in enumerate(arcs):
    adj[a["u"]].append(k)


def worst_cycle(s):
    dist_ = {s: 0.0}
    prev = {}
    h = [(0.0, s, -1)]
    best = None
    done = set()
    while h:
        d, x, _ = heapq.heappop(h)
        if x in done:
            continue
        done.add(x)
        for k in adj[x]:
            y = arcs[k]["v"]
            nd = d + sl[k]
            if y == s:
                if best is None or nd < best[0]:
                    best = (nd, x, k)
                continue
            if nd < dist_.get(y, 1e18):
                dist_[y] = nd
                prev[y] = k
                heapq.heappush(h, (nd, y, k))
    if best is None:
        return None, None
    path = [best[2]]
    x = best[1]
    while x != s:
        k = prev[x]
        path.append(k)
        x = arcs[k]["u"]
    return best[0], list(reversed(path))


chan_rows = []
pulled_cache = {}


heap_cache = {}


def mainly_enable_heap(c):
    if c not in heap_cache:
        if c not in cells or not kern(c):
            heap_cache[c] = False
        else:
            hg, _ = heap_pull(c, pos0)
            tw = sum(hg.values())
            heap_cache[c] = tw > 0 and hg.get("enable", 0.0) / tw > 0.5
    return heap_cache[c]


def mainly_enable(c):
    if c not in pulled_cache:
        if c not in cells or not kern(c):
            pulled_cache[c] = False
        else:
            g, _ = pull(c, pos0)
            tw = sum(e[1] for e in g.values())
            pulled_cache[c] = tw > 0 and g.get("enable", [0, 0.0])[1] / tw > 0.5
    return pulled_cache[c]


seen_cyc = {}
for k_n, nd in enumerate(nodes):
    if klass(nd["cell"], laststage) != "linkC" or nd["edge"] != "R":
        continue
    s, path = worst_cycle(k_n)
    if path is None:
        continue
    key = frozenset(path)
    if key in seen_cyc:
        seen_cyc[key][1].append(short(nd["cell"]).split(".")[0])
        continue
    hsa = [arcs[k] for k in path if is_hs(arcs[k])]
    hw = sum(a["wire"] for a in hsa)
    ew = sum(a["wire"] for a in hsa if mainly_enable(ends(a)[0]) or mainly_enable(ends(a)[1]))
    zw = sum(a["wire"] for a in hsa if conn_crit(*ends(a)) < 0.5)
    hew = sum(a["wire"] for a in hsa if mainly_enable_heap(ends(a)[0]) or mainly_enable_heap(ends(a)[1]))
    insts = []
    for k in path:
        i = inst_of(nodes[arcs[k]["v"]]["cell"])
        if i not in insts:
            insts.append(i)
    w = sum(arcs[k]["w"] for k in path)
    o = sum(arcs[k]["o"] for k in path)
    seen_cyc[key] = (dict(slack=s, ratio=w / max(o, 1), tok=o, hops=len(hsa), hw=hw, ew=ew, zw=zw, hew=hew, insts=insts,
                          long=max((a["wire"] for a in hsa), default=0)), [short(nd["cell"]).split(".")[0]])
say("\n-- every channel (step 4): the worst cycle through each link stage's C node (rising), deduplicated; "
    "hs wire = its handshake wire (both passes), enable share = that wire on arcs with an end whose SA pull is mainly "
    "(> 50 %) enable fanout")
say("%7s %7s %3s %4s %7s %6s %6s %6s  %-40s %s" % ("slack", "ratio", "tok", "hops", "hs wire", "en SA", "en H",
                                                    "c<0.5", "link stages", "instances on the cycle"))
tot_hw = tot_ew = tot_zw = tot_hew = 0
for key, (d, who) in sorted(seen_cyc.items(), key=lambda kv: kv[1][0]["slack"]):
    tot_hw += d["hw"]
    tot_ew += d["ew"]
    tot_zw += d["zw"]
    tot_hew += d["hew"]
    say("%7.0f %7.0f %3d %4d %7d %5.0f%% %5.0f%% %5.0f%%  %-40s %s" % (d["slack"], d["ratio"], d["tok"], d["hops"],
                                                            d["hw"], 100.0 * d["ew"] / max(d["hw"], 1),
                                                            100.0 * d["hew"] / max(d["hw"], 1),
                                                            100.0 * d["zw"] / max(d["hw"], 1),
                                                            ",".join(sorted(set(who)))[:40], " ".join(d["insts"])[:150]))
    chan_rows.append((round(d["slack"]), round(d["ratio"]), d["tok"], d["hops"], d["hw"], d["ew"], d["hew"], d["zw"],
                      ",".join(sorted(set(who))), " ".join(d["insts"])))
say("all channels: handshake wire %d ps; on arcs with an end mainly pulled by enable fanout: SA %d ps (%.0f %%), HeAP "
    "%d ps (%.0f %%); on arcs at crit < 0.5 %d ps (%.0f %%); cells mainly pulled by enable fanout among the cycles' "
    "cells: SA %d, HeAP %d, of %d"
    % (tot_hw, tot_ew, 100.0 * tot_ew / max(tot_hw, 1), tot_hew, 100.0 * tot_hew / max(tot_hw, 1), tot_zw,
       100.0 * tot_zw / max(tot_hw, 1), sum(1 for v in pulled_cache.values() if v),
       sum(1 for v in heap_cache.values() if v), len(pulled_cache)))
nC = [n for n in cells if kern(n) and re.search(r"\.ctl\.u\.u(\$LUT6)?$", n)]
say("link C-element output LUTs: %d, in the data closure (their handshake connections NOT at 0.95): %d"
    % (len(nC), sum(1 for n in nC if n in dc)))

# ---------------------------------------------------------------- NEXTPNR_ASYNC_GRAPH's view (step 5, option 4)
# per arc: the slack of the worst cycle through it, s(e) = sl(e) + shortest path v -> u in the slacks, and the
# criticality nextpnr's graph mode gives its connection, max(0, 1 - s / (0.15 P)); latch enables are not graph arcs
# (0 with NEXTPNR_ASYNC_KEEP_STA unset)
def sp_from(s0):
    dd = {s0: 0.0}
    h = [(0.0, s0)]
    while h:
        d, x = heapq.heappop(h)
        if d > dd.get(x, 1e18):
            continue
        for k in adj[x]:
            y = arcs[k]["v"]
            nd = d + sl[k]
            if nd < dd.get(y, 1e18):
                dd[y] = nd
                heapq.heappush(h, (nd, y))
    return dd


back = {}
gcrit = []
for k, a in enumerate(arcs):
    if a["v"] not in back:
        back[a["v"]] = sp_from(a["v"])
    s_e = sl[k] + back[a["v"]].get(a["u"], 1e18)
    gcrit.append(max(0.0, 1.0 - s_e / (0.15 * lam)))
hsk = [k for k, a in enumerate(arcs) if is_hs(a)]
tf = [conn_crit(*ends(arcs[k])) for k in hsk]
gc = [gcrit[k] for k in hsk]
say("\n-- NEXTPNR_ASYNC_GRAPH's view: %d handshake arcs; graph crit >= 0.5: %d (%.0f %%), > 0: %d; template-free "
    "crit >= 0.5: %d; arcs at 0.95 template-free that the graph puts below 0.5: %d; at < 0.5 template-free that the graph "
    "puts >= 0.5: %d; binding loop's handshake arcs: graph crit min %.2f (template-free min %.2f)"
    % (len(hsk), sum(1 for x in gc if x >= 0.5), 100.0 * sum(1 for x in gc if x >= 0.5) / max(len(gc), 1),
       sum(1 for x in gc if x > 0), sum(1 for x in tf if x >= 0.5),
       sum(1 for x, y in zip(tf, gc) if x >= 0.9 and y < 0.5), sum(1 for x, y in zip(tf, gc) if x < 0.5 and y >= 0.5),
       min(gcrit[i] for i in cyc if is_hs(arcs[i])), min(conn_crit(*ends(arcs[i])) for i in cyc if is_hs(arcs[i]))))

# ---------------------------------------------------------------- the lever (step 5): re-optimise the loop cells
hsarcs = [a for a in arcs if is_hs(a)]
xs = [(dist(*ends(a)), a["wire"]) for a in hsarcs if all(c in cells for c in ends(a)) and dist(*ends(a)) is not None]
mx = st.mean(x for x, _ in xs)
my = st.mean(y for _, y in xs)
bb = sum((x - mx) * (y - my) for x, y in xs) / max(sum((x - mx) ** 2 for x, _ in xs), 1e-9)
aa = my - bb * mx
say("\n-- wire model on the graph's %d handshake arcs: wire_ps = %.0f + %.1f x Manhattan slices" % (len(xs), aa, bb))


def loop_wire(pos):
    tot = 0.0
    for i in cyc:
        a = arcs[i]
        if not is_hs(a):
            continue
        cu, cv = ends(a)
        if pos.get(cu) is None or pos.get(cv) is None or (pos.get(cu) == pos0.get(cu) and pos.get(cv) == pos0.get(cv)):
            tot += a["wire"]
        else:
            tot += max(0.0, aa + bb * mdist(pos[cu], pos[cv]))
    return tot


movable = [c for c in keep if not is_chain(c)]
from eg_cls import matched  # noqa: E402


def free(a):
    """a handshake arc the sizer does not re-match (h13b's split): falling, or the acknowledge side"""
    cu, cv = ends(a)
    return is_hs(a) and not matched(klass(cv, laststage), nodes[a["v"]]["edge"], klass(cu, laststage))


def loop_wire2(pos, only_free):
    tot_ = 0.0
    for i in cyc:
        a = arcs[i]
        if not is_hs(a) or (only_free and not free(a)):
            continue
        cu, cv = ends(a)
        if pos.get(cu) is None or pos.get(cv) is None or (pos[cu] == pos0.get(cu) and pos[cv] == pos0.get(cv)):
            tot_ += a["wire"]
        else:
            tot_ += max(0.0, aa + bb * mdist(pos[cu], pos[cv]))
    return tot_


free0 = loop_wire2(pos0, True)
say("binding loop: handshake wire %d ps, of which free (falling + acknowledge side, not re-matched by the sizer) %d ps"
    % (hs_wire, free0))
VARIANTS = [("now (m13 weights)", {}), ("EN_C=0.5", dict(en_c=0.5)), ("CNODE", dict(cnode=True)),
            ("CNODE+EN_C=0.5", dict(cnode=True, en_c=0.5)),
            ("CNODE+EN_C=0.5+LOOP_C=1", dict(cnode=True, en_c=0.5, loop_c=1.0))]
lever_rows = []
for label, kw in VARIANTS:
    dc, crit, _, _ = compute(**kw)
    pos = dict(pos0)
    for it in range(30):
        moved = 0
        for c in movable:
            _, opt = pull(c, pos)
            if opt is not None and opt != pos[c]:
                dx, dy = opt[0] - pos[c][0], opt[1] - pos[c][1]
                for m in clus(c):
                    if pos.get(m) is not None:
                        pos[m] = (pos[m][0] + dx, pos[m][1] + dy)
                moved += 1
        if not moved:
            break
    nw, nf = loop_wire2(pos, False), loop_wire2(pos, True)
    cr = [conn_crit(*ends(arcs[i])) for i in cyc if is_hs(arcs[i])]
    say("lever %-24s loop clusters moved %d (%d sweeps): handshake wire %d -> %.0f ps (%+.1f %%); free part %d -> %.0f;"
        " P %.0f -> %.0f ps (%+.1f %%: free arcs only, the sizer re-matches the rest); loop arcs at crit < 0.5: %d / %d"
        % (label, len({root(c) for c in movable if pos[c] != pos0[c]}), it + 1, hs_wire, nw,
           100.0 * (nw - hs_wire) / hs_wire, free0, nf, tot, tot - free0 + nf, 100.0 * (nf - free0) / tot,
           sum(1 for x in cr if x < 0.5), len(cr)))
    lever_rows.append((label, hs_wire, round(nw), round(free0), round(nf), tot, round(tot - free0 + nf)))
dc, crit, _, _ = compute()

if A.out:
    with open(A.out + ".loop.tsv", "w") as f:
        f.write("from\tto\tfrom_site\tto_site\tdist\tkind\trise_wire+cell\tfall_wire+cell\tcrit\thandshake\n")
        for r in loop_rows:
            f.write("\t".join(str(x) for x in r) + "\n")
    with open(A.out + ".cells.tsv", "w") as f:
        f.write("cell\tkind\tsite\tcluster\tsa_opt\tsa_dist\tsa_dom\theap_opt\theap_dist\theap_dom\tgroups\n")
        for r in cell_rows:
            f.write("\t".join(str(x) for x in r) + "\n")
    with open(A.out + ".channels.tsv", "w") as f:
        f.write("slack\tratio\ttokens\thops\ths_wire\tenable_sa_wire\tenable_heap_wire\tcrit_lt_0.5_wire\tlink_stages\tinstances\n")
        for r in chan_rows:
            f.write("\t".join(str(x) for x in r) + "\n")
    with open(A.out + ".lever.tsv", "w") as f:
        f.write("variant\ths_wire\ths_wire_model\tfree_wire\tfree_wire_model\tP\tP_model\n")
        for r in lever_rows:
            f.write("\t".join(str(x) for x in r) + "\n")
    with open(A.out + ".summary.txt", "w") as f:
        f.write("\n".join(OUT) + "\n")
