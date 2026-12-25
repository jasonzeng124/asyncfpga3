#!/usr/bin/env python3
"""s13x.py GRAPHDIR SIZES -- main's extra rows on h13d's s13d_storage.py model (same functions, unmodified): the recurrence split
with ALL sites (incl. NEEDS-BDC) at a REALISTIC stage wire, which h13d's table lacks (it has split_b1000 = buildable at wire
1000, and split_all0 = all sites at wire 0 + FIFO slots).  Rows:
  split_a1000   split + all sites, wire 1000, greedy with pair look-ahead (no FIFO slots)
  split_a1000f  split + the bound procedure (all sites, FIFO slots) at wire 1000
  split_b0      split + buildable only, wire 0, pair look-ahead
  split_all0    re-computed here, as h13d (a check that this script reproduces h13d's row)"""
import os, sys
sys.path.insert(0, os.environ["S13D"])
import s13d_storage as S

def main():
    d, sizes = sys.argv[1], sys.argv[2]
    g0 = S.G(d); g0.use_aliases = True
    base_P = g0.period()[0]
    fz = S.fused_on_ring(g0)
    print("graph %s base_P %d fused_on_ring %d" % (d, base_P, len(fz)))
    for name, argv, wire, fifo in (("split_all0", ["--all-sites", "--wire", "0"], 0, True),
                                   ("split_a1000", ["--all-sites", "--wire", "1000"], 1000, False),
                                   ("split_a1000f", ["--all-sites", "--wire", "1000"], 1000, True),
                                   ("split_b0", ["--all-sites", "--buildable-only", "--wire", "0"], 0, False)):
        if not fz:
            print(name, "no fused cell on the ring"); continue
        s = S.load_search(argv)
        g = S.G(d); g.use_aliases = True
        kp = {}
        for inst, ring, off, n_el in fz:
            kp[inst] = min(n_el, S.ring_keep(g, inst, ring))
            S.unfuse(g, inst, off, n_el, kp[inst])
        g.stage_wire = wire
        gs = g.copy(); log = []
        if fifo:
            g2, e2 = S.bound(s, gs, sizes, argv, log); ch = e2
        else:
            cands = S.cands_of(s, gs, sizes, argv)
            ch, cur = S.greedy(s, gs, cands, pairs=True, log=log)
            g2 = S.apply_all(s, gs, ch)
        P = g2.period()[0]
        print("%-13s P %6d gain %.3f edits %d: %s" % (name, P, base_P / P, len(ch), " ".join(ch)[:300]))

main()
