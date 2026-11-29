#!/usr/bin/env python3
"""corner_decomp.py PCDIR DYNWORK [--corner meas] [--kernels K,...] -- where one iteration's time goes, on both sides of
the Dynamatic ratio, at one corner (research/data/corner/README.md "Where the time goes").

Ours: for each route timed by research/tools/corner/corner_routes.sh (PCDIR/K_S_CORNER/eventgraph), the critical cycle of
the timed event graph split as research/tools/eventgraph/cycdecomp.py splits it -- "chain" (arcs into a matched-delay
chain element: the bundling delay lines), "wire" (the wire of arcs between kernel instances: handshake and data
routing), "cells" (the rest: C-elements, LUT logic, the wire inside an instance) -- as fractions of the cycle; the
kernel's row is the median over its routes.
Dynamatic: for each route timed by research/tools/suite/dyn_corner.sh (DYNWORK/K/route/sta_S_CORNER.json, dyn_sta.py's
critical path), the path split into wire (net arcs), cells (IOPATH arcs) and the flop's clk->Q + setup; the median over
its routes.  Both from the same prjxray delay calculator (cells/gls/fid/xray_delay.py) at the same bands.
Prints one markdown row per kernel and the medians over kernels."""
import argparse, glob, json, os, re, statistics as st, sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "eventgraph"))
import maxplus  # noqa: E402
from cycle_wire import load, inst_of  # noqa: E402

CH = re.compile(r"\.(udly|rdly|uack|us)\.chain\.g\[(\d+)\]")


def ours_split(gdir):
    """cycdecomp.py's split of the critical cycle: (chain, wire, cells, total) in ps."""
    nodes, arcs, P = load(gdir)
    lam, cyc = maxplus.mcr(len(nodes), arcs)
    T = dict(chain=0, inter=0, other=0)
    for i in cyc:
        a = arcs[i]
        cu, cv = nodes[a["u"]]["cell"], nodes[a["v"]]["cell"]
        iu, iv = inst_of(cu), inst_of(cv)
        if CH.search(cv):
            T["chain"] += a["wire"] + a["arc"]
            if iu != iv:
                T["chain"] -= a["wire"]
                T["inter"] += a["wire"]
        elif iu != iv:
            T["inter"] += a["wire"]
            T["other"] += a["arc"]
        else:
            T["other"] += a["wire"] + a["arc"]
    tot = sum(T.values())
    return T["chain"], T["inter"], T["other"], tot


def dyn_split(f):
    d = json.load(open(f))
    w = sum(v for _, _, v, k in d["crit"] if k == "net")
    c = sum(v for _, _, v, k in d["crit"] if k == "cell")
    q = sum(v for _, _, v, k in d["crit"] if k in ("clk->Q", "setup"))
    return w, c, q, w + c + q


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("pcdir")
    ap.add_argument("dynwork")
    ap.add_argument("--corner", default="meas")
    ap.add_argument("--kernels", default="")
    a = ap.parse_args()
    ours = {}
    for g in sorted(glob.glob(os.path.join(a.pcdir, "*_%s" % a.corner, "eventgraph"))):
        m = re.match(r"(.+)_(\d+)_%s$" % a.corner, os.path.basename(os.path.dirname(g)))
        if not m or not os.path.exists(os.path.join(g, "arcs.tsv")):
            continue
        try:
            ch, w, c, t = ours_split(g)
        except Exception as e:  # a graph that does not load is reported, not guessed
            print("# %s: %s" % (g, e), file=sys.stderr)
            continue
        if t > 0:
            ours.setdefault(m.group(1), []).append((ch / t, w / t, c / t))
    dyn = {}
    for f in sorted(glob.glob(os.path.join(a.dynwork, "*", "route", "sta_*_%s.json" % a.corner))):
        k = f.split(os.sep)[-3]
        w, c, q, t = dyn_split(f)
        if t > 0:
            dyn.setdefault(k, []).append((w / t, c / t, q / t, t))
    ks = a.kernels.split(",") if a.kernels else sorted(set(ours) | set(dyn))
    print("| kernel | our routes | ours: chains / wire / cells (fraction of the critical cycle) | Dynamatic routes |"
          " Dynamatic: wire / cells / flop (fraction of the critical path) |")
    print("|---|---|---|---|---|")
    col = {"o": [], "d": []}
    for k in ks:
        o, d = ours.get(k, []), dyn.get(k, [])
        os_ = "/".join("%.2f" % st.median(x[i] for x in o) for i in range(3)) if o else "-"
        ds = "/".join("%.2f" % st.median(x[i] for x in d) for i in range(3)) if d else "-"
        if o:
            col["o"].append(tuple(st.median(x[i] for x in o) for i in range(3)))
        if d:
            col["d"].append(tuple(st.median(x[i] for x in d) for i in range(3)))
        print("| %s | %d | %s | %d | %s |" % (k, len(o), os_, len(d), ds))
    for s, nm, lab in (("o", "ours", "chains / wire / cells"), ("d", "Dynamatic", "wire / cells / flop")):
        v = col[s]
        if v:
            print("median over %d kernels, %s (%s): %s" % (len(v), nm, lab,
                  " / ".join("%.2f" % st.median(x[i] for x in v) for i in range(3))))


if __name__ == "__main__":
    sys.exit(main())
