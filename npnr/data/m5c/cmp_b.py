#!/usr/bin/env python3
"""cmp_b.py PY_ROWS CPP_DUMP [--fam E,A,B,J] [-v] -- M5c part 1's per-row check: the Python reference's variant (a) / (b)
of one audit run (signoff_size.py's signoff_rows.tsv for the base run, or so_dump.py's JSON of any run) against
rulec_size --signoff's dump of the same run (key, rule, status, a, b, credit, how).
Per family (row key's first word: E, A, B, J, and every other rule as 'other'): rows in both, (a) equal, (b) equal,
(b) within 1 ps, and the rows that differ (key, Python a / b / how, C++ a / b / how).  Exit 0 if every row of the
checked families is in both and equal in (b), else 1."""
import json, sys


def load_py(p):
    rows = {}
    if p.endswith(".json"):
        d = json.load(open(p))
        for k, (rule, a, b, how, knob) in d["rows"].items():
            rows[k] = (rule, a, b, how)
        return rows
    for i, ln in enumerate(open(p)):
        if i == 0:
            continue
        f = ln.rstrip("\n").split("\t")
        k, rule, a, b, how = f[0], f[1], f[2], f[3], f[5] if len(f) > 5 else ""
        rows[k] = (rule, None if a == "None" else float(a), None if b == "None" else float(b), how)
    return rows


def load_cpp(p):
    rows = {}
    for ln in open(p):
        if ln.startswith("#") or ln.startswith("key\t"):
            continue
        f = ln.rstrip("\n").split("\t")
        k, rule, st, a, b, cr, how = f[:7]
        rows[k] = (rule, None if a == "None" else float(a), float(b), how)
    return rows


def fam(k):
    w = k.split(" ", 1)[0]
    return w if w in ("E", "A", "B", "J") else "other"


def main():
    a = sys.argv[1:]
    v = "-v" in a
    fams = ["E", "A", "B", "J"]
    if "--fam" in a:
        fams = a[a.index("--fam") + 1].split(",")
    py, cp = load_py(a[0]), load_cpp(a[1])
    tot = {}
    diffs = []
    for k in sorted(set(py) | set(cp)):
        f = fam(k)
        t = tot.setdefault(f, {"py": 0, "cpp": 0, "both": 0, "a_eq": 0, "b_eq": 0, "b_1ps": 0})
        if k in py:
            t["py"] += 1
        if k in cp:
            t["cpp"] += 1
        if k not in py or k not in cp:
            diffs.append((f, k, py.get(k), cp.get(k)))
            continue
        t["both"] += 1
        pa, pb = py[k][1], py[k][2]
        ca, cb = cp[k][1], cp[k][2]
        if pa == ca:
            t["a_eq"] += 1
        if pb == cb:
            t["b_eq"] += 1
        if pb is not None and cb is not None and abs(pb - cb) <= 1:
            t["b_1ps"] += 1
        if pb != cb or pa != ca:
            diffs.append((f, k, py[k], cp[k]))
    ok = True
    for f in sorted(tot):
        t = tot[f]
        chk = f in fams
        if chk and (t["b_eq"] != t["both"] or t["py"] != t["cpp"] or t["both"] != t["py"]):
            ok = False
        print("%-5s %s py %4d cpp %4d both %4d  (a) equal %4d  (b) equal %4d  (b) within 1 ps %4d"
              % (f, "checked" if chk else "       ", t["py"], t["cpp"], t["both"], t["a_eq"], t["b_eq"], t["b_1ps"]))
    for f, k, p, c in diffs:
        if f in fams or v:
            print("DIFF %s %s\n   py  %s\n   cpp %s" % (f, k, p, c))
    print("RESULT", "SAME" if ok else "DIFFERS", "(families %s)" % ",".join(fams))
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
