#!/usr/bin/env python3
"""pair_check.py ROUTED_JSON ARCS_TSV XRAY_SDF CRPR_JSON LAUNCH_CELL CAPTURE_CELL [--zero-hrow]

Independent re-computation (auditor) of one fast-corner hold check of a Dynamatic route:
  slack = clk_launch(FAST_MIN) + clk->Q(FAST_MIN) + data(FAST_MIN, shortest)
          - [ clk_capture(FAST_MAX on BUFG->pin) - credit(shared elements' FAST_MAX-FAST_MIN) + hold ]
The clock tree is rebuilt with xray_delay.py's NetTiming (same model), but the SHARED part of the two clock paths is
found by PIP NAME (walking nextpnr's ROUTING parent links), not by Python object identity as clock_crpr.py does; the
credit is then compared with clock_crpr.py's. Every element on both clock paths is printed with its prjxray 4-tuple.
--zero-hrow: sensitivity, the CLK_HROW_CK_HCLK_OUT_*->>CLK_HROW_CK_BUFHCLK_* pip taken at FAST_MAX = its SLOW_MAX (0).
"""
import collections, heapq, json, os, re, sys

sys.path.insert(0, "/tmp/bot/t270/hold/wt1/cells/gls/fid")
import xray_delay as xd  # noqa: E402

routed, arcs_p, sdf_p, crpr_p, lcell, ccell = sys.argv[1:7]
zero_hrow = "--zero-hrow" in sys.argv

top = json.load(open(routed))["modules"]["top"]
cells = top["cells"]
routes = {}
for name, nn in top["netnames"].items():
    r = nn.get("attributes", {}).get("ROUTING")
    if r and nn["bits"]:
        routes.setdefault(nn["bits"][0], r)
bname = [n for n, c in cells.items() if c["type"] == "BUFGCTRL"][0]
bit = cells[bname]["connections"]["O"][0]
xdb = xd.XrayDb()
xd.CELLARCS = xd.CellArcs(xdb)
xd.ROUTINGBELS = xd.RoutingBels(xdb.timing_dir)
par = xd.parse_routing(routes[bit])
stats = collections.Counter()
nt = xd.NetTiming(xdb, par, None, stats)


def clkpin(cn):
    c = cells[cn]
    for port in ("C", "CLK", "CLKARDCLK", "CLKBWRCLK", "CK"):
        if port in c["connections"] and bit in c["connections"][port]:
            return port
    raise SystemExit("no clock port on %s" % cn)


def named_path(cn):
    """root -> sink list of (pip string, prjxray 4-tuple ps or None) by walking par from the sink wire."""
    port = clkpin(cn)
    w = xd.sink_wire(cells[cn], port, nt.par, nt.children)
    chain = []
    while w is not None and par.get(w, "") != "":
        p = par[w]
        chain.append(p)
        w = xd.pip_parent(p)
    chain.reverse()
    out = []
    for p in chain:
        d = None
        if "->" in p and not p.startswith("SITEPIP/"):
            s, t = p.split("->", 1)
            try:
                sn = xdb.node_of(*s.split("/", 1))
                tn = xdb.node_of(*t.split("/", 1))
                hit = xdb.resolve_pip(sn, tn) if sn is not None and tn is not None and sn != tn else None
            except Exception:
                hit = None
            if hit is not None:
                tile, pip, backward = hit
                tim = pip.backward_timing if backward else pip.timing
                if tim is not None and tim.delays is not None:
                    d = tuple(xd.ps(v) for v in xd.d4(tim.delays))
                p = "%s [%s %s]" % (p, tile, pip.name)
        out.append((p, d))
    tot, rc, _, el, _ = nt.delay_to(xd.sink_wire(cells[cn], port, nt.par, nt.children))
    return port, out, (xd.ps(tot[0] + rc), xd.ps(tot[1] + rc))


lport, lpath, ltot = named_path(lcell)
cport, cpath, ctot = named_path(ccell)
shared = 0
for (a, _), (b, _) in zip(lpath, cpath):
    if a != b:
        break
    shared += 1


def spread(d):
    return 0 if d is None else d[1] - d[0]


credit_names = sum(spread(d) for _, d in cpath[:shared])
hrow_cut = 0
if zero_hrow:
    for p, d in cpath[shared:]:
        if "BUFHCLK" in p and "HCLK_OUT" in p and d is not None and d[3] == 0:
            hrow_cut += d[1] - d[3]

# clock_crpr.py's credit for the same pair (object identity)
cj = json.load(open(crpr_p))
sp = [e[1] - e[0] for e in cj["elements"]]
p1, p2 = cj["sinks"]["%s/%s" % (lcell, lport)]["path"], cj["sinks"]["%s/%s" % (ccell, cport)]["path"]
cr = 0
nsh = 0
for x, y in zip(p1, p2):
    if x != y:
        break
    cr += sp[x]
    nsh += 1

