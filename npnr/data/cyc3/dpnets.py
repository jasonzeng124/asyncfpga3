#!/usr/bin/env python3
"""dpnets.py ROUND_DIR GRAPHDIR WEIGHT [--report FILE] [--pairs FILE] [--corners 0.20,0.31]

The DATA PATH nets that the delay lines on a route's critical cycle are sized against, as "net weight" lines for
tc/cw's NEXTPNR_NET_WEIGHTS (stdout).

ROUND_DIR  a round of nextpnr's in-place sizer (NEXTPNR_SIZER_DIR/<name>/rN, normally the last one: the route as it
           ships): routed.json, arcs.tsv (xray_delay's arcs, with each interconnect arc's net), ca/rule_<c>/{lines.tsv,
           report.txt, soak.sdf} (corner_audit CA_SIZERULE=1 at corner c, as size_step.sh ran it) and ca/rule/sizes.vh
           (merge_rules.py: per line the largest proposal of the corners, tagged with the corner that gave it).
GRAPHDIR   the route's timed event graph (p_corner.sh's WORK/eventgraph: nodes.tsv, arcs.tsv, check.txt).

How a line is paired with its data path is the rule's own, read from its outputs, not inferred from names:
  1. the critical cycle (maxplus.mcr on the event graph, as hops.py); every delay-line element on it
     ("<base>.chain.g[k].u") names its line; corner_audit.knob_of_base / macro give the line's sizes.vh macro;
  2. for each corner, the line's row in lines.tsv says which constraint bounds it ("bound by A'j <cell>", "bound by
     E <request pin>", "bound by A'm <cell>", "PAD a->b for E <pin>", ...); report.txt's row for that constraint gives
     its launch (a link C node), its data pin and the number of storage crossings of the data leg:
       A'j  "launch L: data T (kx: ...) at PIN"           data = the latest arrival at the capture pin
       E    "sel PIN T ps (k x) launch L"                  data = the select (the request is the line's side)
       A'/A'm "from L: req .. data T (kx, INST)"           data = the latest output of INST at level k
  3. the data leg is re-walked on that corner's SDF with the rule's own code (tighten.routed_graph,
     corner_audit.walk_floor longest from L, skew.path_to) and checked against the time report.txt printed;
  4. every interconnect hop on the walked path (an output pin -> an input pin) is a net (arcs.tsv's net column).
     Nets driven by a delay-line element are left out (they are the line, not its data).
Rows the tool cannot walk (tighten's own rule A, rule I, ...) are reported and contribute no nets.

--report FILE: per line, per corner: binding row, launch, pin, printed and walked time, wire / cell split, nets.
--pairs FILE : the walked constraints as JSON (for dpretime.py on another route).
"""
import argparse, collections, json, os, re, sys

HERE = os.path.dirname(os.path.abspath(__file__))
D = os.path.expanduser("~/dev2/proj/afpga-npnr")
R = os.environ.get("SZ_R", os.path.join(D, "wt/v29"))          # the rule's code (the sizer's SZ_R)
sys.path.insert(0, os.path.join(D, "repo/npnr/tools"))
import hops, maxplus  # noqa: E402

ap = argparse.ArgumentParser()
ap.add_argument("round"); ap.add_argument("graph"); ap.add_argument("weight", type=int)
ap.add_argument("--report"); ap.add_argument("--pairs"); ap.add_argument("--corners", default="")
ap.add_argument("--prefix", default="bridge_i.udut.")
ap.add_argument("--lines", default="", help="comma-separated macros to add (e.g. another route's cycle lines)")
a = ap.parse_args()
RD = os.path.abspath(a.round)
RE_LINK = re.compile(r"^(?P<base>.+)\.chain\.g\[(?P<i>\d+)\]\.u$")

# ---------------------------------------------------------------- 1. the critical cycle's lines
nodes, arcs, P = hops.load_graph(a.graph)
lam, cyc = maxplus.mcr(len(nodes), arcs)
j = json.load(open(os.path.join(RD, "routed.json")))
m = j["modules"][list(j["modules"])[0]]
last_stage = {}
for cn in m["cells"]:
    mm = re.match(r"^(.*)\.many\.stage\[(\d+)\]\.u\.", cn)
    if mm:
        last_stage[mm.group(1)] = max(last_stage.get(mm.group(1), -1), int(mm.group(2)))
os.environ.pop("CA_FAST", None)
sys.argv = [sys.argv[0]]
sys.path.insert(0, os.path.join(R, "research/tools"))
import corner_audit as CA  # noqa: E402

