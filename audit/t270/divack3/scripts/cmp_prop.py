#!/usr/bin/env python3
"""cmp_prop.py A B [label]: compare two corner_audit output dirs laid out like a corpus pack (rule_0.20/, rule_0.31/, rule/).
Per band and merged: sizes.vh proposals (per line: same / B longer / B shorter, by how many elements), negative_sized.tsv
rows (margin, fix column), verify.txt last-iteration below-slack count. Prints one summary line per band + details."""
import sys, re, pathlib
A, B = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2])
lab = sys.argv[3] if len(sys.argv) > 3 else ""
def sizes(p):
    d = {}
    if not p.exists(): return None
    for l in p.read_text().splitlines():
        m = re.match(r"`define\s+(\S+)\s+(\d+)", l)
        if m: d[m.group(1)] = int(m.group(2))
    return d
def neg(p):
    if not p.exists(): return None
    rows = [l.split("\t") for l in p.read_text().splitlines()[1:] if l.strip()]
    return {r[2]: (int(r[1]), r[3] if len(r) > 3 else "") for r in rows}
def ver(p):
    if not p.exists(): return "-"
    m = re.search(r"iterations (\d+), sized constraints below slack (\d+)", p.read_text())
    return "%s/%s" % (m.group(1), m.group(2)) if m else "?"
def lines(p):
    d = {}
    if not p.exists(): return d
    for l in p.read_text().splitlines():
        f = l.split("\t")
        if f and f[0].startswith("BD_SZ"): d[f[0]] = f[-1]
    return d
tot = 0
for sub in ("rule_0.20", "rule_0.31", "rule"):
    sa, sb = sizes(A / sub / "sizes.vh"), sizes(B / sub / "sizes.vh")
    na, nb = neg(A / sub / "negative_sized.tsv"), neg(B / sub / "negative_sized.tsv")
    if sa is None or sb is None:
        print("%s %s: missing sizes (%s %s)" % (lab, sub, sa is None, sb is None)); continue
    keys = sorted(set(sa) | set(sb))
    longer = [(k, sa.get(k), sb.get(k)) for k in keys if sa.get(k) is not None and sb.get(k) is not None and sb[k] > sa[k]]
    shorter = [(k, sa.get(k), sb.get(k)) for k in keys if sa.get(k) is not None and sb.get(k) is not None and sb[k] < sa[k]]
    only = [k for k in keys if (k in sa) != (k in sb)]
    negdiff = []
    if na is not None and nb is not None:
        for k in sorted(set(na) | set(nb)):
            if na.get(k) != nb.get(k): negdiff.append((k, na.get(k), nb.get(k)))
    tot += len(longer) + len(shorter) + len(only) + len(negdiff)
    print("%s %-9s lines %3d  B_longer %d  B_shorter %d  only_one_side %d  neg_rows A %s B %s  neg_diffs %d  verify(it/bad) A %s B %s" % (
        lab, sub, len(keys), len(longer), len(shorter), len(only), len(na or {}), len(nb or {}), len(negdiff),
        ver(A / sub / "verify.txt"), ver(B / sub / "verify.txt")))
    la, lb = lines(A / sub / "lines.tsv"), lines(B / sub / "lines.tsv")
    for k, x, y in longer + shorter:
        print("   %s %s: %s -> %s (%+d)  A: %s | B: %s" % (lab, k, x, y, y - x, la.get(k, "")[:110], lb.get(k, "")[:110]))
    for k in only: print("   %s only one side: %s" % (lab, k))
    for k, x, y in negdiff: print("   %s neg %s: A %s B %s" % (lab, k, x, y))
print("%s TOTAL differences %d" % (lab, tot))
