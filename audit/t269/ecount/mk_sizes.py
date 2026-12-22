#!/usr/bin/env python3
"""T269 ecount: the shipped sizes of a rebuilt route for corner_audit's sizes.vh: the last in-place sizer round's
sizes.vh of OUR build (bld/NAME/sizer/rN/sizes.vh, what the route was sized to) with the spec's TRIMS applied; compared
line by line with the farm record's sizes_I.vh (+ trims).  usage: mk_sizes.py NAME SPEC FARM_AUTO_DIR IT OUT_VH"""
import glob, os, re, sys
name, spec, fa, it, out = sys.argv[1:6]
RS = "/tmp/bot/w/research"
rd = lambda p: {m.group(1): int(m.group(2)) for m in (re.match(r"`define\s+(\S+)\s+(\d+)", l) for l in open(p)) if m}
rounds = sorted(glob.glob("/tmp/bot/t269/ecount/bld/%s/sizer/r*/sizes.vh" % name),
                key=lambda p: int(re.search(r"/r(\d+)/", p).group(1)))
own_p = rounds[-1]
lines = open(own_p).read().splitlines()
sp = dict(l.split("=", 1) for l in open(spec if spec.startswith("/") else os.path.join(RS, spec)).read().splitlines()
          if "=" in l and not l.startswith("#"))
tr = {}
if sp.get("TRIMS", "-") not in ("-", ""):
    for l in open(os.path.join(RS, sp["TRIMS"])):
        if "=" in l:
            a, b = l.strip().split("=")
            tr[a] = int(b)
with open(out, "w") as f:
    for l in lines:
        m = re.match(r"(`define\s+)(\S+)(\s+)(\d+)(.*)$", l)
        if m and m.group(2) in tr:
            l = "%s%s%s%d%s" % (m.group(1), m.group(2), m.group(3), tr[m.group(2)], m.group(5))
        f.write(l + "\n")
own = rd(out)
farm = rd(os.path.join(fa, "sizes_%s.vh" % it))
farm.update(tr)
diff = [k for k in set(own) | set(farm) if own.get(k) != farm.get(k)]
print("%s: own %s (+%d trims) vs farm sizes_%s.vh: %d macros, %d differ%s" %
      (name, os.path.relpath(own_p, "/tmp/bot/t269/ecount"), len(tr), it, len(own), len(diff),
       (" e.g. " + ", ".join("%s %s/%s" % (k, own.get(k), farm.get(k)) for k in sorted(diff)[:4])) if diff else ""))
