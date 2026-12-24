#!/usr/bin/env python3
"""w_test_cxx.py TREE RULEC_CLI OUTDIR -- rw check 1: research's cells/verify/test_rule_w.py cases through the C++.

The test's own graph (graph(fb0)) and legs are written out as a corner SDF (one value per arc: IOPATH inside an
instance, INTERCONNECT between instances) and a routed JSON whose four mux cells carry the X_ORIG_PORT records that make
mux_ack_sites find exactly the test's LEGS (uj<k>: I1 = A2; uxa / uya: I1 = A1, I2 = A5 on the cell's own output net;
no INIT, so no arc is pruned as false).  Then, per case:
  * rulec_cli --a-frac 0 --a-min 0 (req_guard 0, as the test sets) --no-m3 --py-round: its W rows against the test's
    expect() (the sums of the intended chains' arcs);
  * the same files through the patched tighten.py main (its own req_guard, max(int(0.2 t), 200)) and rulec_cli with
    --a-frac 0.2 --a-min 200: every W row (key, margin, text) and every W gap line equal.
Cases: A healthy (fb0 140), B race (fb0 5000); NEG noloop (both acks' feedback arcs 0), NEG selpin (the joins' I1 record
on A3, the s pin: the walk aims at s), NEG noavoid (RULEC_W_TEST=noavoid, a test-build hook: cross_shortest's avoid
dropped) -- each NEG must FAIL against expect(); and case C: test_rule_w.py's netlist(bad) (permuted pins; a bad
feedback) through mux_ack_sites in both (RULEC_W_TEST=sites prints the C++'s sites)."""
import json, os, pathlib, re, subprocess, sys

TREE, CLI, OUT = pathlib.Path(sys.argv[1]), sys.argv[2], pathlib.Path(sys.argv[3])
OUT.mkdir(parents=True, exist_ok=True)
src = (TREE / "cells/verify/test_rule_w.py").read_text()
head = src.split('if neg == "noavoid":')[0]
G = {"__file__": str(TREE / "cells/verify/test_rule_w.py"), "__name__": "w_test"}
argv = sys.argv
sys.argv = ["test_rule_w.py", str(TREE)]
exec(compile(head, "test_rule_w.py", "exec"), G)
cdefs = "def lut(" + src.split("def lut(", 1)[1].split("with tempfile.")[0]   # case C's netlist builders
exec(compile(cdefs, "test_rule_w.py", "exec"), G)
sys.argv = argv
T = G["T"]
esc = lambda n: n.replace("[", "\\[").replace("]", "\\]")


def write_sdf(edges, path):
    cells, ic = {}, []
    for s, lst in edges.items():
        for d, w in lst:
            si, sp = s.rsplit("/", 1)
            di, dp = d.rsplit("/", 1)
            if si == di and not sp.startswith("O"):      # a LUT arc (an output -> own input is a wire: INTERCONNECT)
                cells.setdefault(si, []).append((sp, dp, w))
            else:
                ic.append((s, d, w))
    L = ['(DELAYFILE', '  (SDFVERSION "3.0")', '  (DESIGN "top")', '  (DIVIDER /)', '  (TIMESCALE 1ps)',
         '  (CELL', '    (CELLTYPE "top")', '    (INSTANCE )', '    (DELAY', '      (ABSOLUTE']
    for s, d, w in ic:
        L.append('        (INTERCONNECT %s %s (%d:%d:%d) (%d:%d:%d))' % (esc(s), esc(d), w, w, w, w, w, w))
    L += ['      )', '    )', '  )']
    for inst, arcs in cells.items():
        L += ['  (CELL', '    (CELLTYPE "SLICE_LUTX")', '    (INSTANCE %s)' % esc(inst), '    (DELAY', '      (ABSOLUTE']
        for a, z, w in arcs:
            L.append('        (IOPATH %s %s (%d:%d:%d) (%d:%d:%d))' % (a, z, w, w, w, w, w, w))
        L += ['      )', '    )', '  )']
    L.append(')')
    pathlib.Path(path).write_text("\n".join(L) + "\n")


