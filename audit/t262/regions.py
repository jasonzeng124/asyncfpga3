#!/usr/bin/env python3
"""T262: the fused regions of one auto.mlir under the current env (bdc/emit.py compute_fusion): per multi-member region
its members, its external inputs (producer op) and outputs (reader op).  usage: regions.py RS AUTO_MLIR [SUBSTR]"""
import sys
sys.path.insert(0, sys.argv[1] + '/bdc'); sys.path.insert(0, sys.argv[1])
import emit
from hs import parse
f = [f for f in parse.parse_module(open(sys.argv[2]).read(), filename=sys.argv[2]) if not f.is_declaration][0]
nodes = f.nodes
name = lambda i: "%s:%s" % (nodes[i].op, nodes[i].results[0] if nodes[i].results else i)
plan = emit.compute_fusion(f)
prod = {r: i for i, n in enumerate(nodes) for r in n.results}
cons = {}
for i, n in enumerate(nodes):
    for o in n.operands: cons.setdefault(o, []).append(i)
regs = list(plan.anchor_region.values())
for reg in regs:
    ids = list(reg.node_ids)
    if len(ids) < 2: continue
    s = set(ids)
    ins = sorted({name(prod[o]) for i in ids for o in nodes[i].operands if o in prod and prod[o] not in s})
    outs = sorted({name(c) for i in ids for r in nodes[i].results for c in cons.get(r, []) if c not in s})
    txt = " ".join(name(i) for i in ids)
    if len(sys.argv) > 3 and sys.argv[3] not in txt + " ".join(ins + outs): continue
    print("REGION", len(ids), txt); print("   IN ", ins); print("   OUT", outs)
