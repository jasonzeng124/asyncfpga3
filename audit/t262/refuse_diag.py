#!/usr/bin/env python3
"""T262: which fusion stage puts both ends of a refused self-wait into one region.  usage: refuse_diag.py RS AUTO_MLIR
(env: the flow's BDC_ switches + BDC_TRIP_FUSE=1).  Wraps emit's stages; after each, reports for the pair named in the
EmitError whether they share a region, the region's member count and weighted size, and the fork's state."""
import sys, re
sys.path.insert(0, sys.argv[1] + '/bdc'); sys.path.insert(0, sys.argv[1])
import emit
from hs import parse
f = [f for f in parse.parse_module(open(sys.argv[2]).read(), filename=sys.argv[2]) if not f.is_declaration][0]
try:
    emit.compute_fusion(f); print("NO-REFUSAL"); sys.exit(0)
except emit.EmitError as e:
    msg = str(e)
print("MSG", msg[:300])
nm = {str(r).lstrip('%'): i for i, n in enumerate(f.nodes) for r in n.results[:1]}
labs = [x for x in re.findall(r':([\w.]+?)(?:#\d+)?(?: |$)', msg.split('result:')[1])]
ids = [nm[x] for x in labs if x in nm]
a, b = ids[0], ids[-1]
print("PAIR", a, f.nodes[a].op, b, f.nodes[b].op, "path ids", ids)
log = []
def wrap(name):
    fn = getattr(emit, name)
    def w(nodes, uf, *args, **kw):
        def st(tag):
            if a in uf.parent and b in uf.parent:
                ra, rb = uf.find(a), uf.find(b)
                mem = [i for i in uf.parent if uf.find(i) == ra]
                log.append("%-16s %s same=%s members=%d weight=%s" % (name, tag, ra == rb, len(mem), uf.size[ra]))
        st('before'); r = fn(nodes, uf, *args, **kw); st('after '); return r
    setattr(emit, name, w)
for n in ('_sibling_merge', '_absorb_forks', '_ring_merge'): wrap(n)
try: emit.compute_fusion(f)
except emit.EmitError: pass
print("\n".join(log))
