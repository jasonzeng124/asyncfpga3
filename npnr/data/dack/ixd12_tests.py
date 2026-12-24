#!/usr/bin/env python3
"""ixd12_tests.py RES BIN OUT -- research's ix_d12_test.py (c2d4f478bc3, RES = a research tree at it) through the C++
port (BIN = ackcut_cli --ix): each case's design (ix_onedge_test.design(10) plus ix_d12_test's acknowledge branch,
built here by the same calls as ix_d12_test.run()) written as an SDF and the test's routed JSON; the cut given as
--cut-at / --cut-arc (CUT: at u's C node; REFUSED: none; OTHER: at v's C node); req_guard as tighten's own (0.2, 200,
SLACK 0).  Prints the Python's (margin, guard, close, data, up, note) -- ix_d12_test.run() itself -- and the C++'s.
NEG env (RULEC_NEG_ACKCUT=D) passes through to the C++: a negative control (D12 off).
Writes OUT/<case>/{max.sdf, routed.json, cxx.txt}."""
import json
import os
import subprocess
import sys

RES, BIN, OUT = sys.argv[1], sys.argv[2], sys.argv[3]
sys.argv = [sys.argv[0], RES]
sys.path.insert(0, os.path.join(RES, "research/data/signoff/tests"))
import ix_d12_test as D   # noqa: E402
IX, T = D.IX, D.T


def esc(n):
    return n.replace("[", "\\[").replace("]", "\\]").replace("$", "\\$")


def write_sdf(path, edges):
    """ackcut_tests.py's writer: an arc inside one instance from an input is an IOPATH, every other arc an
    INTERCONNECT; every cell SLICE_LUTX."""
    inst_io, inter, insts = {}, [], set()
    for s, lst in edges.items():
        for d, w in lst:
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
        L += ['  (CELL', '    (CELLTYPE "SLICE_LUTX")', '    (INSTANCE %s)' % esc(i)]
        if inst_io.get(i):
            L += ['    (DELAY', '      (ABSOLUTE']
            for a, z, w in inst_io[i]:
                L.append('        (IOPATH %s %s (%d:%d:%d) (%d:%d:%d))' % (a, z, w, w, w, w, w, w))
            L += ['      )', '    )']
        L.append('  )')
    L.append(')')
    open(path, "w").write("\n".join(L) + "\n")


def build():
    """ix_d12_test.run()'s design, without the Python's walk."""
    edges, back, stops, rj = IX.design(10)
    first = IX.P("uk.u/I0")

    def a(s, d, w):
        edges[s].append((d, w))
        back[d].add(s)
    a(D.U, first, IX.WIRE)
    a(first, "uk.u/O6", IX.LUT)
    prev = "uk.u/O6"
    for j in range(20):
        i0 = IX.P("ak%d.u/I0" % j)
        a(prev, i0, IX.WIRE)
        a(i0, "ak%d.u/O6" % j, IX.LUT)
        prev = "ak%d.u/O6" % j
    a(prev, IX.P("u.lat.pair[0].u$LUT5/I0"), IX.WIRE)
    return dict(edges), rj, first


def cxx(case, cut):
    d = os.path.join(OUT, case)
    os.makedirs(d, exist_ok=True)
    edges, rj, first = build()
    write_sdf(d + "/max.sdf", edges)
    json.dump(rj, open(d + "/routed.json", "w"))
    args = [BIN, "--ix", "--sdf", d + "/max.sdf", "--json", d + "/routed.json", "--ctl", "w.ctl.u.u/O6",
            "--a-frac", "0.2", "--a-min", "200"]
    if cut:
        args += ["--cut-at", cut, "--cut-arc", "%s,%s" % (D.U, first)]
    p = subprocess.run(args, capture_output=True, text=True)
    open(d + "/cxx.txt", "w").write(p.stdout + p.stderr)
    r = {}
    for ln in p.stdout.splitlines():
        if ln.startswith("IX "):
            f = ln.split()
            r["ix"] = f[1:]
        elif ln.startswith("NOTE "):
            r["note"] = ln[5:]
    return r, p.returncode, p.stderr.strip()


def main():
    T.SLACK = 0
    bad = 0
    for name, cuts, ccut in (("BRANCH", "absent", None), ("CUT", "cut", D.U), ("REFUSED", "refused", None),
                             ("OTHER", "other", "v.ctl.u.u/O6")):
        r = D.run(cuts)
        c, rc, err = cxx(name, ccut)
        py = [str(r[0]), str(r[1]), str(r[2]), str(r[3]), r[4]] if isinstance(r, tuple) else None
        same = py is not None and c.get("ix") == py and c.get("note") == r[5]
        bad += not same
        print("%-8s %s  py %s  c++ %s%s" % (name, "SAME" if same else "DIFFER", py, c.get("ix"),
                                          "" if rc == 0 else " (rc %d: %s)" % (rc, err[:200])))
        print("   py  note: %s" % (r[5] if isinstance(r, tuple) else r))
        if not same:
            print("   c++ note: %s" % c.get("note"))
    print("IX D12 TESTS %s (%d / 4 agree)" % ("SAME" if not bad else "DIFFER", 4 - bad))


if __name__ == "__main__":
    main()
