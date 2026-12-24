#!/usr/bin/env python3
"""Per-cell prediction table for pulse_top: what the GLS says under each wire model, and the wire delays the
inertial model filters with.

    python3 cells/hw/pulse_width/pulse_predict.py BUILDDIR GLSDIR X > predicted.tsv

BUILDDIR: the build (pulse_top_routed.json, xray_arcs.tsv from fullstack.sh); GLSDIR: pulse_gls.py's WORK at band X
(gls_transp.tsv, gls_inertl.tsv).  Columns:
  g b kind kA kB                cell, DUT kind, arm lengths
  p_ra p_rb                     GLS ring periods through arm A / B (transport build), ps
  w_ring                        (p_rb - p_ra) / 2: the calibration the board does, done in the GLS
  w_go_r w_go_f                 the pulse width at the generator's output in the GLS (rising / falling launch)
  f_transp f_inertl             flop toggles per launch edge in the GLS, each wire model
  n_wire dmax_fm dmax_sm        the DUT path's routed wires (generator output -> ... -> flop clock pin), their largest
                                delay at FAST_MIN / SLOW_MAX (prjxray, xray_arcs.tsv)
  dmax_x dsum_x                 that largest wire and the sum of the path's wires at band X
"""
import csv
import json
import re
import sys
import pathlib

B, G = 8, 16
KINDS = ["W", "L1", "L2", "L8", "C4", "C16", "RM", "RF"]
ARM_A = {1: 2, 4: 2, 10: 2, 7: 3, 11: 2}
ARM_B = {0: 1, 3: 1, 6: 1, 9: 1, 12: 1, 1: 2, 4: 2, 10: 2, 2: 2, 5: 2, 7: 3, 11: 3, 8: 3, 13: 3, 14: 5, 15: 9}


def chain(kind):
    """the DUT path as cell-name suffixes, generator first, flop last"""
    if kind in ("W", "RM", "RF"):
        mid = []
    elif kind[0] == "L":
        mid = ["dl.lk[%d].u" % i for i in range(int(kind[1:]))]
    else:
        mid = ["dc.us_in"] + ["dc.c4[%d].cc" % i for i in range(int(kind[1:]))]
    return ["ug"] + mid + ["tff"]


def main():
    bd, gd, x = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2]), float(sys.argv[3])
    arcs = {}
    for r in csv.DictReader(open(bd / "xray_arcs.tsv"), delimiter="\t"):
        if r["kind"] != "IC":
            continue
        sc, dc = r["src"].rsplit("/", 1)[0], r["dst"].rsplit("/", 1)[0]
        arcs.setdefault((sc, dc), []).append((int(r["fast_min_ps"]), int(r["slow_max_ps"]), r["flag"]))
    cells = {}
    rj = json.load(open(bd / "pulse_top_routed.json"))
    top = [m for m in rj["modules"].values() if len(m.get("cells", {})) > 100][0]
    for cn in top["cells"]:
        m = re.match(r"grp\[(\d+)\]\.c\[(\d+)\]\.(.*)$", cn)
        if m:
            cells.setdefault((int(m.group(1)), int(m.group(2))), []).append(cn)
    gls = {}
    for model in ("transp", "inertl"):
        for r in csv.DictReader(open(gd / ("gls_%s.tsv" % model)), delimiter="\t"):
            gls[(model, int(r["g"]), int(r["b"]), r["phase"])] = r
    cols = ["g", "b", "kind", "kA", "kB", "p_ra", "p_rb", "w_ring", "w_go_r", "w_go_f", "f_transp", "f_inertl",
            "f_neg_transp", "f_neg_inertl", "n_wire", "dmax_fm", "dmax_sm", "dmax_x", "dsum_x"]
    print("\t".join(cols))
    for g in range(G):
        for b in range(B):
            kind = KINDS[(g + b) % 8]
            names = cells[(g, b)]

            def find(suffix):
                hit = [n for n in names if n.endswith("." + suffix)]
                if len(hit) != 1:
                    sys.exit("pulse_predict: cell %d,%d: %d cells end in .%s" % (g, b, len(hit), suffix))
                return hit[0]
            path = [find(s) for s in chain(kind)]
            wires = []
            for a, c in zip(path, path[1:]):
                w = arcs.get((a, c))
                if not w or len(w) != 1:
                    sys.exit("pulse_predict: cell %d,%d: %s -> %s has %s arcs" % (g, b, a, c, w))
                wires.append(w[0])
            dx = [fm + x * (sm - fm) for fm, sm, _ in wires]
            t = gls.get(("transp", g, b, "PULSE"))
            i_ = gls.get(("inertl", g, b, "PULSE"))
            ra, rb = gls.get(("transp", g, b, "RA")), gls.get(("transp", g, b, "RB"))
            nt, ni = gls.get(("transp", g, b, "NEG")), gls.get(("inertl", g, b, "NEG"))
            if not (t and i_ and ra and rb and nt and ni):
                sys.exit("pulse_predict: cell %d,%d missing GLS rows" % (g, b))
            pra, prb = int(ra["ring_ps"]), int(rb["ring_ps"])
            row = [g, b, kind, ARM_A.get(g, 1), ARM_B[g], pra, prb, "%.1f" % ((prb - pra) / 2),
                   t["w_go_r"], t["w_go_f"],
                   "%.3f" % (int(t["tq_toggles"]) / int(t["nl"])), "%.3f" % (int(i_["tq_toggles"]) / int(i_["nl"])),
                   "%.3f" % (int(nt["tq_toggles"]) / int(nt["nl"])), "%.3f" % (int(ni["tq_toggles"]) / int(ni["nl"])),
                   len(wires), max(fm for fm, _, _ in wires), max(sm for _, sm, _ in wires),
                   "%.0f" % max(dx), "%.0f" % sum(dx)]
            print("\t".join(str(v) for v in row))


if __name__ == "__main__":
    main()
