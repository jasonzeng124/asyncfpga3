#!/usr/bin/env python3
"""ackcut_tests.py RES BIN OUT -- research's ackcut_checks_test.py (c2d4f478bc3, RES = a research tree at it) through
the C++ port (BIN = ackcut_cli): each case's design (the test's own design(), imported) written as an SDF (MAX; under
the twin also a MIN SDF at half of every arc, w // 2, as the test's arc_later / shortest_to) and a routed JSON (the
test's JCELLS), its H / A rows as arguments, NEG-EXC as the test hook RULEC_NEG_ACKCUT=E (the A check raises).  Prints
per case the Python's (cut, why) -- the test's own run() -- and the C++'s, and whether they agree: the cut (the arc
set), the refusal and the note byte for byte.  NEG env (RULEC_NEG_ACKCUT=J|X|R|A) passes through to the C++ only: a
negative control (the C++ with one check off must differ from the Python on the case that breaks it).
Writes OUT/<case>/{max.sdf, min.sdf, routed.json, cxx.txt}."""
import json
import os
import subprocess
import sys

RES, BIN, OUT = sys.argv[1], sys.argv[2], sys.argv[3]
sys.argv = [sys.argv[0], RES]
sys.path.insert(0, os.path.join(RES, "research/data/signoff/tests"))
import ackcut_checks_test as AT  # noqa: E402

T = AT.T


def esc(n):
    return n.replace("[", "\\[").replace("]", "\\]").replace("$", "\\$")


def write_sdf(path, edges, half):
    inst_io, inter, insts = {}, [], set()
    for s, lst in edges.items():
        for d, w in lst:
            w = w // 2 if half else w
            si, sp = T.pin_split(s)
            di, dp = T.pin_split(d)
            insts.update((si, di))
            if si == di and not T.is_output(s):
                inst_io.setdefault(si, []).append((sp, dp, w))
            else:
                inter.append((s, d, w))
    L = ['(DELAYFILE', '  (SDFVERSION "3.0")', '  (DESIGN "top")', '  (DIVIDER /)', '  (TIMESCALE 1ps)',
         '  (CELL', '    (CELLTYPE "top")', '    (INSTANCE )', '    (DELAY', '      (ABSOLUTE']
    for s, d, w in inter:
        L.append('        (INTERCONNECT %s %s (%d:%d:%d) (%d:%d:%d))' % (esc(s), esc(d), w, w, w, w, w, w))
    L += ['      )', '    )', '  )']
    for i in sorted(insts):
        ct = AT.CTYPES.get(i, "SLICE_LUTX")
        L += ['  (CELL', '    (CELLTYPE "%s")' % ct, '    (INSTANCE %s)' % esc(i)]
        if inst_io.get(i):
            L += ['    (DELAY', '      (ABSOLUTE']
            for a, z, w in inst_io[i]:
                L.append('        (IOPATH %s %s (%d:%d:%d) (%d:%d:%d))' % (a, z, w, w, w, w, w, w))
            L += ['      )', '    )']
        L.append('  )')
    L.append(')')
    open(path, "w").write("\n".join(L) + "\n")


def cxx(case, kw):
    d = os.path.join(OUT, case)
    os.makedirs(d, exist_ok=True)
    edges, back, stops = AT.design(kw.get("neg"))
    write_sdf(d + "/max.sdf", edges, False)
    args = [BIN, "--sdf", d + "/max.sdf", "--json", d + "/routed.json", "--link", AT.L_, "--c", AT.C + "/O6"]
    if kw.get("twin"):
        write_sdf(d + "/min.sdf", edges, True)
        args += ["--min", d + "/min.sdf"]
    json.dump({"modules": {"top": {"attributes": {"top": 1}, "cells": AT.JCELLS}}}, open(d + "/routed.json", "w"))
    hr = {AT.L_: 300} if kw.get("hrows") is None else kw["hrows"]
    ar = {AT.U: 500} if kw.get("arows") is None else kw["arows"]
    if kw.get("hlog"):          # H-DUP: tighten's rows in order, through the C++'s section_rows("H")
        for k, v in kw["hlog"]:
            args += ["--hrow", "%s=%s" % (k, v)]
    else:
        for k, v in hr.items():
            args += ["--h", "%s=%s" % (k, v)]
    for k, v in ar.items():
        args += ["--a", "%s=%s" % (k, v)]
    env = dict(os.environ)
    if kw.get("neg") == "EXC":
        env["RULEC_NEG_ACKCUT"] = "E"
    p = subprocess.run(args, capture_output=True, text=True, env=env)
    open(d + "/cxx.txt", "w").write(p.stdout + p.stderr)
    cut, why = None, None
    for ln in p.stdout.splitlines():
        if ln.startswith("CUT"):
            cut = frozenset(tuple(x.split(" -> ")) for x in ln[4:].split(" | "))
        elif ln.startswith("WHY "):
            why = ln[4:]
    return cut, why, p.returncode


# H-DUP (dack, not in research's test): rule H's label printed twice in tighten's section H, the worst row first and a
# passing row last.  The Python reads them with _hrows_from_log (a repeated label keeps its min: -1, refused); a
# reader that keeps the last row (the constraints dict) would cut.  H-DUP2: the passing row first: the same answer.
HLOG = [(AT.L_, -1), (AT.L_, 300)]
EXTRA = [("H-DUP", {"hlog": HLOG}, False, "rule H"), ("H-DUP2", {"hlog": HLOG[::-1]}, False, "rule H")]


def py_run(kw):
    if "hlog" in kw:
        log = "H. rule H\n" + "".join("  %s  margin %d\n" % (k, v) for k, v in kw["hlog"])
        return AT.run(hrows=AT.CA._hrows_from_log(log))
    return AT.run(**kw)


def main():
    bad = 0
    for name, kw, want, word in AT.CASES + EXTRA:
        pc, pw = py_run(kw)
        cc, cw, rc = cxx(name, kw)
        same = (bool(pc) == bool(cc)) and (not pc or pc == cc) and pw == cw
        bad += not same
        print("%-8s %s  py %s  c++ %s%s" % (name, "SAME" if same else "DIFFER", "cut" if pc else "refused",
                                            "cut" if cc else "refused", "" if rc == 0 else " (rc %d)" % rc))
        print("   py : %s" % pw)
        if not same:
            print("   c++: %s" % cw)
            if pc != cc:
                print("   py cut %s / c++ cut %s" % (sorted(pc or []), sorted(cc or [])))
    n = len(AT.CASES) + len(EXTRA)
    print("ACKCUT TESTS %s (%d / %d agree)" % ("SAME" if not bad else "DIFFER", n - bad, n))


if __name__ == "__main__":
    main()
