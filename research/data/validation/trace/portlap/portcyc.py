#!/usr/bin/env python3
"""portcyc.py GRAPHDIR... : print the critical cycle's arcs that touch a memory port instance (umem_controller*_uport),
in cycle order, with the arc weight and the head node's polarity -- to see which port parts (tree, RAM lines, ack
ctree, host phase) a critical cycle crosses. Read-only; uses research/tools/eventgraph's loader (pass its dir in
EG=...)."""
import os, sys
sys.path.insert(0, os.environ["EG"])
import maxplus
from cycle_wire import load, inst_of
for d in sys.argv[1:]:
    nodes, arcs, P = load(d)
    lam, cyc = maxplus.mcr(len(nodes), arcs)
    print("==", os.path.basename(d.rstrip("/")), "period %.0f ps" % lam, "arcs", len(cyc))
    for i in cyc:
        a = arcs[i]; u, v = nodes[a["u"]], nodes[a["v"]]
        if "_uport" in v["cell"] or "_uport" in u["cell"]:
            print("  %6.0f  %-60s -> %s" % (a["w"], u.get("cell", "")[-60:], {k: v[k] for k in v if k != "cell"}, ) , v["cell"][-70:])
