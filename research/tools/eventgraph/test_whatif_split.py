#!/usr/bin/env python3
"""test_whatif_split.py -- whatif.G reads a bd_c2n_split link C-element (flow v27) as the bd_c2n it replaces.

nextpnr names bd_c2n_split's halves <C>$LUT6 (q, every reader) and <C>$LUT5 (h, the hold loop: a sink in the event
graph, it drives only the site's own I2 pins).  whatif's lookups (node_of's DACK-0 fallback, depth, stage_cells, deco)
name the C node <C>; before the fold in G.__init__, node_of raised a ValueError on the $LUT6 name and search.py skipped
the candidate silently (audit T260: collatz s1-s3 on the farm, 55 -> 54 modelled).

Each case takes a committed bd_c2n graph, writes a copy with every link C node renamed <C>$LUT6 plus an h sink pair
<C>$LUT5 per C-element (net <link>...ctl.u.h, as in a v27 route's graph), and checks that every link channel lookup
(node_of on req_in / ack_in / req_out / ack_out) and the stage-cell census give the same nodes as on the original.
Negative control: the renamed graph with the fold undone after loading loses lookups.

    python3 research/tools/eventgraph/test_whatif_split.py
"""
import os, shutil, sys, tempfile, unittest

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from whatif import G  # noqa: E402

GRAPHS = os.path.join(HERE, "..", "..", "data", "eventgraph", "graphs")
CASES = ("c64_1", "au_collatz_1_0")


def split_copy(src, dst):
    """src's graph with each `.ctl.u.u` node renamed `.ctl.u.u$LUT6` and an h sink node pair added per C-element."""
    shutil.copytree(src, dst)
    rows = [l.rstrip("\n").split("\t") for l in open(os.path.join(src, "nodes.tsv"))]
    h, body = rows[0], rows[1:]
    ci, ni, ii, ai = h.index("cell"), h.index("name"), h.index("id"), h.index("aliases")
    nid = max(int(r[ii]) for r in body) + 1
    out = []
    for r in body:
        if r[ci].endswith(".ctl.u.u"):
            hh = list(r)
            hh[ii] = str(nid); nid += 1
            hh[ci] = r[ci] + "$LUT5"
            hh[ni] = r[ci][:-len(".u")] + ".h"
            hh[ai] = hh[ni][len("bridge_i.udut."):]
            r = list(r); r[ci] += "$LUT6"
            out.append(hh)
        out.append(r)
    with open(os.path.join(dst, "nodes.tsv"), "w") as f:
        f.write("\t".join(h) + "\n")
        for r in sorted(out, key=lambda r: int(r[ii])):
            f.write("\t".join(r) + "\n")


def lookups(g):
    res = {}
    for i, (t, p, ports) in sorted(g.verilog().items()):
        if t not in ("bd_link", "bd_pipe"):
            continue
        for k in ("req_in", "ack_in", "req_out", "ack_out"):
            for net in ports.get(k, []):
                try:
                    res[(i, k, net)] = tuple(sorted(g.node_of(net).items()))
                except ValueError:
                    res[(i, k, net)] = None
    sc = g.stage_cells()
    census = sorted((n["cell"], n["edge"], n["id"]) for n in g.nodes if n.get("cell") in sc)
    return res, census


def load(d):
    g = G(d)
    g.use_aliases = True
    return g


class SplitFold(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.mkdtemp(prefix="whatif_split_")

    def tearDown(self):
        shutil.rmtree(self.tmp)

    def test_same_lookups(self):
        for case in CASES:
            src = os.path.join(GRAPHS, case)
            dst = os.path.join(self.tmp, case)
            split_copy(src, dst)
            (a, ca), (b, cb) = lookups(load(src)), lookups(load(dst))
            self.assertGreater(sum(v is not None for v in a.values()), 0, case)
            self.assertEqual(a, b, case)
            self.assertEqual(len(ca), len(cb), case)
            self.assertGreater(len(ca), 0, case)

    def test_negative_control(self):
        """the same copy with the fold undone after loading: lookups are lost (so the test above can fail)."""
        case = CASES[0]
        src, dst = os.path.join(GRAPHS, case), os.path.join(self.tmp, case)
        split_copy(src, dst)
        g = load(dst)
        for n in g.nodes:
            if n.get("cell", "").endswith(".ctl.u.u"):
                n["cell"] += "$LUT6"
        a, ca = lookups(load(src))
        b, cb = lookups(g)
        self.assertLess(sum(v is not None for v in b.values()), sum(v is not None for v in a.values()))
        self.assertEqual(len(cb), 0)


if __name__ == "__main__":
    unittest.main()
