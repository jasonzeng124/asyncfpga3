#!/usr/bin/env python3
"""ceret_cmp.py DIR...: per route dir (runs/ceret/NAME): old vs unset (byte-identical?), old vs set (CERET_PRUNE_DEAD=1):
per C-element row, worst margin longer / shorter / same; gate line old vs set; arcs cut."""
import sys, pathlib, re, filecmp
INF = float("inf")
def rows(p):
    r = {}
    if not p.exists(): return None
    for l in p.read_text().splitlines()[1:]:
        f = l.split("\t")
        if len(f) < 10: continue
        m = INF if f[8] == "-" else int(f[8])
        r[f[0]] = (m, f[9])
    return r
def gate(p):
    if not p.exists(): return "-"
    l = [x for x in p.read_text().splitlines() if x.startswith("CERET_GATE")]
    return l[-1] if l else "(none) " + p.read_text().strip().splitlines()[-1]
tot = {"routes": 0, "ident": 0, "rows": 0, "longer": 0, "shorter": 0, "gate_changed": 0}
for d in map(pathlib.Path, sys.argv[1:]):
    o, u, s = rows(d / "old.tsv"), rows(d / "unset.tsv"), rows(d / "set.tsv")
    if o is None or s is None:
        print("%-20s incomplete" % d.name); continue
    ident = all(filecmp.cmp(d / ("old" + x), d / ("unset" + x), shallow=False) for x in (".tsv", "_gate.tsv"))
    lon = [(k, o[k][0], s[k][0], o[k][1], s[k][1]) for k in o if k in s and s[k][0] > o[k][0]]
    sho = [(k, o[k][0], s[k][0]) for k in o if k in s and s[k][0] < o[k][0]]
    miss = set(o) ^ set(s)
    ncut = re.search(r"(\d+) LUT arc", (d / "set.log").read_text())
    go, gs = gate(d / "old.gate"), gate(d / "set.gate")
    vo, vs = go.split()[1] if go.startswith("CERET") else go, gs.split()[1] if gs.startswith("CERET") else gs
    wo = re.search(r"worst_guarded=(\S+)", go); ws = re.search(r"worst_guarded=(\S+)", gs)
    print("%-20s unset==old %-5s rows %3d longer %2d shorter %d rows_only_one_side %d cut %s | gate old %s %s -> set %s %s" % (
        d.name, ident, len(o), len(lon), len(sho), len(miss), ncut.group(1) if ncut else "?", vo, wo.group(1) if wo else "", vs, ws.group(1) if ws else ""))
    for k, a, b, ca, cb in lon:
        print("    longer %s: %s %s -> %s %s" % (k[-60:], a, ca, b, cb))
    tot["routes"] += 1; tot["ident"] += ident; tot["rows"] += len(o); tot["longer"] += len(lon); tot["shorter"] += len(sho)
    tot["gate_changed"] += (go != gs)
print("TOTAL", tot)
