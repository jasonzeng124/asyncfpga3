#!/usr/bin/env python3
"""T258: every order-sensitive fork of a ROUTED bench (nextpnr routed JSON + its SDF), with the two paths' delays.

The routed JSON is flat and logical (SLICE_LUTX keep their logical INIT; X_ORIG_PORT_Ak names the logical pin; a LUT6_2 is
two cells NAME$LUT6 / NAME$LUT5 on one site).  Forks are found and classified exactly as forks.py does (its functions are
imported).  For each fork:  direct = x's driver -> G (one interconnect arc), derived = x's driver -> ... -> y -> G
(interconnect + cell arcs along the shortest path), margin = derived - direct, at the SDF's corner (nextpnr writes one).

usage: measure.py ROUTED.json ROUTE.sdf [D] > margins.tsv
"""
import json, re, sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import forks as F

COMBT = {"SELMUX2_1", "CARRY4"}


def load(path):
    d = json.load(open(path))
    top = [m for m in d["modules"].values() if m.get("attributes", {}).get("top")][0]
    names = {}
    for nn, nd in top["netnames"].items():
        for i, b in enumerate(nd["bits"]):
            names.setdefault(b, []).append(nn + ("[%d]" % i if len(nd["bits"]) > 1 else ""))
    cells = {}       # logical: name -> (type, params, conns, dirs, src, mod)
    phys = {}        # name -> {logical pin: physical pin}
    for cn, c in top["cells"].items():
        t = c["type"]; a = c.get("attributes", {}); conns = c["connections"]
        if t == "SLICE_LUTX":
            init = c["parameters"].get("INIT", "0")
            k = max(0, (len(init) - 1).bit_length())
            lc = {}; pm = {}
            for pa, lp in a.items():
                if pa.startswith("X_ORIG_PORT_A") and pa[len("X_ORIG_PORT_"):] in conns:
                    pp = pa[len("X_ORIG_PORT_"):]
                    lc[lp] = conns[pp]; pm[lp] = pp
            outp = "O6" if "O6" in conns else "O5"
            if k == 0:
                continue
            for i in range(k):
                lc.setdefault("I%d" % i, ["0"])
            lc["O"] = conns[outp]; pm["O"] = outp
            dirs = {**{"I%d" % i: "input" for i in range(k)}, "O": "output"}
            cells[cn] = ("LUT%d" % k, {"INIT": int(init, 2)}, lc, dirs, "", a.get("NEXTPNR_BEL", ""))
            phys[cn] = pm
        elif t in COMBT:
            dirs = c.get("port_directions", {})
            cells[cn] = ("CARRY4" if t == "CARRY4" else "MUXF7", {}, conns, dirs, "", "")
            phys[cn] = {p: p for p in conns}
        else:
            dirs = c.get("port_directions", {})
            cells[cn] = (t, {}, conns, dirs, "", "")
            phys[cn] = {p: p for p in conns}
    return cells, names, phys


RE_INST = re.compile(r"\(INSTANCE\s+(\S*?)\)")
RE_IO = re.compile(r"\(IOPATH\s+(\S+)\s+(\S+)\s+\((\d+):(\d+):(\d+)\)")
RE_IC = re.compile(r"\(INTERCONNECT\s+(\S+)\s+(\S+)\s+\((\d+):(\d+):(\d+)\)")


def unesc(s):
    return s.replace("\\", "")


def load_sdf(path):
    io, ic = {}, {}
    inst = None
    for line in open(path):
        m = RE_INST.search(line)
        if m:
            inst = unesc(m.group(1)); continue
        m = RE_IC.search(line)
        if m:
            s, d = unesc(m.group(1)), unesc(m.group(2))
            ic[(s, d)] = int(m.group(5)); continue
        m = RE_IO.search(line)
        if m and inst:
            io[(inst, m.group(1), m.group(2))] = int(m.group(5))
    return io, ic


