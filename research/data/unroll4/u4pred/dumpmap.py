"""dumpmap.py FORM KERNEL CYCFILE: print each cycle unit with the fixture op it maps to (links: the channel's producer)."""
import sys
import os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import mlir

REPO = "/tmp/bot/repo"
form, k, cyc = sys.argv[1:4]
path = (REPO + "/cloud/fixtures/frontend/%s/comp/handshake_transformed.mlir" % k if form == "x2"
        else REPO + "/research/data/unroll4/fixtures/%s.mlir" % k)
ops, prod, cons = mlir.parse(path)
for l in open(cyc):
    f = l.split()
    if not f or not f[0].startswith("u"):
        continue
    u = f[0]
    if u.startswith("ulink_"):
        ref = mlir.channel_ref(u)
        p = prod.get(ref, "?")
        c = cons.get(ref, [])
        print("%-28s ch %-16s %s -> %s" % (u, ref, p, ",".join(c)))
    else:
        o = mlir.unit_op(u)
        op = ops.get(o)
        print("%-28s op %-16s %s" % (u, o, op["line"][:150] if op else "?? NOT IN FIXTURE"))
