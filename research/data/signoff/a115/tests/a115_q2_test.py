#!/usr/bin/env python3
"""a115_q2_test.py TREE OUT [--neg] -- formal A115 Q2 (Lean interior_leader): the sibling credit's path conditions must
hold on EVERY path of the credit walk, not only on each corner's predecessor path.

A constructed credit walk, built by TREE's own corner_audit.walk_floor (the A'j rows' walk) from the sibling's launch L0
to the sibling input ip = J/I1. A C-tree join K (an AND node) has three inputs, each one storage crossing from L0:
  a: L0 -> A1 (a one-input AND, a C-tree join: allowed) -> K/I0, 1700 -> 3400 ps (FAST -> SLOW)
  b: L0 -> A2 (the same)                                 -> K/I1, 1500 -> 3600
  c: L0 -> M  (a latch: NOT allowed on a credit path)    -> K/I2, 1650 -> 3550
K fires on its latest input: a at FAST, b at SLOW (both clean, so rule_a_joined's per-corner predecessor test grants
the credit at both corners), and c at t = 1/2 (2600 against 2550 / 2550): between the corners the credit's value comes
through the latch. The check is computed here, not pasted: the predecessor paths at t = 0, 1 and every t = i/1000.

PASS iff (1) both corners' predecessor paths are clean (the head's test grants: the case has teeth), (2) some interior
die's predecessor path crosses M (the witness), (3) TREE's corner_audit.credit_paths_ok on the walk's derivation
REFUSES the credit, and (4) the control (M made a C-tree join, so every path is clean) is ACCEPTED (no blanket
refusal). A tree without credit_paths_ok (0647ce6577) decides on the corner predecessor paths, as its rule_a_joined
does: it grants, FAIL. --neg: the derivation cut to each corner's predecessor in-edges (the per-corner reading) before
credit_paths_ok: it grants, and the test FAILS."""
import os, pathlib, sys
tree, out = sys.argv[1], pathlib.Path(sys.argv[2])
neg = "--neg" in sys.argv
out.mkdir(parents=True, exist_ok=True)
sys.path.insert(0, os.path.join(tree, "research", "tools"))
sys.path.insert(0, os.path.join(tree, "cells", "verify"))
sys.argv = [sys.argv[0], str(out / "none.sdf")]
import skew                                   # noqa: E402
import corner_audit as CA                     # noqa: E402

L0, IP, S = "L0/O", "J/I1", "S/O"
ARCS = {(L0, "A1/I"): (1700, 3400), ("A1/I", "A1/O"): (0, 0), ("A1/O", "K/I0"): (0, 0),
        (L0, "A2/I"): (1500, 3600), ("A2/I", "A2/O"): (0, 0), ("A2/O", "K/I1"): (0, 0),
        (L0, "M/I"): (1650, 3550), ("M/I", "M/O"): (0, 0), ("M/O", "K/I2"): (0, 0),
        ("K/I0", "K/O"): (0, 0), ("K/I1", "K/O"): (0, 0), ("K/I2", "K/O"): (0, 0), ("K/O", IP): (0, 0)}
STOPS = {L0, "A1/O", "A2/O", "M/O", "K/O"}


def graph(t):
    e, binc = {}, {}
    for (a, b), (f, s) in ARCS.items():
        w = f + (s - f) * t
        w = int(w) if float(w).is_integer() else w
        e.setdefault(a, []).append((b, w))
        binc.setdefault(b, []).append((a, w))
    return e, binc


def first(levels, pin):
    for k, tab in enumerate(levels):
        if pin in tab:
            return k
    return None


def pred_path(t, AND):
    e, binc = graph(t)
    lv, pr = CA.walk_floor(skew, e, STOPS, binc, set(), L0, False, AND)
    return [n for _, n in (skew.path_to(pr, first(lv, IP), IP) or [])], (e, binc, lv, pr)


def clean(pp, AND):                           # rule_a_joined's per-corner test on a predecessor path (no link C here)
    ps = [n for n in pp if n in STOPS and n != L0]
    return S not in ps and all(n in AND for n in ps)


AND = {"A1/O", "A2/O", "K/O"}
ppF, gF = pred_path(0, AND)
ppS, gS = pred_path(1, AND)
corners_clean = clean(ppF, AND) and clean(ppS, AND)
wit = next((i / 1000.0 for i in range(1, 1000) if "M/O" in pred_path(i / 1000.0, AND)[0]), None)
print("corner predecessor paths: FAST %s; SLOW %s (both clean: %s); interior die through the latch: %s" % (
    " > ".join(ppF), " > ".join(ppS), corners_clean, "t = %.3f" % wit if wit is not None else "none"))


def decide(AND_, g):
    e, binc, lv, pr = g
    d = CA.walk_derive(skew, e, STOPS, binc, set(), L0, AND_, lv, pr, None, None, [IP])
    if neg:                                   # the per-corner reading: only the predecessor in-edge of every node
        n = d["n"]
        keep = {}
        for i, x in enumerate(n):
            p_ = pr[x[0]].get(x[1]) if x[0] >= 0 else None
            keep[i] = [y for y in x[4] if p_ is not None and (n[y[0]][0], n[y[0]][1]) == tuple(p_)]
        for i, x in enumerate(n):
            x[4] = keep[i]
    return CA.credit_paths_ok(d, S, AND_, STOPS, CA.RE_LINK_C.search, lambda c: None, IP)


if not hasattr(CA, "credit_paths_ok"):
    granted = corners_clean                   # 0647ce6577: rule_a_joined's per-corner predecessor test
    print("FAIL A115 Q2: no all-paths test in this tree; the per-corner test %s the credit" % (
        "GRANTS" if granted else "refuses"))
    sys.exit(1)
okF, whyF = decide(AND, gF)
okS, whyS = decide(AND, gS)
AND_c = AND | {"M/O"}                         # the control: M a C-tree join, every path clean
okc = all(decide(AND_c, pred_path(t, AND_c)[1])[0] for t in (0, 1))
refused = not okF and not okS
ok = corners_clean and wit is not None and refused and okc
print("%s A115 Q2: credit_paths_ok at FAST %s (%s), at SLOW %s (%s); control (M a C-tree join) %s" % (
    "PASS" if ok else "FAIL", "REFUSES" if not okF else "grants", whyF or "-", "REFUSES" if not okS else "grants",
    whyS or "-", "accepted" if okc else "REFUSED"))
sys.exit(0 if ok else 1)