# arcs: fast_min / fast_max per (src, dst)
fmin, fmax = {}, {}
succ = collections.defaultdict(list)
with open(arcs_p) as f:
    h = f.readline().rstrip("\n").split("\t")
    ix = {k: i for i, k in enumerate(h)}
    for line in f:
        r = line.rstrip("\n").split("\t")
        if r[ix["kind"]] not in ("IC", "IO"):
            continue
        k = (r[ix["src"]], r[ix["dst"]])
        a, b = float(r[ix["fast_min_ps"]]), float(r[ix["fast_max_ps"]])
        fmin[k] = min(fmin.get(k, 1e18), a)
        fmax[k] = max(fmax.get(k, -1e18), b)
ps7 = [k for k in fmin if k[1] == bname + "/I0" or k[1].startswith(bname + "/I")]
bufin = min(fmin[k] for k in ps7)
bufio = min(v for k, v in fmin.items() if k[0].startswith(bname + "/I") and k[1] == bname + "/O")
lclk = bufin + bufio + fmin[(bname + "/O", "%s/%s" % (lcell, lport))]
cclk_max = bufin + bufio + fmax[(bname + "/O", "%s/%s" % (ccell, cport))]
cclk_min = bufin + bufio + fmin[(bname + "/O", "%s/%s" % (ccell, cport))]
cq = min(v for k, v in fmin.items() if k[0] == "%s/%s" % (lcell, lport) and k[1] == lcell + "/Q")
# data: Dijkstra from launch Q to capture D over non-clock arcs at FAST_MIN
for (s, t), v in fmin.items():
    if re.search(r"/(C|CK|CLK|CLKARDCLK|CLKBWRCLK)$", s):
        continue
    succ[s].append((t, v))
src, dst = lcell + "/Q", ccell + "/D"
dist = {src: 0.0}
hq = [(0.0, src)]
prev = {}
while hq:
    t, u = heapq.heappop(hq)
    if t > dist.get(u, 1e18):
        continue
    if u == dst:
        break
    for v, w in succ[u]:
        nt_ = t + max(w, 0.0)
        if nt_ < dist.get(v, 1e18):
            dist[v] = nt_
            prev[v] = u
            heapq.heappush(hq, (nt_, v))
data = dist[dst]
pp, n = [], dst
while n in prev:
    pp.append(n)
    n = prev[n]
pp.append(n)
# hold from the SDF
txt = open(sdf_p).read()
hold = None
for blk in txt.split("(CELL")[1:]:
    mi = re.search(r"\(INSTANCE ([^)]*)\)", blk)
    if not mi or mi.group(1).replace("\\", "") != ccell:
        continue
    for hm in re.finditer(r"\(SETUPHOLD \(\w+ D\) \(\w+ CK?\) \(([-\d.:]+)\) \(([-\d.:]+)\)\)", blk):
        hold = max(float(x) for x in hm.group(2).split(":") if x)
bel = lambda c: cells[c]["attributes"].get("NEXTPNR_BEL", "?")
print("launch  %s (%s)  clk FAST_MIN %.0f  (BUFG in %.0f + BUFG %.0f + leg %s)" % (lcell, bel(lcell), lclk, bufin, bufio,
                                                                                   ltot))
print("capture %s (%s)  clk FAST_MIN %.0f / FAST_MAX %.0f  (leg %s)" % (ccell, bel(ccell), cclk_min, cclk_max, ctot))
print("clk->Q FAST_MIN %.0f; data FAST_MIN %.0f via %s; hold %s" % (cq, data, " <- ".join(pp), hold))
print("shared clock elements: %d by name (credit %d ps), %d by object id (clock_crpr credit %d ps)" % (
    shared, credit_names, nsh, cr))
arr = lclk + cq + data
req = cclk_max - credit_names - hrow_cut + (hold or 0)
print("slack = %.0f + %.0f + %.0f - (%.0f - %d%s + %s) = %.0f ps" % (
    lclk, cq, data, cclk_max, credit_names, (" - %d (zero-hrow)" % hrow_cut) if zero_hrow else "", hold, arr - req))
print("'same' slack (capture at FAST_MIN): %.0f ps" % (arr - (cclk_min + (hold or 0))))
for nm, path in (("LAUNCH", lpath), ("CAPTURE", cpath)):
    print("%s clock path (BUFG O -> pin); * = shared" % nm)
    for i, (p, d) in enumerate(path):
        print("  %s %-110s %s" % ("*" if i < shared else " ", p[:110], d))
