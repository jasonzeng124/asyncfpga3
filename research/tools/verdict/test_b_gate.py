#!/usr/bin/env python3
"""test_b_gate.py TREE [--neg] -- LANDING items 3 and 4: B's gating rows of a corner (TREE's research/tools/signoff_audit.py
b_gate(), which main writes to DIR/<corner>_gate.tsv and counts as "B gate rows N") on a constructed twin run:
  rows   A  udut.a1   (b) -5    sized, below 0                 -> A -5
         E  udut.e1   (b) +10                                  -> (none)
         J  udut.arb0 (b) None  not resolved at MIN and MAX    -> J -1   (item 3: gates, "not measured")
         J  udut.arb1 (b) -3                                   -> J -3
         Ch udut.uco0 (b) +5                                   -> (none)
         Z  udut.z0   (b) -1    a rule letter no set places    -> U -1
         a  udut.a2   (b) -100  superseded                     -> (none)
         A  upipe.h0  (b) -50   harness (not under the prefix) -> (none)
         A  udut.v0   (b) None  not in the twin run            -> (none)
  gaps   "udut.uco1: hold not checked" GATE (A115)             -> G -1   (item 4)
         a covered gap; a harness gap                          -> (none)
         a measured gap (rule Ix) at -20                       -> Ix -20 (item 4)
  audit exits [1, 0, 0]                                        -> no X row
PASS iff b_gate returns exactly the six rows marked (rule, margin, key). TREE without b_gate (judge's B_verdict.patch,
which counted (b) < 0 among the TSV's gating rows only): FAIL. --neg: corner_audit.verdict_rows replaced by one that
returns no row (the sized rows only, what that count saw): must FAIL."""
import pathlib, sys


def main():
    tree, neg = pathlib.Path(sys.argv[1]).resolve(), "--neg" in sys.argv
    sys.path.insert(0, str(tree / "research" / "tools"))
    sys.argv = [sys.argv[0]]
    import signoff_audit as SO
    tag = "test_b_gate%s (%s)" % (" NEG" if neg else "", tree)
    if not hasattr(SO, "b_gate"):
        print("%s: FAIL -- signoff_audit.py has no b_gate (B counts (b) < 0 among the TSV's gating rows only)" % tag)
        return 1
    if neg:
        import corner_audit as CA
        CA.verdict_rows = lambda *a, **k: ([], [])
    U = "bridge_i.udut."
    cons_keys = ["A %sa1" % U, "E %se1 #x" % U, "J %sarb0" % U, "J %sarb1" % U, "Ch %suco0" % U, "Z %sz0" % U,
                 "a %sa2" % U, "A bridge_i.upipe.h0"]
    rows = [("A %sa1" % U, "A", "gate", -5, -5), ("E %se1 #x" % U, "E", "gate", 10, 10), ("J %sarb0" % U, "J", "gate", None, None),
            ("J %sarb1" % U, "J", "gate", -3, -3), ("Ch %suco0" % U, "Ch", "gate", 5, 5), ("Z %sz0" % U, "Z", "other", -1, -1),
            ("a %sa2" % U, "a", "superseded", -100, -100), ("A bridge_i.upipe.h0", "A", "gate", -50, -50),
            ("A %sv0" % U, "A", "gate", None, None)]
    gaps = [{"kind": "?", "rule": "C", "label": U + "uco1", "text": U + "uco1: hold not checked: no path from the acknowledge",
             "disp": "GATE", "why": "not audited"},
            {"kind": "D-unmeasured", "rule": "D", "label": U + "mux0", "text": "x", "disp": "COVERED", "why": "by rule E"},
            {"kind": "?", "rule": "H", "label": "bridge_i.upipe.x", "text": "x", "disp": "GATE", "why": "harness"},
            {"kind": "I-noup", "rule": "Ix", "label": U + "c0", "text": "x", "margin": -20, "disp": "MEASURED", "why": "ix"}]
    tw = {"cons": {k: {"rule": k.split()[0], "margin": 0} for k in cons_keys}, "rc": [1, 0, 0], "gaps": gaps}
    got = {(r[0], r[1], r[2]) for r in SO.b_gate(tw, rows, U, "/nonexistent")}
    want = {("A", -5, "A %sa1" % U), ("J", -1, "J %sarb0" % U), ("J", -3, "J %sarb1" % U), ("U", -1, "U Z Z %sz0" % U),
            ("G", -1, "G ? %suco1" % U), ("Ix", -20, "Ix %sc0" % U)}
    ok = got == want
    print("%s: %s -- %d row(s)%s" % (tag, "PASS" if ok else "FAIL", len(got), "" if ok else "; missing %s; extra %s" % (
        sorted(want - got), sorted(got - want))))
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
