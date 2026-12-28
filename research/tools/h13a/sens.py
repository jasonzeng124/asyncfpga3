#!/usr/bin/env python3
"""sens.py DESIGNS_TSV RUN_DIR -- PROGRAM 13 a (helper h13a): table.py's class shares with the static iteration depth
shifted by -1 / 0 / +1 register (its convention: the last register an iteration's tokens enter is counted, which a
transfer-time measurement does not see), D = max(depth + delta, ring registers)."""
import json
import math
import sys

DES, R = sys.argv[1:3]
ks = [l.split("\t")[0] for l in open(DES) if not l.startswith("#")]


def run(delta):
    S = dict(i=0.0, ii=0.0, iii=0.0, iv=0.0)
    L = 0.0
    for k in ks:
        J = {t: json.load(open("%s/%s.%s.json" % (R, k, t))) for t in ("om", "pick")}
        To, Tp = sum(J["om"]["cycles"]), sum(J["pick"]["cycles"])
        lk = math.log(To / Tp)
        L += lk
        dT = To - Tp
        acc = 0.0
        for h in J["om"]["loops"]:
            A = {t: {x: sum(c["loops"][h][x] for c in J[t]["calls"]) for x in ("backs", "excl", "incl", "rr_sum",
                                                                                 "lat_n")} for t in J}
            w = lk * (A["om"]["excl"] - A["pick"]["excl"]) / dT if dT else 0.0
            acc += w
            nested = any(g != h and int(g) in J["om"]["loops"][h]["body"] for g in J["om"]["loops"])
            if not A["om"]["backs"] or (nested and A["om"]["excl"] < 0.5 * A["om"]["incl"]):
                S["iv"] += w
                continue
            q = {}
            for t in J:
                II = A[t]["excl"] / A[t]["backs"]
                D = max(J[t]["loops"][h]["iter_depth"] + delta, A[t]["rr_sum"] / A[t]["lat_n"])
                q[t] = (II, D, max(1.0, D / II), max(1.0, II / D))
            a = math.log(q["om"][0] / q["pick"][0])
            if abs(a) < 1e-12:
                S["iii"] += w
                continue
            S["i"] += w * math.log(q["om"][1] / q["pick"][1]) / a
            S["ii"] += w * math.log(q["pick"][2] / q["om"][2]) / a
            S["iii"] += w * math.log(q["om"][3] / q["pick"][3]) / a
        S["iv"] += lk - acc
    return "  ".join("%s %.1f %%" % (x, 100 * v / L) for x, v in S.items())


for d in (-1, 0, 1):
    print("static iteration depth %+d register: %s" % (d, run(d)))