cyc_lines = collections.OrderedDict()      # macro -> {base, elems on cycle, ps on cycle}
P_cyc = sum(arcs[i]["w"] for i in cyc)
for i in cyc:
    cv = nodes[arcs[i]["v"]]["cell"]
    mm = RE_LINK.match(cv)
    if not mm:
        continue
    base = mm.group("base")
    mac = CA.macro(CA.knob_of_base(base, last_stage))
    e = cyc_lines.setdefault(mac, {"base": base, "elems": set(), "ps": 0, "arcs": 0})
    e["elems"].add(int(mm.group("i"))); e["ps"] += arcs[i]["w"]; e["arcs"] += 1
for mac in [x for x in a.lines.split(",") if x]:
    cyc_lines.setdefault(mac, {"base": "(--lines: not on this cycle)", "elems": set(), "ps": 0, "arcs": 0})

# ---------------------------------------------------------------- 2. the binding constraint per line and corner
corners = [c for c in a.corners.split(",") if c] or sorted(
    d[len("rule_"):] for d in os.listdir(os.path.join(RD, "ca")) if d.startswith("rule_"))
merged = {}
for ln in open(os.path.join(RD, "ca/rule/sizes.vh")):
    mm = re.match(r"`define\s+(\S+)\s+(\d+)\s*//\s*(\S+)", ln)
    if mm:
        merged[mm.group(1)] = (int(mm.group(2)), mm.group(3))
sizes_now = {}
for ln in open(os.path.join(RD, "sizes.vh")):
    mm = re.match(r"`define\s+(\S+)\s+(\d+)", ln)
    if mm:
        sizes_now[mm.group(1)] = int(mm.group(2))


def lines_row(c, mac):
    for ln in open(os.path.join(RD, "ca/rule_%s/lines.tsv" % c)):
        f = ln.rstrip("\n").split("\t")
        if f[0] == mac:
            return dict(zip(("macro", "size", "proposed", "D_ps", "D_new_ps", "c_rm_ps", "constraints", "why"), f))
    return None


RE_WHY = re.compile(r"(?:bound by|PAD \d+->\d+ for) (A'j|A'm|A'|A|E|F|H|I|K|L|B|C) (\S+)")


def find_row(c, rule, key):
    """report.txt's row for the binding constraint -> (launch, pin-or-inst, level, printed ps, kind, text)"""
    rep = open(os.path.join(RD, "ca/rule_%s/report.txt" % c)).read().splitlines()
    pre = a.prefix
    for t in rep:
        s = t.strip()
        if rule == "A'j" and re.match(r"^A\s+[+-]\d+\s+%s \d+ links joined:" % re.escape(key), s):
            mm = re.search(r"launch (\S+): data (\d+) \((\d+)x: [^)]*\) at (\S+)\s+capture", s)
            if mm:
                return (pre + mm.group(1) + "/O6", pre + mm.group(4), int(mm.group(3)), int(mm.group(2)), "pin", s)
        if rule == "E" and s.startswith("E ") and (" req %s " % key) in s:
            mm = re.search(r" sel (\S+) (\d+) ps \((\d+) x\) launch (\S+)", s)
            if mm:
                return (mm.group(4), mm.group(1), int(mm.group(3)), int(mm.group(2)), "pin", s)
        if rule in ("A'm", "A'") and re.match(r"^A\s+[+-]\d+\s+%s (\[[^]]*\] )?\d+ links\s+from " % re.escape(key), s):
            mm = re.search(r"from (\S+): req \d+ \(\d+x\)\s+data (\d+) \((\d+)x, (\S+)\)", s)
            if mm:
                return (mm.group(1), mm.group(4), int(mm.group(3)), int(mm.group(2)), "inst", s)
    return None


todo = []                                   # (macro, corner, lines row, binding (rule, key), row)
for mac in cyc_lines:
    for c in corners:
        lr = lines_row(c, mac)
        if lr is None:
            todo.append((mac, c, None, None, None)); continue
        mw = RE_WHY.search(lr["why"])
        if not mw:
            todo.append((mac, c, lr, None, None)); continue
        todo.append((mac, c, lr, (mw.group(1), mw.group(2)), find_row(c, mw.group(1), mw.group(2))))

# ---------------------------------------------------------------- 3. walk each binding data leg on its corner's SDF
icnet = {}
with open(os.path.join(RD, "arcs.tsv")) as f:
    hdr = f.readline().rstrip("\n").split("\t")
    iS, iD, iN, iK = hdr.index("src"), hdr.index("dst"), hdr.index("net"), hdr.index("kind")
    for ln in f:
        x = ln.rstrip("\n").split("\t")
        if x[iK] == "IC":
            icnet[(x[iS], x[iD])] = x[iN]

graphs = {}


def graph(c):
    if c not in graphs:
        sdf = os.path.join(RD, "ca/rule_%s/soak.sdf" % c)
        sys.argv = [sys.argv[0], sdf]
        sys.path.insert(0, os.path.join(R, "cells/verify"))
        import skew
        import tighten as T
        import pathlib
        edges, back, stops = T.routed_graph(pathlib.Path(sdf))
        binc, srcs_of, feed = CA._incoming(edges, stops)
        and_nodes = {o for o in stops if skew.RE_CTREE_C.search(o)}
        graphs[c] = (T, skew, edges, stops, binc, feed, and_nodes, {})
    return graphs[c]


