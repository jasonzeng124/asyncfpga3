#!/usr/bin/env python3
"""cmp4.py REF_CA CAND -- what rulec_cmp.py does not compare, per band: the last verify run's rows (verify.txt up to
the logs: rule, key[:70], int margin) and each constraint's dependencies (report.txt "every constraint": rule, int
margin and the "depends on: LINE(-sens)" list, in the order corner_audit prints them; the row texts are rulec's own
and are left out).  Prints the first difference of each and one summary line: VERIFY=... DEPS=...

At full precision a sensitivity prints with up to 3 decimals and may differ from the Python's integer by < 1 ps per
scaled arc on its path: DEPS then counts lines whose LIST of lines (names only) differs as DIFF, and lines whose
names agree but some value differs as NEAR (max |difference| reported)."""
import re, sys

def vrows(p):
    out = []
    with open(p) as f:
        lines = f.read().split("\n")
    for i, l in enumerate(lines):
        if i < 3:
            continue
        if l == "":
            break
        out.append(l)
    return lines[:2], out

def deps(p):
    out, cur = [], None
    on = False
    for l in open(p):
        l = l.rstrip("\n")
        if l.startswith("every constraint, worst first"):
            on = True
            continue
        if not on:
            continue
        if l == "":
            break
        if l.startswith("             depends on: "):
            cur[1] = l[len("             depends on: "):]
        else:
            f = l.split()
            cur = [(f[0], f[1]), ""]
            out.append(cur)
    return out

def parse_dep(s):
    d = []
    for x in re.findall(r"([A-Za-z0-9_]+)\(-([^)]*)\)", s):
        d.append((x[0], x[1]))
    return d

def main():
    ref, cand = sys.argv[1], sys.argv[2]
    res = []
    for b in ("0.20", "0.31"):
        rh, r = vrows("%s/rule_%s/verify.txt" % (ref, b))
        ch, c = vrows("%s/rule_%s/verify.txt" % (cand, b))
        if rh == ch and r == c:
            v = "SAME"
        else:
            v = "DIFF"
            i = next((i for i in range(max(len(r), len(c))) if i >= len(r) or i >= len(c) or r[i] != c[i]), None)
            print("  verify %s: header ref %s cand %s; first row diff %s:\n    ref : %s\n    cand: %s" % (
                b, rh[1:], ch[1:], i, r[i] if i is not None and i < len(r) else "<eof>",
                c[i] if i is not None and i < len(c) else "<eof>"))
        rd, cd = deps("%s/rule_%s/report.txt" % (ref, b)), deps("%s/rule_%s/report.txt" % (cand, b))
        if [x[0] for x in rd] != [x[0] for x in cd]:
            dd = "DIFF(rows)"
            i = next((i for i in range(max(len(rd), len(cd))) if i >= len(rd) or i >= len(cd) or rd[i][0] != cd[i][0]), None)
            print("  deps %s: constraint order/margins differ at %s: ref %s cand %s" % (
                b, i, rd[i][0] if i is not None and i < len(rd) else "-", cd[i][0] if i is not None and i < len(cd) else "-"))
        else:
            ndiff = nnear = 0
            mx = 0.0
            for (k, a), (_, z) in zip(rd, cd):
                if a == z:
                    continue
                pa, pz = parse_dep(a), parse_dep(z)
                if [x[0] for x in pa] != [x[0] for x in pz]:
                    ndiff += 1
                    if ndiff <= 3:
                        print("  deps %s %s: ref %s\n                  cand %s" % (b, k, a[:200], z[:200]))
                    continue
                for (_, va), (_, vz) in zip(pa, pz):
                    if va != vz:
                        if va == "all" or vz == "all":
                            mx = float("inf")
                        else:
                            mx = max(mx, abs(float(va) - float(vz)))
                nnear += 1
            dd = "SAME" if not ndiff and not nnear else ("DIFF(%d)" % ndiff if ndiff else "NEAR(%d, max %.3g ps)" % (nnear, mx))
        res.append("%s VERIFY=%s DEPS=%s" % (b, v, dd))
    print(" ; ".join(res))

main()
