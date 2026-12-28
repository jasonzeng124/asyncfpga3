#!/usr/bin/env python3
"""ackscan.py FLAT_JSON TOP -- divack's (M)-site scan, generalised, on a kernel's flattened RTL netlist.

The netlist: bdc/emit.py --no-top --host-mem of the fixture under the spec's BDC env, every top DELAY_* parameter
set to 1 (so every bd_delay is a real element and a link's uack / rdly / latch outputs are distinct nets), read by
yosys with cells/rtl and the xilinx primitives as blackboxes, keep_hierarchy dropped, flattened (scan_kernel.sh).

Graph (as cells/verify/tighten.py builds it from an SDF, minus delays): an arc from every net driver pin to every
sink pin of that net bit; inside a cell, LUT* / LUT6_2: every input -> every output; yosys $-cells: bitwise ops per
bit, everything else every input bit -> every output bit; flops / RAM / DSP: clock -> outputs only (DSP48E1: every
input -> every output); storage nodes = every output of a cell one of whose outputs feeds one of its own inputs
(tighten.storage_nodes, with a bd_c2n_split read as one C node, as canon_routed_cells does).

For every link (or pipe stage) controller C node c = <L>.ctl.u.u/O6 (corner_audit RE_CNODE), the scan is
corner_audit.ack_cut()'s, with no restriction on the cell kind:
  - L's latches: the bd_latch cells (tighten RE_BD_LATCH) c drives on I1; D pins: their other inputs that are not
    fed only by constants or their own outputs (tighten.latch_data_pins);
  - cone: pins that reach a D pin without crossing storage;
  - reach: pins of L reached from c without crossing storage;
  - (M) SITES: arcs from a reach pin into a pin outside L that is in the cone (or a D pin).
And, wider, every ACK EXIT: an arc from L's ack line (<L>.uack.*, or c itself if there is no uack) into a pin outside
L, with the storage-free forward cone of that pin (what a walk launched at c reaches at level 0 through L's ack):
its non-storage cells, and the D / select / enable pins it reaches.
Output: one TSV row per C node with an (M) site or a non-storage ack reader."""
import json, re, sys
from collections import defaultdict

RE_CNODE = re.compile(r"^(?P<l>.+)\.ctl\.(?:u\.u|ub)$")
RE_BD_LATCH = re.compile(r"\.(?:lat|ucap)\.(?:pair\[\d+\]|odd)\.u$")
BITWISE = {"$and", "$or", "$xor", "$xnor", "$not", "$mux", "$pos", "$neg", "$bweqx", "$bwmux", "$_AND_", "$_OR_",
           "$_NOT_", "$_MUX_", "$_XOR_"}
CLOCKED = {"FDRE": ["C"], "FDSE": ["C"], "FDCE": ["C"], "FDPE": ["C"], "LDCE": ["G", "D"], "LDPE": ["G", "D"],
           "RAMB18E1": ["CLKARDCLK", "CLKBWRCLK"], "RAMB36E1": ["CLKARDCLK", "CLKBWRCLK"], "$dff": ["CLK"],
           "$adff": ["CLK", "ARST"], "$dffe": ["CLK"], "$sdff": ["CLK"]}


def pin(cell, port, i, width):
    return f"{cell}/{port}" if width == 1 else f"{cell}/{port}[{i}]"


def build(path, top):
    m = json.load(open(path))["modules"][top]
    drv, sinks = {}, defaultdict(list)
    outs_of, ins_of, types = defaultdict(list), defaultdict(list), {}
    edges = defaultdict(list)
    for pname, p in m["ports"].items():
        for i, b in enumerate(p["bits"]):
            if isinstance(b, str):
                continue
            pn = pin("PORT", pname, i, len(p["bits"]))
            (drv.__setitem__(b, pn) if p["direction"] == "input" else sinks[b].append(pn))
    for cn, c in m["cells"].items():
        t = c["type"]
        if t == "$scopeinfo":
            continue
        types[cn] = t
        dirs = c.get("port_directions", {})
        cin, cout = {}, {}
        for port, bits in c["connections"].items():
            d = dirs.get(port)
            if d is None:
                d = "output" if port in ("O", "O5", "O6", "Y", "Q", "Z") else "input"
            for i, b in enumerate(bits):
                pn = pin(cn, port, i, len(bits))
                if d == "output":
                    cout[pn] = (port, i)
                    if not isinstance(b, str):
                        drv[b] = pn
                else:
                    cin[pn] = (port, i)
                    if not isinstance(b, str):
                        sinks[b].append(pn)
        outs_of[cn] = list(cout)
        ins_of[cn] = list(cin)
        # cell arcs
        if t in CLOCKED:
            ck = set(CLOCKED[t])
            for ip, (port, i) in cin.items():
                if port in ck:
                    for op in cout:
                        edges[ip].append((op, 1))
        elif t in BITWISE:
            for ip, (port, i) in cin.items():
                for op, (oport, oi) in cout.items():
                    if port == "S" or oi == i:
                        edges[ip].append((op, 1))
        else:
            for ip in cin:
                for op in cout:
                    edges[ip].append((op, 1))
    for b, s in sinks.items():
        d = drv.get(b)
        if d is None:
            continue
        for x in s:
            edges[d].append((x, 0))
    # storage: a cell whose output feeds its own input (bd_c2n_split: O5 loops, O6 is the node -> both are storage)
    stops = set()
    for cn, outs in outs_of.items():
        selfloop = any(x.rpartition("/")[0] == cn for o in outs for x, _ in edges.get(o, ()))
        if selfloop:
            stops.update(outs)
    back = defaultdict(set)
    for s, lst in edges.items():
        for d, _ in lst:
            back[d].add(s)
    return edges, back, stops, types, drv


