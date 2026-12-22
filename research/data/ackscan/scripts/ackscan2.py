#!/usr/bin/env python3
"""ackscan2.py FLAT_JSON TOP -- the wider scan: EVERY storage node X (link / pipe C nodes, fork / join / mux / merge
C-elements, latches, holds), not only link C nodes.  R = pins X reaches without crossing storage (a walk's level 0);
R' = the same with every arc OUT of an acknowledge net removed (a net bit one of whose names is a cell's ack port:
...ack, ..._ack, ack_in, ack_out, ack0/1, z_ack, ...).  R minus R' is what a walk launched at X reaches only through
an acknowledge.  Flagged when it holds a DATA pin: a bd_latch D pin (I0 / I3 of a .lat/.ucap latch), a steer or mux
select (<steer>.u/I1, <mux>.uj0|uj1/I2), a bd_datamux pin, or a flop / RAM data pin.  A latch reached only on its
enable through an ack (a load's capture latch) crosses storage before any data moves: listed apart.
Graph as ackscan.py (imported)."""
import re, sys, json
sys.path.insert(0, __import__("os").path.dirname(__file__))
from ackscan import build, inst, RE_BD_LATCH
RE_ACK = re.compile(r"(^|[._])ack(_in|_out|\d+)?$|_ack(\d+)?$")


def main():
    path, top = sys.argv[1], sys.argv[2]
    edges, back, stops, types, drv = build(path, top)
    m = json.load(open(path))["modules"][top]
    ackbits, reqbits = set(), set()
    for n, nn in m["netnames"].items():
        if RE_ACK.search(n):
            ackbits.update(b for b in nn["bits"] if not isinstance(b, str))
        if re.search(r"req", n):
            reqbits.update(b for b in nn["bits"] if not isinstance(b, str))
    ackbits -= reqbits          # a sink's ack IS its request (bd_snk: assign ack = req): a request net, not an ack
    # driver pins of ack bits
    ackdrv = set()
    bitdrv = {}
    for cn, c in m["cells"].items():
        if c["type"] == "$scopeinfo":
            continue
        dirs = c.get("port_directions", {})
        for port, bits in c["connections"].items():
            if dirs.get(port) == "output":
                for i, b in enumerate(bits):
                    if b in ackbits:
                        ackdrv.add(f"{cn}/{port}" if len(bits) == 1 else f"{cn}/{port}[{i}]")

    def reach(x, cut):
        seen, st = {x}, [x]
        while st:
            u = st.pop()
            if u != x and u in stops:
                continue
            if cut and u in ackdrv:
                continue
            for d, _ in edges.get(u, ()):
                if d not in seen:
                    seen.add(d)
                    st.append(d)
        return seen

    def dataish(p):
        i, port = p.rpartition("/")[0], p.rpartition("/")[2]
        if RE_BD_LATCH.search(i):
            return port in ("I0", "I3")
        if re.search(r"\.u$", i) and re.search(r"^ucond_br\d+\.u$|_steer\w*\.u$", i):
            return port == "I1"
        if re.search(r"\.uj[01]$", i):
            return port == "I2"
        if ".udat" in i:
            return True
        t = types.get(i, "")
        if t.startswith("FD") or t.startswith("RAMB"):
            return not port.startswith("C")
        return False

    nstop = sorted({inst(s) for s in stops})
    print(f"# {path} top {top}: {len(nstop)} storage cells scanned")
    print("X\tdata_pins_only_via_ack\tunits\tlatch_EN_only_via_ack(units)\tack_nonstorage_cells")
    for xi in nstop:
        outs = sorted(s for s in stops if inst(s) == xi)
        for x in outs:
            r = reach(x, False)
            if not (r & ackdrv):
                continue
            r2 = reach(x, True)
            # the ack drivers X itself owns stay walkable in R' only up to themselves: cut means not expanded
            only = r - r2
            dp = sorted(p for p in only if dataish(p))
            en = sorted({inst(p).split(".")[0] for p in only if RE_BD_LATCH.search(inst(p)) and p.endswith("/I1")})
            ns = sorted({inst(p) for p in only if p in edges and p not in stops and any(
                inst(q) == inst(p) and q not in stops for q, _ in edges.get(p, ()))})
            if dp or en:
                print("\t".join([x, ",".join(dp[:12]) + (" ..(%d)" % len(dp) if len(dp) > 12 else ""),
                                 ",".join(sorted({inst(p).split(".")[0] for p in dp})), ",".join(en),
                                 ",".join(ns[:6]) + (" ..(%d)" % len(ns) if len(ns) > 6 else "")]))


if __name__ == "__main__":
    main()
