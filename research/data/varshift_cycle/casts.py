#!/usr/bin/env python3
# census: fusable -> (trunci|extui|extsi)+ -> fusable edges, i.e. region boundaries a width cast makes today
import sys, collections
sys.path.insert(0, '/tmp/bot/repo/bdc')
import emit
from hs import parse
RS = {"trunci", "extui", "extsi"}
for path in sys.argv[1:]:
    k = path.split('/')[-3]
    f = [f for f in parse.parse_module(open(path).read(), filename=path) if not f.is_declaration][0]
    prod = {}; cons = collections.defaultdict(list)
    for i, n in enumerate(f.nodes):
        for r in n.results: prod[r] = i
        for o in n.operands: cons[o].append(i)
    hits = collections.Counter(); ncast = sum(1 for n in f.nodes if n.op in RS)
    for i, n in enumerate(f.nodes):
        if n.op not in emit.FUSABLE_OPS or not n.results: continue
        v = n.results[0]; chain = []
        while True:
            rd = cons.get(v, [])
            if len(rd) != 1 or f.nodes[rd[0]].op not in RS: break
            chain.append(f.nodes[rd[0]].op); v = f.nodes[rd[0]].results[0]
        if not chain: continue
        rd = cons.get(v, [])
        if len(rd) == 1 and f.nodes[rd[0]].op in emit.FUSABLE_OPS:
            hits["%s>%s>%s" % (n.op, ">".join(chain), f.nodes[rd[0]].op)] += 1
    print("%-18s casts %2d  cut edges %2d  %s" % (k, ncast, sum(hits.values()), " ".join("%s x%d" % kv for kv in sorted(hits.items()))))
