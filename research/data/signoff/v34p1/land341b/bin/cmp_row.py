#!/usr/bin/env python3
"""cmp_row.py REF NEW [IGNORE,...] -- dynbuf result rows field for field (key=value), ignoring the named keys (default tree:
the checkout's commit). Prints the fields that differ; exit 0 if none."""
import sys
def rd(f): return dict(kv.split("=", 1) for kv in open(f).readline().split() if "=" in kv)
a, b = rd(sys.argv[1]), rd(sys.argv[2]); ign = set((sys.argv[3] if len(sys.argv) > 3 else "tree").split(","))
d = [(k, a.get(k), b.get(k)) for k in sorted(set(a) | set(b)) if k not in ign and a.get(k) != b.get(k)]
for k, x, y in d: print("DIFF %s: ref %s new %s" % (k, x, y))
print("IDENTICAL field for field (%d fields; ignored %s)" % (len(set(a) | set(b)), ",".join(sorted(ign))) if not d else "%d field(s) differ" % len(d))
sys.exit(1 if d else 0)
