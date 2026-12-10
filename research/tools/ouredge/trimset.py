#!/usr/bin/env python3
"""trimset.py -- line-length bookkeeping for the knife-edge ladder (research/tools/ouredge/).
  trimset.py sizes SIZES TRIMS            -> the sizes.vh of the route as it stands (SIZES with every MACRO=LEN of TRIMS)
  trimset.py merge SIZES TRIMS PROPOSAL   -> TRIMS updated by every line PROPOSAL (a corner_audit sizes.vh) moves,
                                             one MACRO=LEN per line that differs from SIZES (the built length), sorted
  trimset.py diff SIZES TRIMS_A TRIMS_B   -> one line per macro whose length differs between A and B: MACRO a -> b"""
import re, sys

def rd_vh(p):
    return {m.group(1): int(m.group(2)) for m in (re.match(r"`define\s+(\S+)\s+(\d+)", l) for l in open(p)) if m}

def rd_tr(p):
    out = {}
    for t in open(p).read().split():
        k, v = t.split("=")
        out[k] = int(v)
    return out

def eff(sizes, tr):
    e = dict(sizes)
    for k, v in tr.items():
        if k not in e:
            sys.exit("trimset: %s is not a line of the sizes" % k)
        if v > e[k] or v < 1:
            sys.exit("trimset: %s=%d outside 1..%d (its built length)" % (k, v, e[k]))
        e[k] = v
    return e

cmd = sys.argv[1]
if cmd == "sizes":
    sz, tr = rd_vh(sys.argv[2]), rd_tr(sys.argv[3])
    e = eff(sz, tr)
    for l in open(sys.argv[2]):
        m = re.match(r"`define\s+(\S+)\s+(\d+)", l)
        print("`define %s %d" % (m.group(1), e[m.group(1)]) if m else l.rstrip("\n"))
elif cmd == "merge":
    sz, tr, pr = rd_vh(sys.argv[2]), rd_tr(sys.argv[3]), rd_vh(sys.argv[4])
    e = eff(sz, tr)
    for k, v in pr.items():
        if k in e:
            e[k] = v
    eff(sz, {k: v for k, v in e.items() if v != sz[k]})   # every length within 1..N
    for k in sorted(e):
        if e[k] != sz[k]:
            print("%s=%d" % (k, e[k]))
elif cmd == "diff":
    sz = rd_vh(sys.argv[2]); a = eff(sz, rd_tr(sys.argv[3])); b = eff(sz, rd_tr(sys.argv[4]))
    for k in sorted(sz):
        if a[k] != b[k]:
            print("%s %d -> %d (built %d)" % (k, a[k], b[k], sz[k]))
else:
    sys.exit(__doc__)