def mux_json(path, ctl_pin="A2"):
    """the test's mux as a routed netlist: uj0 / uj1 (I1 = ctl_pin), uxa / uya (I1 = A1, I2 = A5, own output net)"""
    M = G["M"]
    nets = {"j0": 10, "j1": 11, "xa": 12, "ya": 13}
    other = "A3" if ctl_pin == "A2" else "A2"

    def cell(attrs, conns):
        dirs = {p: ("output" if p == "O6" else "input") for p in conns}
        return {"type": "SLICE_LUTX", "parameters": {}, "attributes": attrs, "connections": conns,
                "port_directions": dirs}
    c = {}
    for j, n in (("uj0", "j0"), ("uj1", "j1")):
        c[M + j] = cell({"X_ORIG_PORT_" + ctl_pin: "I1", "X_ORIG_PORT_" + other: "I2", "X_ORIG_PORT_A5": "I0",
                         "X_ORIG_PORT_A4": "I3", "X_ORIG_PORT_O6": "O"},
                        {ctl_pin: [20], other: [21], "A5": [22 if j == "uj0" else 23], "A4": [nets[n]], "O6": [nets[n]]})
    for u, n, jn in (("uxa.u", "xa", "j0"), ("uya.u", "ya", "j1")):
        c[M + u] = cell({"X_ORIG_PORT_A2": "I0", "X_ORIG_PORT_A1": "I1", "X_ORIG_PORT_A5": "I2", "X_ORIG_PORT_O6": "O"},
                        {"A2": [nets[jn]], "A1": [24], "A5": [nets[n]], "O6": [nets[n]]})
    pathlib.Path(path).write_text(json.dumps({"modules": {"top": {"attributes": {"top": 1}, "cells": c}}}))


def cxx_rows(sdf, js, af, am, env=None):
    rows = OUT / (pathlib.Path(sdf).stem + "_a%s.tsv" % af)
    e = dict(os.environ)
    e.update(env or {})
    r = subprocess.run([CLI, "--sdf", str(sdf), "--json", str(js), "--rows", str(rows), "--a-frac", str(af),
                        "--a-min", str(am), "--no-m3", "--py-round"], capture_output=True, text=True, env=e)
    (OUT / (rows.stem + ".err")).write_text(r.stderr)
    w, gaps = {}, []
    if rows.exists():
        for ln in rows.read_text().splitlines():
            f = ln.split("\t")
            if f[1] == "W" and f[2] == "ok":
                w[f[0]] = (int(float(f[3])), f[5])
            elif f[1] == "W":
                gaps.append(f[5])
    return r.returncode, w, gaps, r.stderr


def py_rows(sdf):
    """tighten.py main of the patched tree on the same files: W rows as corner_audit.parse_logs reads them"""
    r = subprocess.run([sys.executable, str(TREE / "cells/verify/tighten.py"), str(sdf)], capture_output=True, text=True,
                       env=dict(os.environ, PYTHONDONTWRITEBYTECODE="1"))
    (OUT / (pathlib.Path(sdf).stem + "_py.log")).write_text(r.stdout + r.stderr)
    w, gaps, sec = {}, [], None
    for ln in r.stdout.splitlines():
        m = re.match(r"^([A-Z])\. ", ln)
        if m:
            sec = m.group(1)
            continue
        if sec != "W" or not ln.startswith("  "):
            continue
        mm = re.search(r"margin\s+(-?\d+)", ln)
        if mm:
            w["W " + ln.split()[0].rstrip(":")] = (int(mm.group(1)), ln.strip())
        elif "-- not audited" in ln:
            gaps.append(ln.strip())
    return r.returncode, w, gaps


def edges_for(fb0, mode):
    e = G["graph"](fb0)
    if mode == "noloop":
        for lst in e.values():
            lst[:] = [(d, 0 if d in (G["UXA"] + "/A5", G["UYA"] + "/A5") else w) for d, w in lst]
    return e


