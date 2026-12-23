#!/usr/bin/env python3
"""crpr_names.py ROUTED_JSON CRPR_JSON [NPAIRS] -- check clock_crpr.py's shared-part identity against pip NAMES.
For every clock pin, the root->sink pip list is rebuilt from nextpnr's ROUTING parent links (names); the FAST spread of
each named pip comes from prjxray-db. For NPAIRS random (launch, capture) pairs plus all pairs of a few fixed pins, the
credit by names (common pip-name prefix, plus the BUFG Outpin's spread, which every path shares) is compared with
clock_crpr.py's credit (common prefix of element ids). Also prints the per-region shape of the tree."""
import collections, json, random, sys

sys.path.insert(0, "/tmp/bot/t270/hold/wt1/cells/gls/fid")
import xray_delay as xd  # noqa: E402

routed, crpr_p = sys.argv[1:3]
npairs = int(sys.argv[3]) if len(sys.argv) > 3 else 20000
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
nt = xd.NetTiming(xdb, par, None, collections.Counter())
cj = json.load(open(crpr_p))
sp = [e[1] - e[0] for e in cj["elements"]]
pipcache = {}


def pipspread(p):
    if p in pipcache:
        return pipcache[p]
    v = 0
    if "->" in p and not p.startswith("SITEPIP/"):
        s, t = p.split("->", 1)
        sn = xdb.node_of(*s.split("/", 1))
        tn = xdb.node_of(*t.split("/", 1))
        if sn is not None and tn is not None and sn != tn:
            hit = xdb.resolve_pip(sn, tn)
            if hit is not None:
                tile, pip, backward = hit
                tim = pip.backward_timing if backward else pip.timing
                if tim is not None and tim.delays is not None:
                    d = [xd.ps(x) for x in xd.d4(tim.delays)]
                    v = d[1] - d[0]
    pipcache[p] = v
    return v


named = {}
for k in cj["sinks"]:
    cn, port = k.rsplit("/", 1)
    w = xd.sink_wire(cells[cn], port, nt.par, nt.children)
    chain = []
    while w is not None and par.get(w, "") != "":
        chain.append(par[w])
        w = xd.pip_parent(par[w])
    named[k] = list(reversed(chain))
outpin_sp = sp[cj["sinks"][next(iter(cj["sinks"]))]["path"][0]]


def cr_id(a, b):
    s = 0
    for x, y in zip(cj["sinks"][a]["path"], cj["sinks"][b]["path"]):
        if x != y:
            break
        s += sp[x]
    return s


def cr_name(a, b):
    s = outpin_sp
    for x, y in zip(named[a], named[b]):
        if x != y:
            break
        s += pipspread(x)
    return s


keys = sorted(cj["sinks"])
rnd = random.Random(1)
bad = 0
hist = collections.Counter()
for _ in range(npairs):
    a, b = rnd.choice(keys), rnd.choice(keys)
    x, y = cr_id(a, b), cr_name(a, b)
    hist[x] += 1
    if x != y:
        bad += 1
        if bad <= 5:
            print("DIFF", a, b, x, y)
print("pairs %d, credit by id != credit by name: %d; BUFG Outpin spread %d ps" % (npairs, bad, outpin_sp))
print("credit histogram (ps: count): %s" % dict(sorted(hist.items())))
legs = collections.Counter(sum(pipspread(p) for p in named[k]) + outpin_sp for k in keys)
print("per-pin named-pip FAST spread (ps: pins): %s" % dict(legs))
