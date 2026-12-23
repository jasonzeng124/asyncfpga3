#!/usr/bin/env python3
"""qs2_test.py TREE OUT [--neg] -- formal A113 Q-S2 (Lean critical_pair_credit_unsound), on tighten.check() through the
sign-off's twin with its CRPR applied: launch s; request s -> x -> r (must be LATER); data s -> x -> d and s -> y -> d
(must be EARLIER). Arcs MIN / MAX: s->x 100/200, x->r 300/300, x->d 250/250, s->y 200/240, y->d 200/200.
(a) = 400 - 450 = -50. The critical pair (s->x->r, s->x->d) shares s->x: credit 100, so the critical-pair (b) = +50.
But with s->x at 100 the data takes s->y->d (440): margin 400 - 440 = -40, inside the box. s->x is not a bridge of the
data cone, so the sound credit is 0. PASS iff the twin's margin <= the true worst margin (brute force over the box's
vertices: the margin is a min of sums minus a max of sums, so its minimum over the box is at a vertex).
HEAD (critical-pair credit) gives +50: FAIL. Patched (bridge credit): -50: PASS. --neg: patched with BRIDGE off: FAIL.
--bridge: the positive control (no s -> y path): the credit must be kept, margin = the true worst (+50)."""
import itertools, os, pathlib, sys
tree, out = sys.argv[1], pathlib.Path(sys.argv[2])
NEG = "--neg" in sys.argv
BRIDGE_CASE = "--bridge" in sys.argv
out.mkdir(parents=True, exist_ok=True)
ARCS = {("s/O", "x/I"): (100, 200), ("x/I", "r/I"): (300, 300), ("x/I", "d/I"): (250, 250),
        ("s/O", "y/I"): (200, 240), ("y/I", "d/I"): (200, 200)}
if BRIDGE_CASE:     # positive control: without s -> y, s -> x IS a bridge of both cones: its credit must be kept
    del ARCS[("s/O", "y/I")], ARCS[("y/I", "d/I")]


def sdf(path, col):
    L = ['(DELAYFILE', '(SDFVERSION "3.0")', '(TIMESCALE 1ps)', '(CELL (CELLTYPE "top") (INSTANCE)',
         '  (DELAY (ABSOLUTE']
    for (a, b), v in ARCS.items():
        L.append('    (INTERCONNECT %s %s (%d:%d:%d) (%d:%d:%d))' % ((a, b) + (v[col],) * 6))
    L += ['  ))', ')', ')']
    path.write_text("\n".join(L) + "\n")


sdf(out / "min.sdf", 0)
sdf(out / "max.sdf", 1)
sys.path[:0] = [os.path.join(tree, "cells", "verify"), os.path.join(tree, "research", "tools")]
sys.argv = [sys.argv[0], str(out / "max.sdf")]
import skew  # noqa: E402,F401
import tighten as T  # noqa: E402
import corner_audit as CA  # noqa: E402
import signoff_audit as SO  # noqa: E402
if NEG:
    SO.BRIDGE = False
SO.install_twin(T, skew, CA, str(out / "min.sdf"), str(out / "max.sdf"), True)
edges = T.parse_sdf(out / "max.sdf")[0]
assert edges, "synthetic SDF not parsed"
res = T.check(T.Timing(edges, set()), ["s/O"], ["d/I"], "r/I", lambda p, t: 0)


def worst():
    best = None
    for pick in itertools.product((0, 1), repeat=len(ARCS)):
        w = {k: v[i] for (k, v), i in zip(ARCS.items(), pick)}
        req = w[("s/O", "x/I")] + w[("x/I", "r/I")]
        dat = max([w[("s/O", "x/I")] + w[("x/I", "d/I")]]
                  + ([w[("s/O", "y/I")] + w[("y/I", "d/I")]] if ("s/O", "y/I") in w else []))
        best = req - dat if best is None else min(best, req - dat)
    return best


tw, tr = res[0], worst()
ok = tw <= tr and (tw == tr or not BRIDGE_CASE)
print("%s Q-S2 %s: twin margin %+d vs true worst over the box %+d (no-CRPR %+d)%s" % (
    "PASS" if ok else "FAIL", "bridge kept (s->x on every path)" if BRIDGE_CASE else "critical-pair credit", tw, tr,
    400 - 450, "; must equal it" if BRIDGE_CASE else "; must not exceed it"))
sys.exit(0 if ok else 1)