ok_all = True
res = []
for name, fb0, mode in (("A healthy", 140, None), ("B race", 5000, None), ("NEG noloop", 140, "noloop"),
                        ("NEG selpin", 140, "selpin"), ("NEG noavoid", 140, "noavoid")):
    tag = name.split()[-1]
    sdf = OUT / ("w_%s.sdf" % tag)
    write_sdf(edges_for(fb0, mode), sdf)
    js = OUT / ("w_%s_routed.json" % tag)
    mux_json(js, "A3" if mode == "selpin" else "A2")
    env = {"RULEC_W_TEST": "noavoid"} if mode == "noavoid" else {}
    rc, w0, g0, err = cxx_rows(sdf, js, 0, 0, env)
    want = G["expect"](fb0)
    M = G["M"]
    got = {(j, 1 - j): w0.get("W %sack%d.vs%d" % (M, j, 1 - j), (None,))[0] for j in (0, 1)}
    match = got == want and not g0
    if name.startswith("B"):
        match = match and want[(0, 1)] < 0 and (got[(0, 1)] or 0) < 0
    verdict = ("PASS" if match else "FAIL")
    expected_verdict = "FAIL" if name.startswith("NEG") else "PASS"
    good = verdict == expected_verdict
    # the same files through the Python's main and the C++ at its guard (0.2 t, floor 200)
    prc, pw, pg = py_rows(sdf) if mode != "noavoid" else (None, None, None)
    line = "case %-11s C++ rc %d got %s want %s gaps %s -> %s (expected %s)" % (name, rc, got, want, g0, verdict,
                                                                          expected_verdict)
    if pw is not None:
        rc2, w2, g2, _ = cxx_rows(sdf, js, 0.2, 200, env)
        same = (w2 == pw and g2 == pg)
        line += "; tighten.py main rc %s: %d W row(s), C++ at its guard: %s" % (prc, len(pw), "rows + text SAME" if same
                                                                              else "DIFFER")
        if not same:
            good = False
            for k in sorted(set(w2) | set(pw)):
                if w2.get(k) != pw.get(k):
                    line += "\n    %s\n      py  %s\n      cpp %s" % (k, pw.get(k), w2.get(k))
            if g2 != pg:
                line += "\n    gaps py %s\n    gaps cpp %s" % (pg, g2)
    else:
        line += "; (noavoid is a code mutation: the C++ test hook only)"
    print(line)
    ok_all &= good

# case C: the test's own netlist(bad) (permuted pins; bad feedback), sites in both
for bad in (False, True):
    tag = "C_bad" if bad else "C_perm"
    js = OUT / ("w_%s_routed.json" % tag)
    js.write_text(json.dumps(G["netlist"](bad)))
    py = T.mux_ack_sites(js)
    # an SDF with the netlist's pins (one arc each), so the C++ builds a graph; its sites are printed by the hook
    edges = {}
    for cn, c in json.loads(js.read_text())["modules"]["top"]["cells"].items():
        for p in c["connections"]:
            if p != "O6":
                edges.setdefault(cn + "/" + p, []).append((cn + "/O6", 124))
    sdf = OUT / ("w_%s.sdf" % tag)
    write_sdf(edges, sdf)
    rc, w, g, err = cxx_rows(sdf, js, 0, 0, {"RULEC_W_TEST": "sites"})
    cs = [ln for ln in err.splitlines() if ln.startswith("W ")]
    legs = [tuple(re.match(r"W   leg (\d+) jo=(\S+) ctl=(\S+) o=(\S+) z=(\S+) fb=(\S+)", ln).groups()) for ln in cs
            if ln.startswith("W   leg")]
    legs = [(int(x[0]),) + x[1:] for x in legs]
    site = [re.match(r"W site (\S+) (\S+) why=(.*)$", ln).groups() for ln in cs if ln.startswith("W site")]
    py_site = [(p, k, l, w_) for p, k, l, w_ in py]
    same = (len(site) == len(py_site) == 1 and site[0][0] == py_site[0][0] and site[0][1] == py_site[0][1]
            and legs == py_site[0][2] and (site[0][2] == "None") == (py_site[0][3] is None)
            and (py_site[0][3] is None or site[0][2] == py_site[0][3]))
    print("case %-11s python %s\n             c++    %s %s -> %s" % (tag, py, site, legs, "SAME" if same else "DIFFER"))
    ok_all &= same
print("RESULT %s" % ("PASS" if ok_all else "FAIL"))
sys.exit(0 if ok_all else 1)
