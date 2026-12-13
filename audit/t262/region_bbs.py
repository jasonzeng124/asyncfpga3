#!/usr/bin/env python3
"""T262: do fused regions span basic blocks?  region_bbs.py RS AUTO_MLIR... -- per file: regions, multi-BB regions
(members' handshake.bb), and any 1-operand merge / br between members' producers (env: the arm's BDC_ switches)."""
import sys
sys.path.insert(0, sys.argv[1] + '/bdc'); sys.path.insert(0, sys.argv[1])
import emit
from hs import parse
tot = multi = 0
for path in sys.argv[2:]:
    try:
        f = [f for f in parse.parse_module(open(path).read(), filename=path) if not f.is_declaration][0]
        plan = emit.compute_fusion(f)
    except Exception as e:
        print("SKIP", path, type(e).__name__); continue
    for reg in plan.anchor_region.values():
        ids = list(reg.node_ids)
        if len(ids) < 2: continue
        tot += 1
        bbs = {emit._ring_bb(f.nodes[i]) for i in ids}
        if len(bbs) > 1:
            multi += 1; print("MULTI-BB", path, len(ids), sorted(map(str, bbs)))
print("regions", tot, "multi-bb", multi)
