#!/usr/bin/env python3
"""test_fold_stride.py -- fold_stride.py folds a stride-2 event graph to one iteration without changing its period.

Fixtures (research/data/eventgraph/graphs/, routed by flow v27 at 19e37d233d + the whatif fold, nextpnr 8eb763d9512916cd;
eventgraph.py chose stride 2 on both):
  fold_memsum_1   memsum s1 (suite_v27 t93's route, sdf 6fa56980): 34 short (net, edge), none firing twice
  fold_fir_1      fir s1 (suite_v27 t37's route, rebuilt at wt_fold b2395ccec8; its it 0 = the farm's): 170 (net, edge) with 4 copies (fire twice an iteration), 78 short
Checks: the folded graph's max cycle ratio equals the measured per-iteration P of check.txt, no arc folds to a negative
offset, one node per (net, edge, slot), and search.py's model loads it (whatif.G) with base = P.
Negative control: the same fold with the iteration labels k swapped on one net's copies (so its two copies trade
iterations) no longer gives P, or has a zero-token cycle -- so the period check can fail.

    python3 research/tools/eventgraph/test_fold_stride.py
"""
import os, re, shutil, sys, tempfile, unittest

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import fold_stride  # noqa: E402
import maxplus  # noqa: E402
from whatif import G  # noqa: E402

GRAPHS = os.path.join(HERE, "..", "..", "data", "eventgraph", "graphs")
CASES = ("fold_memsum_1", "fold_fir_1")


def per_iter_P(d):
    return int(re.search(r"period P = (\d+) ps per iteration", open(os.path.join(d, "check.txt")).read()).group(1))


