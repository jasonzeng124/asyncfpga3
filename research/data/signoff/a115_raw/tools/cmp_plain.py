#!/usr/bin/env python3
"""cmp_plain.py PLAIN ROUTE... -- the plain runs (corner_audit --no-size, band 0.20) at before (a3cb05fa07) and raw
(a115_raw): every Ch row's margin and delta in both, the verdict line of each, and the count of other report.txt /
verdict.tsv lines that differ (the out-dir path line excluded)."""
import os, re, sys
plain, routes = sys.argv[1], sys.argv[2:]
RX = re.compile(r"^  Ch\s+([+-]\d+)\s+(\S+) RAM hold: bound (-?\d+) ps vs (-?\d+) ps needed \(best \+ delta (-?\d+) ps")
for r in routes:
    rep = {t: open(os.path.join(plain, t, r, "report.txt")).read().splitlines() for t in ("before", "raw")}
    ver = {t: open(os.path.join(plain, t, r, "verdict.tsv")).read().splitlines() for t in ("before", "raw")}
    ch = {t: {m.group(2).replace("bridge_i.udut.", ""): (int(m.group(1)), int(m.group(5))) for m in map(RX.match, rep[t]) if m}
          for t in rep}
    print("== %s plain (band 0.20, --no-size)" % r)
    for k in sorted(set(ch["before"]) | set(ch["raw"])):
        b, a = ch["before"].get(k), ch["raw"].get(k)
        print("  Ch %s: margin %s -> %s (delta %s -> %s, %+d ps)" % (k, "%+d" % b[0] if b else None, "%+d" % a[0] if a else None,
              b[1] if b else None, a[1] if a else None, (a[1] - b[1]) if a and b else 0))
    oth = lambda L: [x for x in L if not x.startswith("  Ch ") and "corner_sdf:" not in x]
    print("  verdict before: %s" % ver["before"][0])
    print("  verdict raw:    %s" % ver["raw"][0])
    print("  other report.txt lines that differ: %d; verdict.tsv lines that differ: %d" % (
        sum(1 for x, y in zip(oth(rep["before"]), oth(rep["raw"])) if x != y) + abs(len(oth(rep["before"])) - len(oth(rep["raw"]))),
        sum(1 for x, y in zip(ver["before"], ver["raw"]) if x != y) + abs(len(ver["before"]) - len(ver["raw"]))))
