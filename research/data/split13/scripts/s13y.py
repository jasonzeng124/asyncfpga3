#!/usr/bin/env python3
"""s13y.py GRAPHDIR SIZES -- helper split13: the model's prediction for THIS arm's procedure: the recurrence split
(h13d's fused_on_ring / ring_keep / unfuse, unmodified) followed by the flow's OWN storage search exactly as the flow
row runs it (search.py --all-sites --buildable-only --wire 1000, greedy single edits, stop under 300 ps: pairs=False).
Also the plain split (no storage edit).  Library use of research/tools/h13d/s13d_storage.py (S13D) and eventgraph (EG)."""
import os, sys
sys.path.insert(0, os.environ["S13D"])
import s13d_storage as S

d, sizes = sys.argv[1], sys.argv[2]
g0 = S.G(d); g0.use_aliases = True
base_P = g0.period()[0]
fz = S.fused_on_ring(g0)
argv = ["--all-sites", "--buildable-only", "--wire", "1000"]
s = S.load_search(argv)
g = S.G(d); g.use_aliases = True
for inst, ring, off, n_el in fz:
    S.unfuse(g, inst, off, n_el, min(n_el, S.ring_keep(g, inst, ring)))
g.stage_wire = 1000
p_split = g.period()[0]
cands = S.cands_of(s, g, sizes, argv)
log = []
ch, cur = S.greedy(s, g.copy(), cands, pairs=False, log=log)
g2 = S.apply_all(s, g, ch)
P = g2.period()[0]
lam, cyc = g2.period()
rows, fl, tok = S.describe(g2, cyc)
top = sorted(rows, key=lambda r: -(r[2] + r[3]))[:3]
print("%s base %d fused_on_ring %d | split_only P %d gain %.3f | split_flow P %d gain %.3f edits %s | cls %s top %s" % (
    d, base_P, len(fz), p_split, base_P / p_split, P, base_P / P, " ".join(ch) or "-", S.classify(g2, rows, fl),
    ", ".join("%s %d/%d" % (k, r, f) for k, t, r, f in top)))