def inst(p):
    return p.rpartition("/")[0]


def scan(edges, back, stops, types):
    rows = []
    cnodes = sorted(cn for cn in types if RE_CNODE.match(cn))
    for cn in cnodes:
        L = RE_CNODE.match(cn).group("l")
        c = cn + "/O6"
        if c not in stops:
            continue
        own = lambda p: inst(p) == L or inst(p).startswith(L + ".")
        en = [d for d, _ in edges.get(c, ()) if RE_BD_LATCH.search(inst(d)) and d.endswith("/I1")]
        linsts = {inst(p) for p in en}
        dpins = set()
        for li in linsts:
            for ip in (li + "/I0", li + "/I3"):
                drivers = back.get(ip, ())
                if drivers and not all(inst(s) == li for s in drivers):
                    dpins.add(ip)
        cone, stack = set(), list(dpins)
        while stack:
            x = stack.pop()
            for u in back.get(x, ()):
                if u not in cone:
                    cone.add(u)
                    if u not in stops:
                        stack.append(u)
        reach, stack, entries = {c}, [c], []
        while stack:
            u = stack.pop()
            for d, _ in edges.get(u, ()):
                if own(d):
                    if d not in reach and d not in stops:
                        reach.add(d)
                        stack.append(d)
                elif d in cone or d in dpins:
                    entries.append((u, d))
        # ack exits: arcs from L's ack line (L.uack.*; c itself when L has no uack) to outside L
        ackp = [p for p in reach if inst(p).startswith(L + ".uack.")] or [c]
        exits = [(u, d) for u in ackp for d, _ in edges.get(u, ()) if not own(d)]
        fwd, stack = set(), [d for _, d in exits]
        fwd.update(stack)
        while stack:
            u = stack.pop()
            if u in stops:
                continue
            for d, _ in edges.get(u, ()):
                if d not in fwd and not own(d):
                    fwd.add(d)
                    stack.append(d)
        # non-storage cells the ack reaches (their outputs are walked on at level 0)
        nonst = sorted({inst(p) for p in fwd if p in edges and inst(p) and not any(o in stops for o, _ in [(p, 0)])
                        and any(q not in stops for q, _ in edges.get(p, ()) if inst(q) == inst(p))})
        latch_d = sorted({p for p in fwd if RE_BD_LATCH.search(inst(p)) and (p.endswith("/I0") or p.endswith("/I3"))})
        latch_en = sorted({p for p in fwd if RE_BD_LATCH.search(inst(p)) and p.endswith("/I1")})
        stopped = sorted({inst(p) for p in fwd if p in stops})
        if entries or nonst:
            rows.append(dict(L=L, n_D=len(dpins), sites=sorted({(inst(u), d) for u, d in entries}),
                             exits=sorted({d for _, d in exits}), nonstorage=nonst, latch_d=latch_d,
                             latch_en=latch_en, storage_hit=stopped))
    return cnodes, rows


def main():
    path, top = sys.argv[1], sys.argv[2]
    edges, back, stops, types, drv = build(path, top)
    cnodes, rows = scan(edges, back, stops, types)
    tops = lambda xs: sorted({x.split(".")[0].split("/")[0] for x in xs})
    print(f"# {path} top {top}: {len(types)} cells, {len(stops)} storage pins, {len(cnodes)} C nodes, "
          f"{sum(1 for r in rows if r['sites'])} with an (M) site, {len(rows)} with a non-storage ack reader")
    print("L\tMsites\tMsite_cells\tack_nonstorage_units\tack_nonstorage_cells\tlatchD_reached(units)\t"
          "latchEN_reached(units)\tstorage_reached(units)")
    for r in rows:
        print("\t".join([r["L"], str(len(r["sites"])),
                         ",".join(sorted({inst(d) for _, d in r["sites"]}))[:300],
                         ",".join(tops(r["nonstorage"])), ",".join(r["nonstorage"])[:400],
                         ",".join(tops(r["latch_d"])), ",".join(tops(r["latch_en"])),
                         ",".join(tops(r["storage_hit"]))[:300]]))


if __name__ == "__main__":
    main()
