#!/usr/bin/env python3
"""T258 (audit on call 2026-12-03): every reconvergent fork in a synthesized bench netlist (own code).

A fork here: a LUT G with two input pins p, q whose nets x, y satisfy: x reaches y through 1..D combinational cells
(LUT / INV / MUXF7 / MUXF8 / CARRY4), not through G itself.  x -> G directly and x -> ... -> y -> G is a race at G.

For each fork, G's INIT is classified on (p, q) over every assignment c of G's other inputs:
  ystat  -- a static hazard if y's change reaches G FIRST: exists c, x0, y0 with G(x0,y0)=G(~x0,~y0) != G(x0,~y0)
  xstat  -- a static hazard if x's change reaches G first: ... != G(~x0,y0)
Only a fork with ystat (or xstat) can make G pulse; a fork with neither is order-free at G (any arrival order gives
one clean transition or none).  The refined test (ystat_h) also requires that y really follows x on that edge for
some state of y's own driver when y's driver is a single LUT fed by x (depth 1); the plain test is the conservative one.

usage: forks.py NETLIST.json TOP [D] > forks.tsv
"""
import json, re, sys
from collections import defaultdict

COMB = {"LUT1", "LUT2", "LUT3", "LUT4", "LUT5", "LUT6", "INV", "MUXF7", "MUXF8", "CARRY4", "BUFG"}
OUTP = {"O", "O5", "O6", "CO", "Q"}


def flatten(d, top):
    mods = d["modules"]
    cells = {}          # name -> (type, params, conns{port: [gid]}, dirs, src)
    names = defaultdict(list)
    nid = [0]

    def gid():
        nid[0] += 1
        return nid[0]

    def walk(mname, prefix, pmap):
        m = mods[mname]
        local = dict(pmap)

        def g(b):
            if isinstance(b, str):
                return "c" + b
            if b not in local:
                local[b] = gid()
            return local[b]
        for nn, nd in m.get("netnames", {}).items():
            for i, b in enumerate(nd["bits"]):
                nm = prefix + nn + ("[%d]" % i if len(nd["bits"]) > 1 else "")
                names[g(b)].append(nm)
        for cn, c in m["cells"].items():
            t = c["type"]
            conns = {p: [g(b) for b in bits] for p, bits in c["connections"].items()}
            if t in mods and mods[t]["cells"] is not None and not mods[t].get("attributes", {}).get("blackbox"):
                sub = mods[t]
                spmap = {}
                for pn, pd in sub["ports"].items():
                    for i, b in enumerate(pd["bits"]):
                        if pn in conns and i < len(conns[pn]):
                            spmap[b] = conns[pn][i]
                walk(t, prefix + cn + ".", spmap)
            elif t == "LUT6_2":
                # one physical LUT, two functions on SHARED input pins: O6 = INIT over I0..I5, O5 = INIT[31:0] over I0..I4
                pr = c.get("parameters", {}); v = pr.get("INIT", "0")
                v = int(v, 2) if isinstance(v, str) and set(v) <= {"0", "1"} else (int(v, 16) if isinstance(v, str) else v)
                src = c.get("attributes", {}).get("src", "")
                ins6 = {"I%d" % i: conns["I%d" % i] for i in range(6)}
                ins5 = {"I%d" % i: conns["I%d" % i] for i in range(5)}
                d6 = {**{p: "input" for p in ins6}, "O": "output"}
                d5 = {**{p: "input" for p in ins5}, "O": "output"}
                cells[prefix + cn + "/O6"] = ("LUT6", {"INIT": v}, {**ins6, "O": conns["O6"]}, d6, src, mname)
                cells[prefix + cn + "/O5"] = ("LUT5", {"INIT": v & 0xFFFFFFFF}, {**ins5, "O": conns["O5"]}, d5, src, mname)
            else:
                cells[prefix + cn] = (t, c.get("parameters", {}), conns, c.get("port_directions", {}),
                                      c.get("attributes", {}).get("src", ""), mname)
    tm = mods[top]
    pm = {}
    for pn, pd in tm["ports"].items():
        for b in pd["bits"]:
            pm[b] = ("port", pn, b)
    walk(top, "", {})
    return cells, names


