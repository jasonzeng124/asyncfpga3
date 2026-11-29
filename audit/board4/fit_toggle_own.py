#!/usr/bin/env python3
"""fit_toggle_own.py (audit, board item 50): own decode of the raw xsdb readbacks and own fit of the band model.

    python3 -I fit_toggle_own.py RAW_DIR PREDICTED.tsv [MEASURED.tsv]

Decode (no research code): every 'WINDOW g rep us' and 'COUNT g rep slot hexword' line of RAW_DIR/gNN.log; the word is
little-endian bytes (TAG 0xA5 in the top byte, the count in the low 32 bits); the slot's ring is g*8 + slot; period
(ps) = window_us * 1e6 / count, averaged over the repetitions. Checks: the tag, the slot echo in the word, no zero /
saturated count. Fit: P = LO + x R + yr B + yf F over the 64 rings (predicted.tsv's lo_ps / R_ps / C_ps (RAM span) /
F_ps (flop span)), least squares on relative residuals (each row divided by the measured period), with a jackknife
over the 8 groups for the uncertainties. Prints own per-ring periods against MEASURED.tsv when given.
"""
import csv
import glob
import os
import re
import sys

import numpy as np

raw, predp = sys.argv[1], sys.argv[2]
pred = {(int(r["g"]), int(r["b"])): r for r in csv.DictReader(open(predp), delimiter="\t")}
per = {}
bad = []
for f in sorted(glob.glob(os.path.join(raw, "g*.log"))):
    win = {}
    for l in open(f):
        w = l.split()
        if not w:
            continue
        if w[0] == "WINDOW":
            win[(int(w[1]), int(w[2]))] = int(w[3])
        elif w[0] == "COUNT":
            g, rep, slot = int(w[1]), int(w[2]), int(w[3])
            word = int.from_bytes(bytes.fromhex(w[4]), "little")
            tag, addr, cnt = word >> 40, (word >> 32) & 0xF, word & 0xFFFFFFFF
            if tag != 0xA5 or addr != slot or cnt in (0, 0xFFFFFFFF):
                bad.append((f, l.strip()))
                continue
            per.setdefault((g, slot), []).append(win[(g, rep)] * 1e6 / cnt)
meas = {k: sum(v) / len(v) for k, v in per.items()}
print("decoded rings %d (counts per ring %s); problems %d" % (len(meas), sorted(set(len(v) for v in per.values())), len(bad)))
for b in bad[:5]:
    print("  ", b)
if len(sys.argv) > 3:
    theirs = {(int(r["g"]), int(r["b"])): float(r["measured_ps"]) for r in csv.DictReader(open(sys.argv[3]), delimiter="\t")}
    d = [abs(meas[k] - theirs[k]) for k in theirs if k in meas]
    print("own periods vs their measured.tsv: %d rings, max |diff| %.3f ps" % (len(d), max(d)))
keys = sorted(meas)


def fit(ks):
    A = np.array([[float(pred[k]["R_ps"]), float(pred[k]["C_ps"]), float(pred[k]["F_ps"])] for k in ks])
    y = np.array([meas[k] - float(pred[k]["lo_ps"]) for k in ks])
    wt = np.array([1.0 / meas[k] for k in ks])
    c, *_ = np.linalg.lstsq(A * wt[:, None], y * wt, rcond=None)
    return c


c = fit(keys)
jk = np.array([fit([k for k in keys if k[0] != g]) for g in range(8)])
sd = np.sqrt(7.0 / 8.0 * ((jk - jk.mean(0)) ** 2).sum(0))
res = [abs(meas[k] - (float(pred[k]["lo_ps"]) + c[0] * float(pred[k]["R_ps"]) + c[1] * float(pred[k]["C_ps"])
                      + c[2] * float(pred[k]["F_ps"]))) / meas[k] for k in keys]
print("own fit: x = %.4f +- %.4f   yr (RAM) = %.4f +- %.4f   yf (FF) = %.4f +- %.4f   (jackknife over groups)" % (
    c[0], sd[0], c[1], sd[1], c[2], sd[2]))
print("relative residuals: median %.2f %%, max %.2f %%" % (100 * sorted(res)[len(res) // 2], 100 * max(res)))
for kind in ("B", "T"):
    for n in ("1", "2", "4", "8"):
        ks = [k for k in keys if pred[k]["kind"] == kind and pred[k]["n"] == n]
        if ks:
            r = [(meas[k] - (float(pred[k]["lo_ps"]) + c[0] * float(pred[k]["R_ps"]) + c[1] * float(pred[k]["C_ps"])
                             + c[2] * float(pred[k]["F_ps"]))) / meas[k] for k in ks]
            print("  %s%s: median residual %+.2f %%" % (kind, n, 100 * sorted(r)[len(r) // 2]))
