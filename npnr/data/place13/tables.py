#!/usr/bin/env python3
"""tables.py OUTDIR KERNEL... -- npnr place13: markdown tables from pull.py's outputs (OUTDIR/K.loop.tsv, .cells.tsv,
.channels.tsv, .lever.tsv) for the README."""
import csv
import os
import sys

d = sys.argv[1]


def rd(p):
    with open(p) as f:
        return list(csv.DictReader(f, delimiter="\t"))


def short(s, n=44):
    s = s.replace("ujoin.u.genblk1.genblk1.genblk1.gt.", "ujoin.").replace(".many.stage", ".stage")
    s = s.replace(".u.genblk1.genblk1.", ".").replace("genblk1.", "")
    return s if len(s) <= n else s[:n - 1] + "~"


for k in sys.argv[2:]:
    print("\n#### %s: the binding loop (SLOW_MAX; wire + cell ps per pass; dist = Manhattan slices)\n" % k)
    print("| from | to | sites | dist | kind | rise | fall | crit |")
    print("|---|---|---|---|---|---|---|---|")
    for r in rd(os.path.join(d, k + ".loop.tsv")):
        sites = "%s -> %s" % (r["from_site"], r["to_site"]) if r["from_site"] else ""
        print("| %s | %s | %s | %s | %s | %s | %s | %s |" % (short(r["from"]), short(r["to"]), sites, r["dist"],
                                                          r["kind"], r["rise_wire+cell"], r["fall_wire+cell"],
                                                          r["crit"]))
    print("\n#### %s: what pulls each loop cell (its RLOC cluster); per group: connections, SA share (crit^8), HeAP "
          "share (B2B), the group's centroid, its distance from the cell\n" % k)
    print("| cell | kind | site | cluster | SA optimum (d) | SA dom | HeAP optimum (d) | HeAP dom | groups |")
    print("|---|---|---|---|---|---|---|---|---|")
    for r in rd(os.path.join(d, k + ".cells.tsv")):
        gs = []
        for g in r["groups"].split(";"):
            f = g.split()
            if len(f) < 6:
                continue
            name, n, sa, h, at, dd = f[0], f[1][1:], f[2][2:], f[3][1:], f[4][1:], f[5][1:]
            if sa in ("0%",) and h in ("0%",):
                continue
            gs.append("%s %s: %s / %s @%s d%s" % (name, n, sa, h, at, dd))
        print("| %s | %s | %s | %s | %s (%s) | %s | %s (%s) | %s | %s |" % (
            short(r["cell"], 40), r["kind"], r["site"], r["cluster"].replace(" +", " with "), r["sa_opt"],
            r["sa_dist"], r["sa_dom"], r["heap_opt"], r["heap_dist"], r["heap_dom"], "; ".join(gs)))
    ch = rd(os.path.join(d, k + ".channels.tsv"))
    print("\n#### %s: every link stage's worst cycle (%d distinct; the 12 nearest the period, then totals)\n"
          % (k, len(ch)))
    print("| slack ps | ratio ps | hops | hs wire ps | enable-pulled SA | enable-pulled HeAP | crit < 0.5 | link stages |")
    print("|---|---|---|---|---|---|---|---|")
    T = [0, 0, 0, 0]
    for i, r in enumerate(ch):
        hw = int(r["hs_wire"])
        T[0] += hw
        T[1] += int(r["enable_sa_wire"])
        T[2] += int(r["enable_heap_wire"])
        T[3] += int(r["crit_lt_0.5_wire"])
        if i < 12:
            print("| %s | %s | %s | %d | %.0f %% | %.0f %% | %.0f %% | %s |" % (
                r["slack"], r["ratio"], r["hops"], hw, 100.0 * int(r["enable_sa_wire"]) / max(hw, 1),
                100.0 * int(r["enable_heap_wire"]) / max(hw, 1), 100.0 * int(r["crit_lt_0.5_wire"]) / max(hw, 1),
                r["link_stages"][:60]))
    print("| all %d | | | %d | %.0f %% | %.0f %% | %.0f %% | |" % (len(ch), T[0], 100.0 * T[1] / T[0],
                                                               100.0 * T[2] / T[0], 100.0 * T[3] / T[0]))
    lv = os.path.join(d, k + ".lever.tsv")
    if os.path.exists(lv):
        print("\n#### %s: one-cell re-optimisation of the loop's clusters under each weighting (rest held)\n" % k)
        print("| weights | loop hs wire ps | model | free wire ps | model | P ps | model P |")
        print("|---|---|---|---|---|---|---|")
        for r in rd(lv):
            print("| %s | %s | %s | %s | %s | %s | %s |" % (r["variant"], r["hs_wire"], r["hs_wire_model"],
                                                        r["free_wire"], r["free_wire_model"], r["P"], r["P_model"]))
