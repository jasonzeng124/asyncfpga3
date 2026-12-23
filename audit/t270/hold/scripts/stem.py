#!/usr/bin/env python3
"""stem.py ROUTED_JSON [CELL_REGEX] [MAXNETS] -- our side's shared stem inside a launch net (Q11).

For each LUT whose name matches CELL_REGEX (default: a link controller's C-element, '.ctl.u.u$'), the O6 output net's
prjxray RC tree is rebuilt with xray_delay.py's NetTiming (the model every SDF arc of ours comes from). The SDF has one
INTERCONNECT arc per (source, sink), so a request path and a data path that leave the same O6 through different sinks
both carry the net's common part (source-side site pips, the output pin, the pips before the branch point). Under a
min/max sign-off applied arc by arc that common part is charged at MIN on one side and MAX on the other. This prints,
per net and over all its sink pairs, the intrinsic spread of that common part at each corner:
    slow: sum (SLOW_MAX - SLOW_MIN), fast: sum (FAST_MAX - FAST_MIN)   (the RC term is one number: it cancels)
"""
import collections, itertools, json, re, statistics, sys

sys.path.insert(0, "/tmp/bot/t270/hold/wt1/cells/gls/fid")
import xray_delay as xd  # noqa: E402

routed = sys.argv[1]
rx = re.compile(sys.argv[2] if len(sys.argv) > 2 else r"\.ctl\.u\.u$")
maxnets = int(sys.argv[3]) if len(sys.argv) > 3 else 80
top = json.load(open(routed))["modules"]["top"]
cells = top["cells"]
routes = {}
for name, nn in top["netnames"].items():
    r = nn.get("attributes", {}).get("ROUTING")
    if r and nn["bits"]:
        routes.setdefault(nn["bits"][0], r)
sinks_of = collections.defaultdict(list)
for cn, c in cells.items():
    for port, bits in c["connections"].items():
        if c.get("port_directions", {}).get(port) == "input":
            for b in bits:
                sinks_of[b].append((cn, port))
xdb = xd.XrayDb()
xd.CELLARCS = xd.CellArcs(xdb)
xd.ROUTINGBELS = xd.RoutingBels(xdb.timing_dir)
drivers = sorted(cn for cn, c in cells.items() if rx.search(cn) and c["type"] == "SLICE_LUTX" and "O6" in c["connections"])
allp_s, allp_f, netmax_s, netmax_f, outp_s, tot_smax = [], [], [], [], [], []
n = 0
for cn in drivers:
    bit = cells[cn]["connections"]["O6"][0]
    if bit not in routes or len(sinks_of[bit]) < 2:
        continue
    par = xd.parse_routing(routes[bit])
    nt = xd.NetTiming(xdb, par, None, collections.Counter())
    if len(nt.outpins) != 1:
        continue
    op = nt.outpins[0]
    src_extra = tuple(op.extra) if getattr(op, "extra", None) is not None else (0, 0, 0, 0)
    paths = {}
    for (sc, port) in sinks_of[bit]:
        w = xd.sink_wire(cells[sc], port, nt.par, nt.children)
        a = nt.arrive.get(w) if w is not None else None
        if a is None or a[0] in (None, "tile"):
            continue
        paths["%s/%s" % (sc, port)] = a[0].get_delays()
    if len(paths) < 2:
        continue
    n += 1

    def spr(els):
        s = f = smax = 0.0
        for e in els:
            d = xd.d4(e.get_intrinsic_delays())
            f += d[1] - d[0]
            s += d[3] - d[2]
            smax += d[3]
        return (s + src_extra[3] - src_extra[2], f + src_extra[1] - src_extra[0], smax + src_extra[3])
    ps_s, ps_f = [], []
    for (ka, pa), (kb, pb) in itertools.combinations(paths.items(), 2):
        sh = []
        for x, y in zip(pa, pb):
            if x is not y:
                break
            sh.append(x)
        s, f, smax = spr(sh)
        ps_s.append(s)
        ps_f.append(f)
        tot_smax.append(smax)
    o = spr([op])
    outp_s.append(o[0])
    allp_s += ps_s
    allp_f += ps_f
    netmax_s.append(max(ps_s))
    netmax_f.append(max(ps_f))
    if n <= 8:
        print("%-70s sinks %3d  shared spread over pairs: slow %4.0f..%4.0f ps (median %4.0f), fast %3.0f..%3.0f ps;"
              " output pin + source site pips alone: slow %3.0f / fast %3.0f ps" % (
                  cn[-70:], len(paths), 1e3 * min(ps_s), 1e3 * max(ps_s), 1e3 * statistics.median(ps_s),
                  1e3 * min(ps_f), 1e3 * max(ps_f), 1e3 * o[0], 1e3 * o[1]))
    if n >= maxnets:
        break
q = lambda v, p: sorted(v)[int(p * (len(v) - 1))] * 1e3
print("nets %d, sink pairs %d" % (n, len(allp_s)))
print("shared-stem spread over all sink pairs, SLOW_MAX-SLOW_MIN: min %.0f, median %.0f, p90 %.0f, max %.0f ps" % (
    q(allp_s, 0), q(allp_s, .5), q(allp_s, .9), q(allp_s, 1)))
print("shared-stem spread over all sink pairs, FAST_MAX-FAST_MIN: min %.0f, median %.0f, p90 %.0f, max %.0f ps" % (
    q(allp_f, 0), q(allp_f, .5), q(allp_f, .9), q(allp_f, 1)))
print("shared-stem SLOW_MAX delay (intrinsic only) over pairs: median %.0f, max %.0f ps" % (q(tot_smax, .5),
                                                                                          q(tot_smax, 1)))
print("per net, worst pair: slow median %.0f max %.0f ps; fast median %.0f max %.0f ps" % (
    q(netmax_s, .5), q(netmax_s, 1), q(netmax_f, .5), q(netmax_f, 1)))
