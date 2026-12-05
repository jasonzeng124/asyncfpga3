#!/usr/bin/env python3
"""compare.py LADDER_TSV ROLES_TSV ITEM63_DIR -- ours / Dynamatic for collatz, ns per iteration, at margin and at the
knife edge, with every input named. Ours: vec_slope.py slopes (the measured-band GLS of each rung: LADDER_TSV; silicon
for the shipped routes: item 63's board logs, ITEM63_DIR/collatz_sS.board.log, claude/board 45e1f95cde
results/2026-12-02-item63-v16-all-seeds/seedS/kernels/collatz_sS/board.log). Our edge on silicon is PREDICTED as the
GLS's edge slope x that route's board / GLS factor (the shipped rung's; item 65 measures it).
Dynamatic (quoted, not recomputed): the headline's collatz at the measured band, dyn_sta.py, 9.45 ns per iteration
(research/data/suite/headline_v16/v16final_corner_namefix.md: 4 dyn_wrap.py routes, 1.00 cycle per iteration); board
item 64 (research/data/dynsil/board/README.md) on its own 4 routes: STA K->K at the band 9355 / 10283 / 10465 / 9881 ps,
GLS edge 8100 / 8010 / 8075 / 7900 ps, silicon edge (highest all-right grid point) 148.15 / 133.33 / 142.86 / 133.33 MHz.
Our headline figure (static P at the measured band, median of 4 routes): 14.10 ns per iteration (same file)."""
import os, re, subprocess, sys
R = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "..", ".."))
L = {}
for l in open(sys.argv[1]):
    f = l.rstrip("\n").split("\t")
    if f[0] != "seed":
        L[(f[0], f[1])] = f
roles = {}
for l in open(sys.argv[2]):
    f = l.split()
    if len(f) == 3:
        roles[(f[0], f[1])] = f[2]
def slope(p):
    o = subprocess.run([sys.executable, os.path.join(R, "research/tools/suite/vec_slope.py"), p], capture_output=True, text=True).stdout
    return float(re.search(r"([\d.]+) ns per iteration", o).group(1))
S = "1234"
mean = lambda v: sum(v) / len(v)
ship_gls = {s: float(L[(s, "ship")][7]) for s in S}
ke_gls = {s: float(L[(s, "ke")][7]) for s in S}
edge_gls = {s: float(L[(s, roles[(s, "edge")])][7]) for s in S}
ship_si = {s: slope(os.path.join(sys.argv[3], "collatz_s%s.board.log" % s)) for s in S}
f = {s: ship_si[s] / ship_gls[s] for s in S}
edge_si = {s: edge_gls[s] * f[s] for s in S}
ke_si = {s: ke_gls[s] * f[s] for s in S}
sta = [9355, 10283, 10465, 9881]; gls_e = [8100, 8010, 8075, 7900]; si_mhz = [148.15, 133.33, 142.86, 133.33]
si_e = [1e6 / m for m in si_mhz]                       # ps
k_si = mean([a / b for a, b in zip(sta, si_e)])          # f_edge / f_STA, mean of the 4 routes
k_gls = mean([b / a for a, b in zip(sta, gls_e)])        # GLS edge / STA period
D_sta = 9.45; D_si = D_sta / k_si; D_gls = D_sta * k_gls
D_si_own = mean(si_e) / 1000; D_gls_own = mean(gls_e) / 1000
print("per seed (ns per iteration):")
print("  seed  ship GLS  ship silicon (item 63)  board/GLS  ke GLS  edge rung  edge GLS  edge silicon (predicted)  edge/ship")
for s in S:
    print("  %s     %.3f    %.3f                  %.4f     %.3f  %-5s      %.3f    %.3f                     %.3f"
          % (s, ship_gls[s], ship_si[s], f[s], ke_gls[s], roles[(s, "edge")], edge_gls[s], edge_si[s], edge_gls[s] / ship_gls[s]))
O = {"ship_gls": mean(list(ship_gls.values())), "ship_si": mean(list(ship_si.values())), "ke_gls": mean(list(ke_gls.values())),
     "edge_gls": mean(list(edge_gls.values())), "edge_si": mean(list(edge_si.values())), "ke_si": mean(list(ke_si.values()))}
print("means: ship GLS %.3f, ship silicon %.3f, ke GLS %.3f, edge GLS %.3f, edge silicon (pred.) %.3f; edge / ship %.3f (GLS)"
      % (O["ship_gls"], O["ship_si"], O["ke_gls"], O["edge_gls"], O["edge_si"], O["edge_gls"] / O["ship_gls"]))
print("Dynamatic: item 64 f_edge / f_STA mean %.3f (period ratio %.3f), GLS edge / STA %.3f; headline 9.45 ns -> silicon edge %.2f ns,"
      " GLS edge %.2f ns; on item 64's own routes: silicon edge %.2f ns, GLS edge %.2f ns" % (k_si, 1 / k_si, k_gls, D_si, D_gls, D_si_own, D_gls_own))
rows = [("both with margin, static (the headline's form): our P at the band (median) / Dynamatic's STA at the band", 14.10, D_sta),
        ("both with margin, ours on silicon (item 63) / Dynamatic's STA", O["ship_si"], D_sta),
        ("ours with margin (silicon, item 63) / Dynamatic at its silicon edge (headline routes: 9.45 / %.3f)" % k_si, O["ship_si"], D_si),
        ("  the same, Dynamatic on item 64's own routes", O["ship_si"], D_si_own),
        ("ours at the rule's knife edge (ke, silicon pred.) / Dynamatic at its silicon edge (headline routes)", O["ke_si"], D_si),
        ("BOTH AT THE KNIFE EDGE: ours at the GLS's edge (silicon pred.) / Dynamatic at its silicon edge (headline routes)", O["edge_si"], D_si),
        ("  the same, Dynamatic on item 64's own routes", O["edge_si"], D_si_own),
        ("both at the GLS's edge (sim / sim): ours / Dynamatic (headline routes: 9.45 x %.3f)" % k_gls, O["edge_gls"], D_gls),
        ("  the same, Dynamatic on item 64's own routes", O["edge_gls"], D_gls_own)]
print("| comparison | ours (ns / iteration) | Dynamatic (ns / iteration) | ours / Dynamatic |")
print("|---|---|---|---|")
for t, a, b in rows:
    print("| %s | %.2f | %.2f | **%.2f** |" % (t, a, b, a / b))
e = O["edge_si"] / O["ship_si"]
print("suite-wide IF collatz's two edge factors held for every kernel: 0.916 (both with margin) x %.3f (ours: edge / ship, silicon pred.)"
      " / %.3f (Dynamatic: edge / STA period) = %.2f; Dynamatic at its edge, ours with margin: 0.916 x %.3f = %.2f" % (e, 1 / k_si, 0.916 * e * k_si, k_si, 0.916 * k_si))
