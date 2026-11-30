#!/usr/bin/env python3
"""mk_template.py GRAPHDIR OUT -- an event-graph template for nextpnr's cycle-time criticality (NEXTPNR_ASYNC_GRAPH).

GRAPHDIR is research/tools/eventgraph/eventgraph.py's output (nodes.tsv, arcs.tsv, check.txt) for one route.  The
template keeps the graph's structure -- which net's event enables which, through which cell, with how many tokens --
and drops the placement: nextpnr puts its own wire delay on every arc it can map to a (net, sink cell) connection,
from the placement it is making or the route it has, and keeps the recorded wire on the rest.

Lines (tab separated):
  P   <period ps> <nodes> <arcs> <source>
  N   <id> <net name> [<alias> ...]            one per node: the net whose edge it is
  C   <id> <cell>                               the cell that drives that net (for npnr/tools/model_p.py; nextpnr
                                                reads it for NEXTPNR_ASYNC_RDISC)
  E   <id> <edge> <role>                        the node's edge (R / F) and its net's role (handshake / delay / logic),
                                                from eventgraph.py's nodes.tsv (NEXTPNR_ASYNC_RDISC; a binary that does
                                                not know E lines skips them)
  A   <u> <v> <tokens> <cell ps> <wire ps> <band> <sink cell>
      u's net enters <sink cell> (the cell that drives v's net); <cell ps> is the cell's own arc, at the band the
      graph was timed at; <band> is the band of the wire into <sink cell> (0.21 into a matched-delay element, the
      flow column's 0.288 elsewhere) -- nextpnr converts its own delays to the judge's units with it.
"""
import csv
import os
import re
import sys

CHAIN = re.compile(r"\.chain\.g\[\d+\]\.u$")


def main():
    d, out = sys.argv[1], sys.argv[2]
    nodes = list(csv.DictReader(open(os.path.join(d, "nodes.tsv")), delimiter="\t"))
    arcs = list(csv.DictReader(open(os.path.join(d, "arcs.tsv")), delimiter="\t"))
    m = re.search(r"period P = (\d+)", open(os.path.join(d, "check.txt")).read())
    P = int(m.group(1)) if m else 0
    with open(out, "w") as f:
        f.write("P\t%d\t%d\t%d\t%s\n" % (P, len(nodes), len(arcs), os.path.basename(os.path.normpath(d))))
        for i, n in enumerate(nodes):
            assert int(n["id"]) == i
            names = [n["name"]] + [a for a in (n.get("aliases") or "").split(",") if a and a != n["name"]]
            f.write("N\t%d\t%s\n" % (i, "\t".join(names)))
            f.write("C\t%d\t%s\n" % (i, n["cell"] or "-"))
            f.write("E\t%d\t%s\t%s\n" % (i, n.get("edge") or "-", n.get("role") or "-"))
        for a in arcs:
            v = int(a["v"])
            cell = nodes[v]["cell"] or "-"
            band = 0.21 if CHAIN.search(cell) else 0.288
            f.write("A\t%s\t%s\t%s\t%s\t%s\t%.3f\t%s\n" % (a["u"], a["v"], a["offset"], a["arc_ps"], a["wire_ps"],
                                                        band, cell))
    print("mk_template: P %d, %d nodes, %d arcs -> %s" % (P, len(nodes), len(arcs), out))


if __name__ == "__main__":
    main()