def main():
    cells, names, phys = load(sys.argv[1])
    io, ic = load_sdf(sys.argv[2])
    D = int(sys.argv[3]) if len(sys.argv) > 3 else 4
    drv = {}
    for cn, (t, p, conns, dirs, src, mn) in cells.items():
        for pn, bits in conns.items():
            if dirs.get(pn) == "output":
                for b in bits:
                    drv[b] = (cn, pn)
    COMB = {"LUT1", "LUT2", "LUT3", "LUT4", "LUT5", "LUT6", "MUXF7", "CARRY4"}

    def best(n):
        c = names.get(n, [])
        pub = [x for x in c if "$" not in x.split(".")[-1]]
        pool = pub or c or ["#%d" % n]
        return min(pool, key=lambda s: (s.count("."), len(s)))

    def isrst(n):
        nm = best(n).split(".")[-1]
        return re.search(r"(^|_)(rst|reset|aresetn)(_pl|_n|_q)?(\[\d+\])?$", nm) is not None

    def fanin(n):
        c = drv.get(n)
        if c is None or cells[c[0]][0] not in COMB:
            return []
        t, p, conns, dirs, src, mn = cells[c[0]]
        return [b for pn, bits in conns.items() if dirs.get(pn) == "input" for b in bits if not isinstance(b, str)]

    def arc(n, sink, lpin):
        """interconnect from net n's driver to cell sink's logical pin lpin."""
        dc, dp = drv[n]
        s = "%s/%s" % (dc, phys[dc].get(dp, dp)); d = "%s/%s" % (sink, phys[sink].get(lpin, lpin))
        return ic.get((s, d))

    def cellarc(c, lpin):
        t = cells[c][0]
        outp = phys[c].get("O", "O")
        v = io.get((c, phys[c].get(lpin, lpin), outp))
        if v is None:   # take the worst arc of the cell into its output
            vs = [x for (ci, a, b), x in io.items() if ci == c]
            v = max(vs) if vs else None
        return v

    def pin_of(c, n):
        for pn, bits in cells[c][2].items():
            if cells[c][3].get(pn) == "input" and n in bits:
                return pn
        return None
    em_cache = {}
    print("\t".join(["G", "pin_x", "x", "pin_y", "y", "depth", "yseq", "xseq", "rel", "site", "direct", "derived", "margin",
                     "path"]))
    for cn, (t, p, conns, dirs, src, mn) in cells.items():
        if not t.startswith("LUT"):
            continue
        k = int(t[3]); ins = F.lut_inputs(t, conns); tab = F.init_bits(p, k)
        consts = {i: (1 if n == "1" else 0) for i, (pn, n) in enumerate(ins) if isinstance(n, str)}
        gout = conns["O"][0]
        live = [(i, n) for i, (pn, n) in enumerate(ins) if not isinstance(n, str)]
        fbp = [i for i, (pn, n) in enumerate(ins) if n == gout]
        for iq, y in live:
            if y == gout or isrst(y):
                continue
            seen = {y: (0, None)}; frontier = [y]
            for dep in range(1, D + 1):
                nxt = []
                for n in frontier:
                    for m in fanin(n):
                        if m == gout or m in seen:
                            continue
                        seen[m] = (dep, n); nxt.append(m)
                frontier = nxt
            for ip, x in live:
                if ip == iq or x == y or x not in seen or isrst(x) or x not in drv:
                    continue
                nets = [x]; n = x
                while n != y:
                    n = seen[n][1]; nets.append(n)
                rel = {(1, 1), (-1, -1)}
                ok = True
                for a_, b_ in zip(nets, nets[1:]):
                    dc = drv[b_][0]
                    em = F.lut_edge_map(cells, None, dc, a_) if cells[dc][0].startswith("LUT") else {(1, 1), (1, -1), (-1, 1), (-1, -1)}
                    rel = {(d0, d2) for (d0, d1) in rel for (e1, d2) in em if e1 == d1}
                if not rel:
                    continue
                yb, xb = F.classify_seq(tab, k, ip, iq, consts, fbp, rel)
                if not (yb or xb):
                    continue
                base = lambda c: re.sub(r"\$LUT[56]$", "", c)
                site = ""
                if base(drv[y][0]) == base(cn) and drv[y][0] != cn:
                    site = "SAMESITE"
                elif len(nets) > 1 and base(drv[nets[1]][0]) == base(cn) and drv[nets[1]][0] != cn:
                    site = "SAMESITE"
                direct = arc(x, cn, "I%d" % ip)
                der = 0; okd = True
                for a_, b_ in zip(nets, nets[1:]):
                    c2 = drv[b_][0]; lp = pin_of(c2, a_)
                    v1 = arc(a_, c2, lp); v2 = cellarc(c2, lp)
                    if v1 is None or v2 is None:
                        okd = False; break
                    der += v1 + v2
                v3 = arc(y, cn, "I%d" % iq)
                if v3 is None:
                    okd = False
                else:
                    der += v3
                mg = (der - direct) if (okd and direct is not None) else None
                print("\t".join([cn, "I%d" % ip, best(x), "I%d" % iq, best(y), str(len(nets) - 1), str(int(yb)), str(int(xb)),
                                 ",".join("%+d%+d" % e for e in sorted(rel)), site, str(direct), str(der if okd else None),
                                 str(mg), " > ".join(best(n) for n in nets[1:])]))


if __name__ == "__main__":
    main()
