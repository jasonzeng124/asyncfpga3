#!/usr/bin/env python3
# census: wiring-only ops (shift by a constant, and/or with a constant, trunc / ext) whose result is FORKED to >= 2 fusable
# readers -- each such op is a handshake unit of its own today (fusion stops at a fork).
import sys, os, collections
sys.path.insert(0, '/tmp/bot/repo/bdc')
import emit
from hs import parse
SH = {"shrui", "shli", "shrsi"}; BIT = {"andi", "ori"}; RS = {"trunci", "extui", "extsi"}
for path in sys.argv[1:]:
    k = path.split('/')[-3]
    try:
        f = [f for f in parse.parse_module(open(path).read(), filename=path) if not f.is_declaration][0]
    except Exception as e:
        print(k, "PARSE-FAIL", e); continue
    prod = {}; cons = collections.defaultdict(list)
    for i, n in enumerate(f.nodes):
        for r in n.results: prod[r] = i
        for o in n.operands: cons[o].append(i)
    def isconst(v):
        p = prod.get(v); return p is not None and f.nodes[p].op == "constant"
    hits = []
    for i, n in enumerate(f.nodes):
        free = (n.op in SH and len(n.operands) > 1 and isconst(n.operands[1])) or \
               (n.op in BIT and any(isconst(o) for o in n.operands)) or n.op in RS
        if not free or not n.results: continue
        rd = cons.get(n.results[0], [])
        if len(rd) != 1 or f.nodes[rd[0]].op != "fork": continue
        outs = [c for r in f.nodes[rd[0]].results for c in cons.get(r, [])]
        fus = [c for c in outs if f.nodes[c].op in emit.FUSABLE_OPS]
        if len(fus) >= 2:
            hits.append("%s->fork%d(%d fusable: %s)" % (n.op, len(outs), len(fus), ",".join(sorted(f.nodes[c].op for c in fus))))
    print(k, len(hits), " ".join(hits))
