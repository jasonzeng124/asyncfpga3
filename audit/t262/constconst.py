#!/usr/bin/env python3
"""T262: fusable ops whose every operand is a `constant` (the case compute_fusion's safety net un-folds into an
undriven channel).  constconst.py RS MLIR...  -- prints file and op per hit, then a count."""
import sys
sys.path.insert(0, sys.argv[1] + '/bdc'); sys.path.insert(0, sys.argv[1])
import emit
from hs import parse
hits = files = 0
for p in sys.argv[2:]:
    try:
        fs = [f for f in parse.parse_module(open(p).read(), filename=p) if not f.is_declaration]
    except Exception:
        continue
    files += 1
    for f in fs:
        prod = {r: n for n in f.nodes for r in n.results}
        for n in f.nodes:
            if n.op in emit._FUSABLE_CHANS and n.operands and all(o in prod and prod[o].op == 'constant' for o in n.operands):
                hits += 1; print('HIT', p, n.op, n.results[:1])
print('files', files, 'hits', hits)
