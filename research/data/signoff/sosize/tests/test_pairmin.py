#!/usr/bin/env python3
"""test_pairmin.py TREE CASE [--neg] -- formal A117 (Q-SOS1a) on a constructed graph: does the sign-off's (b) of a
tighten.check() row take the minimum over EVERY (start, late pin) pair, or the least-(a) pair's credit after the fact?
TREE: a checkout (its research/tools/signoff_audit.py and cells/verify/tighten.py are run; nothing else).

The graph (two SDFs, the corner's MIN and MAX; every arc equal at both but the credited one, so each pair's credit is
EXACT: its true slack is (a) + credit, whatever value the shared arc takes on the die):
  start s0: s0/O -> x/A (MIN 100, MAX 400: shared by both legs, a bridge), then x/A -> ... -> e/I (the request, the
            early pin) and x/A -> p/I (the data, the late pin). Credit 300.
  start s1: s1/O -> ... -> e/I and s1/O -> p/I, the legs leave s1/O itself: credit 0.
install_twin replays tighten.check() on the twin (request at MIN, data at MAX) and b_value gives the row's (b).
CASE overstates  (Lean posthoc_overstates): pair 0 (a) -100, credit 300; pair 1 (a) -50, credit 0. The sound value is
                 -50. PASS iff (b) == -50. Head (post-hoc) reads +200.
CASE ships       (Lean sizer_ships_negative): one request line of length L on both pairs' request legs (l/I -> e/I);
                 pair 0 (a) L - 400, credit 300; pair 1 (a) L - 390, credit 0. A sizer stops at the shortest L whose
                 (b) >= 0 (bisection over L = 0..1000, step 10); the row's TRUE slack there is min(L - 100, L - 390),
                 computed here from the construction, not from the code under test. PASS iff it is >= 0. Head ships
                 L = 100, true slack -290.
--neg: the record keeps only its post-hoc pair (the replayed pairs dropped, what head computes): must FAIL."""
import pathlib, subprocess, sys, tempfile, types

ARCS = {   # (src, dst): (MIN, MAX); L stands for the line's length
    "overstates": [("s0/O", "x/A", 100, 400), ("x/A", "e/I", 250, 250), ("x/A", "p/I", 50, 50),
                   ("s1/O", "e/I", 100, 100), ("s1/O", "p/I", 150, 150)],
    "ships": [("s0/O", "x/A", 100, 400), ("x/A", "l/I", 50, 50), ("l/I", "e/I", "L", "L"), ("x/A", "p/I", 150, 150),
              ("s1/O", "l/I", 10, 10), ("s1/O", "p/I", 400, 400)],
}


def sdf(arcs, side, L):
    rows = []
    for s, d, mn, mx in arcs:
        v = {"L": L}.get(mn if side == 0 else mx, mn if side == 0 else mx)
        rows.append("        (INTERCONNECT %s %s (%d:%d:%d) (%d:%d:%d))" % (s, d, v, v, v, v, v, v))
    return "(DELAYFILE\n  (CELL (CELLTYPE \"top\") (INSTANCE )\n    (DELAY (ABSOLUTE\n%s\n    ))\n  )\n)\n" % \
        "\n".join(rows)


def one(tree, case, L, neg):
    """(b) of the row on the graph with line length L (a fresh process per graph: install_twin wraps tighten once)"""
    sys.argv = ["tighten"]
    sys.path.insert(0, str(tree / "cells" / "verify"))
    sys.path.insert(0, str(tree / "research" / "tools"))
    import tighten as T
    import signoff_audit as SO
    d = pathlib.Path(tempfile.mkdtemp())
    for side, n in ((0, "min.sdf"), (1, "max.sdf")):
        (d / n).write_text(sdf(ARCS[case], side, L))
    skew = types.SimpleNamespace(walk=lambda *a, **k: None)
    CA = types.SimpleNamespace(walk_floor=lambda *a, **k: None, walk_derive=lambda *a, **k: None)
    SO.install_twin(T, skew, CA, str(d / "min.sdf"), str(d / "max.sdf"), False, None, e_hooks=False)
    edges, _, _, _ = T.parse_sdf(d / "max.sdf")
    timing = T.Timing(edges, set())
    res = T.check(timing, ["s0/O", "s1/O"], ["p/I"], "e/I", lambda p, t: 0)
    va = int(res[0])
    recs = list(SO.CR["check"])
    if neg:
        recs = [tuple(r[:14]) + ((),) + tuple(r[15:]) if len(r) > 15 else r for r in recs]
    k = "A e #constructed"
    c0 = {"rule": "A", "text": "", "margin": va}
    _, vb, _, how = SO.b_value(k, c0, c0, va, {}, {va: recs}, {}, {}, {}, {}, "")
    return va, vb, how


def main():
    if sys.argv[1] == "--one":
        va, vb, how = one(pathlib.Path(sys.argv[2]), sys.argv[3], int(sys.argv[4]), sys.argv[5] == "1")
        print("%d %d %s" % (va, vb, how))
        return 0
    tree, case, neg = pathlib.Path(sys.argv[1]).resolve(), sys.argv[2], "--neg" in sys.argv

    def run(L):
        r = subprocess.run([sys.executable, __file__, "--one", str(tree), case, str(L), "1" if neg else "0"],
                           stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
        if r.returncode:
            sys.exit("test_pairmin: the run failed:\n" + r.stderr[-1500:])
        va, vb, how = r.stdout.split(" ", 2)
        return int(va), int(vb), how.strip()
    tag = "test_pairmin %s%s (%s)" % (case, " NEG" if neg else "", tree)
    if case == "overstates":
        va, vb, how = run(0)
        ok = vb == -50
        print("%s: %s -- (a) %+d, (b) %+d, sound -50 (head's post-hoc: +200); %s" % (tag, "PASS" if ok else "FAIL",
                                                                                  va, vb, how[:160]))
    else:
        lo, hi = 0, 100             # L = 10 * i; the sizer's stop: the least L with (b) >= 0 ((b) rises with L)
        if run(10 * hi)[1] < 0:
            sys.exit("test_pairmin: (b) < 0 even at L = 1000")
        while lo < hi:
            mid = (lo + hi) // 2
            if run(10 * mid)[1] >= 0:
                hi = mid
            else:
                lo = mid + 1
        L = 10 * lo
        va, vb, how = run(L)
        true = min(L - 100, L - 390)    # each pair's exact slack: (a) + its credit (the construction's, not the code's)
        ok = true >= 0
        print("%s: %s -- the sizer stops at L = %d ((a) %+d, (b) %+d); true slack there %+d (head ships L = 100, "
              "-290; sound stop L = 390); %s" % (tag, "PASS" if ok else "FAIL", L, va, vb, true, how[:120]))
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