def walk(c, launch, endp, k, kind):
    T, skew, edges, stops, binc, feed, and_nodes, cache = graph(c)
    if launch not in cache:
        cache[launch] = CA.walk_floor(skew, edges, stops, binc, feed, launch, True, and_nodes)
    levels, preds = cache[launch]
    if k >= len(levels):
        return None
    if kind == "inst":                       # the latest output pin of the instance at level k
        cands = [(t, p) for p, t in levels[k].items() if T.pin_split(p)[0] == endp and T.is_output(p)]
        if not cands:
            return None
        t, endp = max(cands)
    else:
        if endp not in levels[k]:
            return None
        t = levels[k][endp]
    pth = [n for _, n in (skew.path_to(preds, k, endp) or [])]
    w = {}
    for u, v in zip(pth, pth[1:]):
        w[(u, v)] = max((ww for dd, ww in edges.get(u, ()) if dd == v), default=None)
    hopsl = []
    for u, v in zip(pth, pth[1:]):
        wire = T.is_output(u) and not T.is_output(v) and T.pin_split(u)[0] != T.pin_split(v)[0]
        hopsl.append((u, v, w[(u, v)], "wire" if wire else "cell", icnet.get((u, v)) if wire else None))
    return t, endp, hopsl


out_nets = collections.OrderedDict()
rep, pairs = [], []
rep.append("dpnets %s  graph %s  P %s (cycle arcs %d, sum %d)" % (RD, a.graph, P, len(cyc), P_cyc))
chain_ps = sum(e["ps"] for e in cyc_lines.values())
rep.append("delay lines on the cycle: %d, %d ps = %.1f %% of P (arcs into a line element: entry wire + element LUTs + "
           "hops)" % (len(cyc_lines), chain_ps, 100.0 * chain_ps / P_cyc))
for mac, e in cyc_lines.items():
    rep.append("  %-52s %-48s elems on cycle %2d (arcs %2d)  %5d ps  size now %s  merged proposal %s"
               % (mac, e["base"], len(e["elems"]), e["arcs"], e["ps"], sizes_now.get(mac), merged.get(mac)))
rep.append("")
for mac, c, lr, bind, row in todo:
    head = "%s @%s" % (mac, c)
    if lr is None:
        rep.append(head + ": no lines.tsv row"); continue
    rep.append("%s: size %s proposed %s D %s ps  why: %s" % (head, lr["size"], lr["proposed"], lr["D_ps"], lr["why"]))
    if bind is None:
        rep.append("    no binding constraint (no data path)"); continue
    if row is None:
        rep.append("    binding %s %s: row not walkable by this tool (no launch / pin in report.txt)" % bind); continue
    launch, endp, k, printed, kind, text = row
    rep.append("    row: " + text[:400])
    r = walk(c, launch, endp, k, kind)
    if r is None:
        rep.append("    WALK FAILED: %s -> %s at level %d" % (launch, endp, k)); continue
    t, endp, hl = r
    wire = sum(h[2] or 0 for h in hl if h[3] == "wire"); cell = sum(h[2] or 0 for h in hl if h[3] == "cell")
    rep.append("    walked: launch %s -> %s level %d: %d ps (printed %d; latch out arc makes up a difference)  "
               "wire %d (%.0f %%) cell %d, %d hops" % (launch, endp, k, t, printed, wire, 100.0 * wire / max(t, 1),
                                                      cell, len(hl)))
    nets = []
    for u, v, w, kd, net in hl:
        rep.append("      %-4s %5s  %s -> %s%s" % (kd, w, u, v, ("   [" + net + "]") if net else ""))
        if kd == "wire" and net and not RE_LINK.match(u.rpartition("/")[0]):
            nets.append(net)
    for n in nets:
        out_nets.setdefault(n, set()).add(mac)
    pairs.append(dict(macro=mac, corner=c, rule=bind[0], key=bind[1], launch=launch, endp=endp, level=k, ps=t,
                      printed=printed, wire=wire, cell=cell, nets=nets, size=lr["size"], proposed=lr["proposed"]))
rep.append("")
rep.append("nets: %d" % len(out_nets))
for n, ms in out_nets.items():
    rep.append("  %s  (%s)" % (n, ", ".join(sorted(ms))))
for n in out_nets:
    print(n, a.weight)
if a.report:
    open(a.report, "w").write("\n".join(rep) + "\n")
else:
    print("\n".join(rep), file=sys.stderr)
if a.pairs:
    json.dump(pairs, open(a.pairs, "w"), indent=1)
print("dpnets: %d cycle line(s), %d net(s)" % (len(cyc_lines), len(out_nets)), file=sys.stderr)