def best(names, n):
    if isinstance(n, str):
        return n
    c = names.get(n, [])
    pub = [x for x in c if "$" not in x.split(".")[-1]]
    pool = pub or c or ["#%d" % n]
    return min(pool, key=lambda s: (s.count("."), len(s)))


def lut_inputs(t, conns):
    k = int(t[3])
    return [("I%d" % i, conns.get("I%d" % i, [None])[0]) for i in range(k)]


def init_bits(params, k):
    v = params.get("INIT", "0")
    if isinstance(v, int):
        return [(v >> i) & 1 for i in range(1 << k)]
    if isinstance(v, str):
        v = int(v, 2) if set(v) <= {"0", "1"} else int(v, 16)
    return [(v >> i) & 1 for i in range(1 << k)]


def classify(tab, k, ip, iq, consts):
    """tab: LUT truth table; ip, iq: pin indices of x and y.  consts: {pin: 0/1} for tied pins."""
    ystat = xstat = False
    others = [i for i in range(k) if i not in (ip, iq)]
    for m in range(1 << len(others)):
        base = 0
        ok = True
        for j, i in enumerate(others):
            bit = (m >> j) & 1
            if i in consts and consts[i] != bit:
                ok = False
                break
            base |= bit << i
        if not ok:
            continue
        for x0 in (0, 1):
            for y0 in (0, 1):
                a = tab[base | (x0 << ip) | (y0 << iq)]
                b = tab[base | ((1 - x0) << ip) | ((1 - y0) << iq)]
                if a != b:
                    continue
                if tab[base | (x0 << ip) | ((1 - y0) << iq)] != a:
                    ystat = True
                if tab[base | ((1 - x0) << ip) | (y0 << iq)] != a:
                    xstat = True
    return ystat, xstat


def classify_dir(tab, k, ip, iq, consts, fol):
    """as classify, on the (x0, y0) edges in fol only."""
    ystat = xstat = False
    others = [i for i in range(k) if i not in (ip, iq)]
    for m in range(1 << len(others)):
        base = 0
        ok = True
        for j, i in enumerate(others):
            bit = (m >> j) & 1
            if i in consts and consts[i] != bit:
                ok = False
                break
            base |= bit << i
        if not ok:
            continue
        for x0, y0 in fol:
            a = tab[base | (x0 << ip) | (y0 << iq)]
            b = tab[base | ((1 - x0) << ip) | ((1 - y0) << iq)]
            if a != b:
                continue
            if tab[base | (x0 << ip) | ((1 - y0) << iq)] != a:
                ystat = True
            if tab[base | ((1 - x0) << ip) | (y0 << iq)] != a:
                xstat = True
    return ystat, xstat


def lut_edge_map(cells, conns_of, c, pin_net):
    """{(din, dout)}: an edge din on the LUT input carrying pin_net can make the output move dout (+1 rise, -1 fall), for
    some stable state; a pin carrying the LUT's own output holds the output."""
    t, p, conns, dirs, src, mn = cells[c]
    if t == "INV":
        return {(1, -1), (-1, 1)}
    if not t.startswith("LUT"):
        return {(1, 1), (1, -1), (-1, 1), (-1, -1)}
    k = int(t[3]); ins = lut_inputs(t, conns); tab = init_bits(p, k); out = conns["O"][0]
    pins = [i for i, (pn, n) in enumerate(ins) if n == pin_net]
    fb = [i for i, (pn, n) in enumerate(ins) if n == out]
    res = set()
    for m in range(1 << k):
        if any(isinstance(n, str) and ((m >> i) & 1) != (1 if n == "c1" else 0) for i, (pn, n) in enumerate(ins)):
            continue
        if any(((m >> i) & 1) != tab[m] for i in fb):
            continue
        b = [(m >> i) & 1 for i in pins]
        if len(set(b)) != 1:
            continue
        m2 = m
        for i in pins:
            m2 ^= 1 << i
        o = tab[m]
        for _ in range(4):
            v = tab[m2]
            for i in fb:
                m2 = (m2 & ~(1 << i)) | (v << i)
        o2 = tab[m2]
        if o2 != o:
            res.add((1 if b[0] == 0 else -1, 1 if o2 > o else -1))
    return res


