#!/usr/bin/env python3
"""muxn_scan.py TREE ROUTED_JSON -- one line: TREE's tighten.muxn_decode_sites() on a routed netlist (sites read / notes),
plus a structural count independent of it: parents with >= 3 cells named <parent>.uj<k>.u (bdc_muxn joins) and how many
of those the structural filter would skip silently (no <parent>.uor, a missing <parent>.ua<k>.u, or non-contiguous k)."""
import json, pathlib, re, sys
from collections import defaultdict
tree, rj = pathlib.Path(sys.argv[1]).resolve(), pathlib.Path(sys.argv[2])
sys.path.insert(0, str(tree / "cells/verify"))
import tighten as T
r = T.muxn_decode_sites(rj)
sites, notes = r if r else ([], [])
cells = T.canon_routed_cells(list(json.loads(rj.read_text())["modules"].values())[0].get("cells", {}))
joins = defaultdict(set)
for cn in cells:
    m = re.match(r"^(.*)\.uj(\d+)\.u$", cn)
    if m:
        joins[m.group(1)].add(int(m.group(2)))
big = {p: ks for p, ks in joins.items() if len(ks) >= 3}
skip = [p for p, ks in big.items() if sorted(ks) != list(range(len(ks))) or p + ".uor" not in cells
        or not all("%s.ua%d.u" % (p, k) in cells for k in ks)]
par = sorted({s[0] for s in sites})
print("muxn parents %d (n=%s) read %d (%d decode sites) notes %d silent_skip %d%s" % (
    len(big), ",".join(str(len(big[p])) for p in sorted(big)), len(par), len(sites), len(notes), len(skip),
    "".join(" | NOTE " + n[:200] for n in notes) + "".join(" | SKIP " + p for p in skip)))
