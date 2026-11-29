#!/usr/bin/env python3
"""cmp_gls.py (audit T201): own one-group GLS periods of toggle_ro_top vs the walk's linear prediction (predicted.tsv).

    python3 -I cmp_gls.py GLS_ALL.txt PRED_DIR

GLS_ALL lines: '<route> <field> [x y] g<G> RING <b> <period_ps|DEAD> <edges>'. PRED_DIR/<route>/predicted.tsv.
Prediction: min -> LO; max -> LO + R + C + F; band x y -> LO + x R + y (C + F) (C = RAM span, F = flop span).
Prints every ring off by more than 1 ps per arc, or dead, and a per-kind summary.
"""
import collections
import csv
import sys

pred = {}
for route in ("s1", "s2"):
    for r in csv.DictReader(open("%s/%s/predicted.tsv" % (sys.argv[2], route)), delimiter="\t"):
        pred[(route, r["ring"])] = r
rows = []
for ln in open(sys.argv[1]):
    p = ln.split()
    route, field = p[0], p[1]
    if field == "band":
        x, y = float(p[2]), float(p[3]); rest = p[4:]
    else:
        x = y = None; rest = p[2:]
    g = int(rest[0][1:]); b = int(rest[2])
    r = pred[(route, "g%d.b%d" % (g, b))]
    lo, R, C, F, na = (float(r[k]) for k in ("lo_ps", "R_ps", "C_ps", "F_ps", "arcs"))
    P = lo if field == "min" else lo + R + C + F if field == "max" else lo + x * R + y * (C + F)
    if rest[3] == "DEAD":
        rows.append((route, field, x, y, g, b, r["kind"] + r["n"], P, None, int(rest[4]), na))
    else:
        rows.append((route, field, x, y, g, b, r["kind"] + r["n"], P, int(rest[3]), int(rest[4]), na))
bad = 0
summ = collections.defaultdict(list)
for route, field, x, y, g, b, k, P, Pg, n, na in sorted(rows, key=lambda t: (t[0], t[1], t[4], t[5])):
    pt = field if field != "band" else "band %.3g/%.3g" % (x, y)
    if Pg is None:
        print("%s %-14s g%d.b%d %-4s DEAD (%d edges) walk %.0f" % (route, pt, g, b, k, n, P)); bad += 1
        summ[(route, k)].append(None); continue
    d = Pg - P
    summ[(route, k)].append(d / P)
    if abs(d) > 2 * na + 2:
        bad += 1
        print("%s %-14s g%d.b%d %-4s GLS %6d walk %8.0f  %+6.0f ps (%+.2f %%)  edges %d" % (route, pt, g, b, k, Pg, P, d,
                                                                                   100 * d / P, n))
print("runs %d; off by more than 2 ps per arc or dead: %d" % (len(rows), bad))
for key in sorted(summ):
    v = summ[key]
    dead = sum(1 for t in v if t is None)
    live = [t for t in v if t is not None]
    print("%s %-4s runs %2d dead %d  max |GLS/walk - 1| %.3f %%" % (key[0], key[1], len(v), dead,
                                                                 100 * max(abs(t) for t in live) if live else -1))
