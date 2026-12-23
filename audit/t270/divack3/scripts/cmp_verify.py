#!/usr/bin/env python3
"""cmp_verify.py A B: per band, the final verify.txt margins (rule, key -> margin) of two runs: how many moved, by how much."""
import sys, re, pathlib
for sub in ("rule_0.20", "rule_0.31"):
    def rd(d):
        r = {}
        p = pathlib.Path(d) / sub / "verify.txt"
        if not p.exists(): return r
        for l in p.read_text().splitlines()[3:]:
            m = re.match(r"(\S+)\s+(.+?)\s+([+-]\d+)$", l)
            if m: r[(m.group(1), m.group(2).strip())] = int(m.group(3))
        return r
    a, b = rd(sys.argv[1]), rd(sys.argv[2])
    ks = set(a) & set(b)
    d = sorted(((b[k] - a[k]), k) for k in ks if a[k] != b[k])
    print("%s %s: %d common rows, %d moved; deltas min %s max %s; only A %d only B %d" % (sys.argv[3] if len(sys.argv) > 3 else "", sub, len(ks), len(d),
          d[0][0] if d else 0, d[-1][0] if d else 0, len(set(a) - set(b)), len(set(b) - set(a))))
