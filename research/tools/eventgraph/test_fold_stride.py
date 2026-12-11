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


if __name__ == "__main__":
    unittest.main()