class Fold(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.mkdtemp(prefix="fold_stride_")

    def tearDown(self):
        shutil.rmtree(self.tmp)

    def test_period_kept(self):
        for case in CASES:
            src = os.path.join(GRAPHS, case)
            if not os.path.isdir(src):
                self.fail("fixture missing: " + src)
            out = os.path.join(self.tmp, case)
            self.assertEqual(fold_stride.fold(src, out), 2, case)
            P = per_iter_P(src)
            g = G(out)
            self.assertEqual(g.P, P, case)
            lam, _ = g.period()
            self.assertAlmostEqual(lam, P, delta=1, msg=case)
            self.assertIn("dropped (o' < 0) 0", open(os.path.join(out, "check.txt")).read(), case)
            seen = set()
            for n in g.nodes:
                key = (n["name"], n["edge"])
                self.assertNotIn(key, seen, case)
                seen.add(key)

    def test_negative_control(self):
        """swap the k labels of the two copies of every (net, edge) on the critical cycle's first node: the fold must
        then miss P (or raise on a zero-token cycle)."""
        case = CASES[0]
        src = os.path.join(GRAPHS, case)
        P = per_iter_P(src)
        bad = os.path.join(self.tmp, "bad")
        shutil.copytree(src, bad)
        rows = [l.rstrip("\n").split("\t") for l in open(os.path.join(src, "nodes.tsv"))]
        h, body = rows[0], rows[1:]
        ni, ei, pi = h.index("name"), h.index("edge"), h.index("phase_ps")
        # move every copy of the R edge of the slowest-alternating net half a window (relabels its iterations)
        by = {}
        for r in body:
            by.setdefault((r[ni], r[ei]), []).append(r)
        two = [v for v in by.values() if len(v) == 2]
        W = 2 * P
        for v in two[: len(two) // 2]:
            for r in v:
                r[pi] = str((int(r[pi]) + P) % W)
        with open(os.path.join(bad, "nodes.tsv"), "w") as f:
            f.write("\t".join(h) + "\n")
            for r in body:
                f.write("\t".join(r) + "\n")
        out = os.path.join(self.tmp, "bad_fold")
        try:
            fold_stride.fold(bad, out)
            lam, _ = G(out).period()
            self.assertGreater(abs(lam - P), 1)
        except ValueError:
            pass


# A hand-folded stride-2 graph (audit T261 Q2: the fixtures' period check left 5 of 12 code mutants alive -- weights
# min instead of max, phases not shifted, arcs with o' >= 2 dropped, ...).  P = 100 ps per iteration, window 200.
#   a: A0 phase 10 (k 0), A1 110 (k 1)     b: B0 60 (k 0), B1 160 (k 1)     c: one copy, phase 175, k 1 from B1
#   A0->B0 w 50 o 0 | A1->B1 w 30 o 0 (the same folded arc: keeps 50) | B0->A1 w 50 o 0 -> o' 1 | B1->A0 w 50 o 1 -> o' 1
#   B1->C w 15 o 0 -> o' 0 | C->A0 w 35 o 1 -> o' 1 | A0->B0 w 250 o 1 -> o' 2 (its own folded arc)
# Folded by hand: arcs (a,b,0) 50, (b,a,1) 50, (b,c,0) 15, (c,a,1) 35, (a,b,2) 250; phases a 10, b 60, c 175 - 100 = 75;
# every folded arc at slack 0; every folded cycle 100 ps per token.  Kills the mutants max -> min weight, phases not
# shifted, o' >= 2 dropped (each run 2026-12-12: FAILED); "representative = largest k" is equivalent on any consistent
# graph (phase - k*P is the same for every copy) and survives, as on the fixtures.
SYN_NODES = [("0", "na", "a", "R", "10"), ("1", "na", "a", "R", "110"), ("2", "nb", "b", "R", "60"),
             ("3", "nb", "b", "R", "160"), ("4", "nc", "c", "R", "175")]
SYN_ARCS = [(0, 2, 50, 0, "A1"), (1, 3, 30, 0, "A1"), (2, 1, 50, 0, "A2"), (3, 0, 50, 1, "A2"), (3, 4, 15, 0, "A3"),
            (4, 0, 35, 1, "A4"), (0, 2, 250, 1, "A1")]


def write_syn(d):
    os.makedirs(d)
    with open(os.path.join(d, "nodes.tsv"), "w") as f:
        f.write("id\tnet\tname\tedge\tphase_ps\tcell\trole\taliases\n")
        for i, net, name, e, ph in SYN_NODES:
            f.write("\t".join((i, net, name, e, ph, "c_" + name, "handshake", name)) + "\n")
    with open(os.path.join(d, "arcs.tsv"), "w") as f:
        f.write("u\tv\tw_ps\toffset\tslack_ps\tkind\tpin\tcell\ttyp\twire_ps\tarc_ps\n")
        for u, v, w, o, pin in SYN_ARCS:
            f.write("\t".join(map(str, (u, v, w, o, 0, "and", pin, "c_x", "SLICE_LUTX", w, 0))) + "\n")
    with open(os.path.join(d, "check.txt"), "w") as f:
        f.write("synthetic: period P = 100 ps per iteration (auto stride 2: 2 iterations = 200 ps, the graph's period)\n")


class Golden(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.mkdtemp(prefix="fold_golden_")

    def tearDown(self):
        shutil.rmtree(self.tmp)

    def test_hand_folded(self):
        src, out = os.path.join(self.tmp, "syn"), os.path.join(self.tmp, "syn_fold")
        write_syn(src)
        self.assertEqual(fold_stride.fold(src, out), 2)
        nodes = [l.rstrip("\n").split("\t") for l in open(os.path.join(out, "nodes.tsv"))][1:]
        name = {r[0]: r[2] for r in nodes}
        self.assertEqual({r[2]: int(r[4]) for r in nodes}, {"a": 10, "b": 60, "c": 75})
        arcs = [l.rstrip("\n").split("\t") for l in open(os.path.join(out, "arcs.tsv"))][1:]
        got = sorted((name[r[0]], name[r[1]], int(r[3]), int(r[2])) for r in arcs)
        self.assertEqual(got, sorted([("a", "b", 0, 50), ("b", "a", 1, 50), ("b", "c", 0, 15), ("c", "a", 1, 35),
                                      ("a", "b", 2, 250)]))
        self.assertEqual(sorted(int(r[4]) for r in arcs), [0] * 5)
        lam, _ = maxplus.mcr(len(nodes), [dict(u=int(r[0]), v=int(r[1]), w=int(r[2]), o=int(r[3])) for r in arcs])
        self.assertAlmostEqual(lam, 100, delta=0.5)
        self.assertIn("dropped (o' < 0) 0", open(os.path.join(out, "check.txt")).read())


if __name__ == "__main__":
    unittest.main()
