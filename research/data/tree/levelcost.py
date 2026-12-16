#!/usr/bin/env python3
"""levelcost.py SDF [SDF ...] -- what one level of bdc's arbiter tree adds to an access, read off a routed SDF.

A tree port (bdc/mem.py _emit_port_arb_tree) is bd_arbiters uarb0 .. uarb{N-2}; uarb0 is the root. An inner arbiter X
sits between its slots and its parent P. Per four-phase access through X, X adds two arcs per edge:

  request  X.ustate$LUT5 (r -> R0, the max IOPATH over its pins) + the net X.R0 -> P.ustate$LUT5 (P's R0 LUT)
  acknowl. the net P.ua{1,2}.u/O6 (P's A_i) -> X.ua{1,2}.u (X's A0 into its C-elements) + that C-element's IOPATH

and the return to zero takes the same arcs again (the SDF's rise and fall triplets are equal here, checked below), so
one level adds 2 x (request + acknowledge) to every access that passes it. Only the larger of the two child C-elements
is counted (the longer number). Values are the SDF's min:typ:max columns in ps.

The SDF is the routed design's (runs/r/<route>/xray.sdf, built from the bitstream, or nextpnr's). Prints one line per
inner arbiter per route, then the mean and range over every line."""
import re, sys

NET = re.compile(r'\(INTERCONNECT (\S+) (\S+) \(([\d.:]+)\) \(([\d.:]+)\)\)')
CELL = re.compile(r'\(CELL\s*\(CELLTYPE "[^"]+"\)\s*\(INSTANCE ([^)]+)\)(.*?)(?=\(CELL\s*\(CELLTYPE|\Z)', re.S)
IOP = re.compile(r'\(IOPATH (\S+) (\S+) \(([\d.:]+)\) \(([\d.:]+)\)\)')


def trip(s):
    return [float(x) for x in s.split(':')]


def one(path):
    t = open(path).read()
    nets = []
    for m in NET.finditer(t):
        r, f = trip(m.group(3)), trip(m.group(4))
        assert r == f, (path, m.group(0))   # rise == fall, so the return to zero costs the same
        nets.append((m.group(1), m.group(2), r))
    lut = {}
    for m in CELL.finditer(t):
        io = [trip(x[2]) for x in IOP.findall(m.group(2))]
        if io:
            lut[m.group(1).strip()] = [max(v[i] for v in io) for i in range(3)]
    ports = sorted({re.sub(r'\.uarb\d+\..*', '', a) for a, b, _ in nets if '_uport.uarb' in a})
    out = []
    for port in ports:
        arbs = sorted({int(x) for x in re.findall(re.escape(port) + r'\.uarb(\d+)\.', t)})
        for x in arbs:
            X = f'{port}.uarb{x}.'
            # X's parent: the arbiter whose R0 LUT X's R0 drives
            par = [(b, d) for a, b, d in nets if a == X + 'ustate\\$LUT5/O5' and '.uarb' in b
                   and b.startswith(port) and 'ustate\\$LUT5/' in b]
            if not par:
                continue
            pnet = par[0][1]
            P = par[0][0].split('ustate')[0]
            req = [lut[X + 'ustate\\$LUT5'][i] + pnet[i] for i in range(3)]
            acks = []
            for c in ('ua1.u', 'ua2.u'):
                into = [d for a, b, d in nets if a.startswith(P + 'ua') and a.endswith('/O6') and b.startswith(X + c + '/')]
                if into:
                    acks.append([max(d[i] for d in into) + lut[X + c][i] for i in range(3)])
            ack = [max(a[i] for a in acks) for i in range(3)]
            lvl = [2 * (req[i] + ack[i]) for i in range(3)]
            out.append((path, port.split('.')[-1], f'uarb{x}', P.split('.')[-2], req, ack, lvl))
    return out


def f3(v):
    return ':'.join(f'{x:.0f}' for x in v)


rows = []
for p in sys.argv[1:]:
    for r in one(p):
        rows.append(r)
        print(f'{r[0]}  {r[1]} {r[2]} (parent {r[3]}): request {f3(r[4])}  ack {f3(r[5])}  per access 2x(req+ack) {f3(r[6])}')
if rows:
    for i, name in enumerate(('min', 'typ', 'max')):
        v = [r[6][i] for r in rows]
        print(f'{name}: one level adds {sum(v) / len(v):.0f} ps per access (range {min(v):.0f} .. {max(v):.0f}, {len(v)} arbiter(s))')