def settle(tab, m, fb):
    for _ in range(4):
        v = tab[m]
        for i in fb:
            m = (m & ~(1 << i)) | (v << i)
    return m


def classify_seq(tab, k, ip, iq, consts, fbpins, edges):
    """state-consistent: for each stable start and each (dx, dy) in edges, the output trace with x first vs y first.
    returns (y_first_differs, x_first_glitch)"""
    ybad = xbad = False
    for m in range(1 << k):
        if any(((m >> i) & 1) != v for i, v in consts.items()):
            continue
        if any(((m >> i) & 1) != tab[m] for i in fbpins):
            continue
        x0 = (m >> ip) & 1; y0 = (m >> iq) & 1
        for dx, dy in edges:
            if (dx == 1) != (x0 == 0) or (dy == 1) != (y0 == 0):
                continue
            o0 = tab[m]
            mx = settle(tab, m ^ (1 << ip), fbpins); ox1 = tab[mx]; mxy = settle(tab, mx ^ (1 << iq), fbpins); ox2 = tab[mxy]
            my = settle(tab, m ^ (1 << iq), fbpins); oy1 = tab[my]; myx = settle(tab, my ^ (1 << ip), fbpins); oy2 = tab[myx]
            tx = [o0, ox1, ox2]; ty = [o0, oy1, oy2]
            def pulses(tr):
                return tr[0] == tr[2] and tr[1] != tr[0]
            if oy2 != ox2 or (pulses(ty) and not pulses(tx)):
                ybad = True
            if pulses(tx):
                xbad = True
    return ybad, xbad


