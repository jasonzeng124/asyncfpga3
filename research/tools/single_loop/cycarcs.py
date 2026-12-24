"""cycarcs.py GRAPHDIR... : the critical cycle's arcs into link lines (rdly / uack / us chains), per graph dir."""
import os, re, sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'eventgraph'))
import maxplus
from cycle_wire import load
CH = re.compile(r"\.(udly|rdly|uack|us)\.chain\.g\[(\d+)\]")
for d in sys.argv[1:]:
    nodes, arcs, P = load(d)
    lam, cyc = maxplus.mcr(len(nodes), arcs)
    print("==", d, P)
    for i in cyc:
        a = arcs[i]; cv = nodes[a["v"]]["cell"]
        if CH.search(cv) and 'udly' not in cv:
            print("  %-45s -> %-45s %5d" % (nodes[a["u"]]["cell"].replace('bridge_i.udut.',''), cv.replace('bridge_i.udut.',''), a["wire"] + a["arc"]))
