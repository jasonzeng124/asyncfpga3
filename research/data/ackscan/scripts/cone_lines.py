#!/usr/bin/env python3
"""cone_lines.py FLAT_JSON TOP LINK LINES_TSV KERNEL -- the line-level half of the detector: the instances a data walk
from LINK's latch outputs reaches without crossing more storage (what a row launched at LINK's C node measures at
level 1), and every shipped line of KERNEL (lines_all.tsv) whose binding site is one of them.  A line there whose
D is at least the lap (LINK's ack -> uhold -> chain -> datapath -> LINK's D: the sender divider's own datapath, ~ its
rule A line) can be bound by the lap; a shorter one cannot."""
import sys, csv, re
sys.path.insert(0, __import__("os").path.dirname(__file__))
from ackscan import build, inst, RE_BD_LATCH
path, top, L, lt, K = sys.argv[1:6]
edges, back, stops, types, drv = build(path, top)
qs = [s for s in stops if inst(s).startswith(L + ".lat.")]
seen, st = set(qs), list(qs)
while st:
    u = st.pop()
    for d, _ in edges.get(u, ()):
        if d not in seen:
            seen.add(d)
            if d not in stops:
                st.append(d)
cone = {inst(p) for p in seen}
units = {c.split(".")[0] for c in cone}
print("# %s: %d latch outputs, cone %d pins, units %s" % (L, len(qs), len(seen), sorted(units)))
for r in csv.DictReader(open(lt), delimiter="\t"):
    if r["kernel"] != K:
        continue
    site = re.sub(r"\$LUT[56]", "", r["site"]).split("/")[0]
    if site in cone or site in units:
        print("\t".join([r["kernel"], r["seed"], r["macro"], r["size_shipped"], r["D_ps"], r["rule"], r["site"], r["oncycle"]]))