def main():
    d = json.load(open(sys.argv[1]))
    top = sys.argv[2]
    D = int(sys.argv[3]) if len(sys.argv) > 3 else 4
    cells, names = flatten(d, top)
    drv = {}
    for cn, (t, p, conns, dirs, src, mn) in cells.items():
        for pn, bits in conns.items():
            if dirs.get(pn) == "output" or (pn in OUTP and pn not in dirs):
                for b in bits:
                    drv[b] = cn
    # combinational fan-in of a net: the input nets of its driver, if the driver is combinational
    def fanin(n):
        c = drv.get(n)
        if c is None:
            return []
        t, p, conns, dirs, src, mn = cells[c]
        if t not in COMB:
            return []
        out = []
        for pn, bits in conns.items():
            if dirs.get(pn) == "input" or (pn not in OUTP and pn not in dirs):
                out += [b for b in bits if not isinstance(b, str)]
        return out
    def isrst(n):
        nm = best(names, n).split(".")[-1]
        return re.search(r"(^|_)(rst|reset)(_pl|_n|_q)?(\[\d+\])?$", nm) is not None

    def follows(x, y):
        """y's driver a LUT with x on a pin: the edges (x0, y0) for which x: x0 -> ~x0 makes y: y0 -> ~y0 for some state
        of the driver's other pins (its own output, if fed back, held at y0)."""
        c = drv.get(y)
        t, p, conns, dirs, src, mn = cells[c]
        if not t.startswith("LUT"):
            return None
        k = int(t[3]); ins = lut_inputs(t, conns); tab = init_bits(p, k)
        px = [i for i, (pn, n) in enumerate(ins) if n == x]
        if len(px) != 1:
            return None
        px = px[0]
        res = set()
        for m in range(1 << k):
            ok = True
            for i, (pn, n) in enumerate(ins):
                b = (m >> i) & 1
                if isinstance(n, str) and b != (1 if n == "c1" else 0):
                    ok = False
                if n == y and b != tab[m]:
                    ok = False      # fed back: the pin holds the current output
            if not ok:
                continue
            x0 = (m >> px) & 1
            y0 = tab[m]
            m2 = m ^ (1 << px)
            if tab[m2] != y0:
                res.add((x0, y0))
        return res

    print("\t".join(["G", "Gtype", "Gsrc", "Gmod", "pin_x", "x", "pin_y", "y", "depth", "path", "ystat", "xstat", "ystat_r", "xstat_r", "xmod", "xsrc", "yseq", "xseq", "rel", "site"]))
    nf = 0
    for cn, (t, p, conns, dirs, src, mn) in cells.items():
        if not t.startswith("LUT"):
            continue
        k = int(t[3])
        ins = lut_inputs(t, conns)
        tab = init_bits(p, k)
        consts = {}
        for i, (pn, n) in enumerate(ins):
            if isinstance(n, str):
                consts[i] = 1 if n == "c1" else 0
        gout = conns.get("O", [None])[0]
        live = [(i, n) for i, (pn, n) in enumerate(ins) if not isinstance(n, str) and n is not None]
        for iq, y in live:
            # backward BFS from y through comb cells, depth <= D, not through G's own output
            seen = {y: (0, None)}
            frontier = [y]
            for dep in range(1, D + 1):
                nxt = []
                for n in frontier:
                    for m in fanin(n):
                        if m == gout or m in seen:
                            continue
                        seen[m] = (dep, n)
                        nxt.append(m)
                frontier = nxt
            if y == gout or isrst(y):
                continue
            for ip, x in live:
                if ip == iq or x == y or x not in seen or isrst(x):
                    continue
                dep = seen[x][0]
                path = []
                n = x
                while n is not None and n != y:
                    n = seen[n][1]
                    if n is not None:
                        path.append(best(names, n))
                ys, xs = classify(tab, k, ip, iq, consts)
                # the edge relation x -> y along the shortest path
                chain = [x] + [m for m in pathnets] if False else None
                rel = {(1, 1), (-1, -1)}
                nets = [x]
                n = x
                while n != y:
                    n = seen[n][1]
                    nets.append(n)
                for a_, b_ in zip(nets, nets[1:]):
                    em = lut_edge_map(cells, None, drv[b_], a_)
                    rel = {(d0, d2) for (d0, d1) in rel for (e1, d2) in em if e1 == d1}
                fbp = [i for i, (pn, n2) in enumerate(ins) if n2 == gout]
                yb, xb = classify_seq(tab, k, ip, iq, consts, fbp, rel) if rel else (False, False)
                fol = follows(x, y) if dep == 1 else None
                site = ""
                sib = cn.rsplit("/", 1)[0] if "/O" in cn else None
                if sib and drv.get(y, "").rsplit("/", 1)[0] == sib:
                    site = "SAMESITE"
                elif sib and len(nets) > 1 and drv.get(nets[1], "").rsplit("/", 1)[0] == sib:
                    site = "SAMESITE"   # x enters the path through G's own shared pin: x is at G before y can move
                ysr = xsr = "-"
                if fol is not None:
                    ysr, xsr = classify_dir(tab, k, ip, iq, consts, fol)
                    ysr, xsr = str(int(ysr)), str(int(xsr))
                xd = drv.get(x); yd = drv.get(y)
                xsrc = cells[xd][4].split("|")[0] if xd else "port"
                xmod = cells[xd][5] if xd else "-"
                print("\t".join([cn, t, src.split("|")[0], mn, "I%d" % ip, best(names, x), "I%d" % iq, best(names, y),
                                 str(dep), " > ".join(path), str(int(ys)), str(int(xs)), ysr, xsr, xmod, xsrc,
                                 str(int(yb)), str(int(xb)), ",".join("%+d%+d" % e for e in sorted(rel)), site]))
                nf += 1
    print("# forks %d, cells %d" % (nf, len(cells)), file=sys.stderr)


if __name__ == "__main__":
    main()
