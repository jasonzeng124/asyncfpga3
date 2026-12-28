#!/usr/bin/env python3
"""cmp_routes.py ARM_AUTO_DIR CTL_AUTO_DIR IT [IT_CTL] -- one route of the flow's sizing loop, arm vs control, from the
farm's saved auto/ files: P (it_I.txt), the critical cycle (cyc_I.txt: arcs, tokens, per-instance ps), the matched
line lengths the in-place sizer built (sizes_I.vh, and sizes_I_trim.vh after the trim step), the rule's rows
(neg_I.txt) and the sizer's rounds (sizer_I.txt last line). Prints a compact side-by-side."""
import re, sys, os


def sizes(p):
    d = {}
    if os.path.exists(p):
        for l in open(p):
            m = re.match(r"`define (BD_SZ_\S+) (\d+)", l)
            if m: d[m.group(1)] = int(m.group(2))
    return d


def cyc(p):
    if not os.path.exists(p): return None, {}
    L = open(p).read().splitlines()
    hdr = L[0] if L else ""
    d = {}
    for l in L[1:]:
        m = re.match(r"\s+(\S+)\s+chain\s+(\d+) \(\s*(\d+) el\)\s+inter-wire\s+(\d+)\s+other\s+(\d+)", l)
        if m: d[m.group(1)] = tuple(int(x) for x in m.groups()[1:])
    return hdr, d


def first(p, pat=r"P=(\d+)"):
    if not os.path.exists(p): return None
    m = re.search(pat, open(p).read()); return m.group(1) if m else None


def main():
    A, C, ia = sys.argv[1], sys.argv[2], sys.argv[3]
    ic = sys.argv[4] if len(sys.argv) > 4 else ia
    print("P            arm %s   ctl %s" % (first("%s/it_%s.txt" % (A, ia)), first("%s/it_%s.txt" % (C, ic))))
    print("P untrimmed  arm %s   ctl %s" % (first("%s/it_%s_untrimmed.txt" % (A, ia)), first("%s/it_%s_untrimmed.txt" % (C, ic))))
    for tag, f in (("sizer", "sizer_%s.txt"), ("rule rows", "neg_%s.txt")):
        def last(d, i):
            p = "%s/%s" % (d, f % i)
            if not os.path.exists(p): return "-"
            L = [l for l in open(p).read().splitlines() if l.strip()]
            return (L[-1][:110] if tag == "sizer" else "%d row(s)" % max(0, len(L) - 1)) if L else "-"
        print("%-12s arm %s\n%-12s ctl %s" % (tag, last(A, ia), "", last(C, ic)))
    for suf in ("", "_trim"):
        sa, sc = sizes("%s/sizes_%s%s.vh" % (A, ia, suf)), sizes("%s/sizes_%s%s.vh" % (C, ic, suf))
        if not sa or not sc: continue
        keys = sorted(set(sa) | set(sc))
        dif = [(k, sa.get(k), sc.get(k)) for k in keys if sa.get(k) != sc.get(k)]
        print("lines%-6s  arm %d lines %d el   ctl %d lines %d el   differ %d (arm longer %d, shorter %d, only-one %d)" % (
            suf, len(sa), sum(sa.values()), len(sc), sum(sc.values()), len(dif),
            sum(1 for _, a, c in dif if a is not None and c is not None and a > c),
            sum(1 for _, a, c in dif if a is not None and c is not None and a < c),
            sum(1 for _, a, c in dif if a is None or c is None)))
        for k, a, c in sorted(dif, key=lambda x: -abs((x[1] or 0) - (x[2] or 0)))[:12]:
            print("    %-62s arm %-4s ctl %-4s" % (k.replace("BD_SZ_BRIDGE_I_UDUT_", ""), a, c))
    ha, da = cyc("%s/cyc_%s.txt" % (A, ia)); hc, dc = cyc("%s/cyc_%s.txt" % (C, ic))
    print("cycle arm: %s\ncycle ctl: %s" % (ha, hc))
    keys = list(dict.fromkeys(list(da) + list(dc)))
    print("    %-28s %22s   %22s" % ("instance", "arm chain/el/wire/oth", "ctl chain/el/wire/oth"))
    for k in keys:
        f = lambda t: "%5d/%3d/%5d/%5d" % t if t else "%22s" % "-"
        print("    %-28s %22s   %22s" % (k, f(da.get(k)), f(dc.get(k))))
    ta = [sum(v[i] for v in da.values()) for i in (0, 2, 3)]; tc = [sum(v[i] for v in dc.values()) for i in (0, 2, 3)]
    print("    %-28s chain %d wire %d other %d   |   chain %d wire %d other %d" % ("TOTAL", *ta, *tc))


main()
