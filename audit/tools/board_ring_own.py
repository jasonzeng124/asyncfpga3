#!/usr/bin/env python3
"""Audit's own decode of ring-oscillator readbacks (xsdb raw logs) and own fits.

Independent of cells/hw/ro_many_measure.py and carry_fit.py (written from the log format:
48-bit words printed by xsdb -hex least-significant byte first; data = bits 0-31, addr = 32-35,
run = 36, ovf = 37, tag = 40-47 (0xA5); WINDOW = host microseconds between run=1 and run=0;
period_ps = window_us * 1e6 / count, averaged over the repeats).

  board_ring_own.py ratio AUG_RAW_DIR TONIGHT_RAW_DIR            # ring128: tonight / August per ring
  board_ring_own.py carry RAW_DIR PREDICTED.tsv                  # carry_ro_top: own x, yc, yf fit
"""
import glob
import os
import re
import statistics as st
import sys

import numpy as np

TAG = 0xA5


def dec(h):
    w = int.from_bytes(bytes.fromhex(h), "little")
    return dict(data=w & 0xFFFFFFFF, addr=(w >> 32) & 0xF, run=(w >> 36) & 1, ovf=(w >> 37) & 1, tag=(w >> 40) & 0xFF)


def read_raw(d):
    """{(g, slot): [period_ps per repeat]}, problems"""
    per, bad = {}, []
    for f in sorted(glob.glob(os.path.join(d, "g*.log"))):
        txt = open(f).read()
        g = int(re.search(r"g(\d+)\.log$", f).group(1))
        if ("GROUPDONE %d" % g) not in txt:
            bad.append("g%d incomplete" % g)
            continue
        win = {int(r): int(us) for gg, r, us in re.findall(r"^WINDOW (\d+) (\d+) (\d+)$", txt, re.M)}
        for gg, rep, a, h in re.findall(r"^COUNT (\d+) (\d+) (\d+) ([0-9a-fA-F]+)$", txt, re.M):
            x = dec(h)
            if int(gg) != g or x["tag"] != TAG or x["addr"] != int(a) or x["ovf"] or x["run"] or x["data"] in (0, 0xFFFFFFFF):
                bad.append("g%d rep %s slot %s word %s" % (g, rep, a, h))
                continue
            per.setdefault((g, int(a)), []).append(win[int(rep)] * 1e6 / x["data"])
    return per, bad


def pct(v, p):
    v = sorted(v)
    k = (len(v) - 1) * p / 100.0
    lo = int(k)
    hi = min(lo + 1, len(v) - 1)
    return v[lo] + (v[hi] - v[lo]) * (k - lo)


def ratio(aug, ton):
    A, ba = read_raw(aug)
    T, bt = read_raw(ton)
    print("problems: august %d, tonight %d" % (len(ba), len(bt)))
    keys = sorted(set(A) & set(T))
    print("rings in both: %d (august %d, tonight %d)" % (len(keys), len(A), len(T)))
    LENS = [7, 15, 31, 63]
    r = {k: st.mean(T[k]) / st.mean(A[k]) for k in keys}
    allr = list(r.values())
    print("all: median %.4f p05 %.4f p95 %.4f min %.4f max %.4f mean %.5f sd %.5f" % (
        st.median(allr), pct(allr, 5), pct(allr, 95), min(allr), max(allr), st.mean(allr), st.stdev(allr)))
    for L in LENS:
        v = [r[k] for k in keys if LENS[(k[0] + k[1]) % 4] == L]
        print("len %2d: n %d median %.4f min %.4f max %.4f" % (L, len(v), st.median(v), min(v), max(v)))
    sp = {k: (max(T[k]) - min(T[k])) / st.mean(T[k]) for k in T}
    spa = {k: (max(A[k]) - min(A[k])) / st.mean(A[k]) for k in A}
    print("widest window-to-window spread: tonight %.3f %%, august %.3f %%" % (100 * max(sp.values()), 100 * max(spa.values())))
    # same die?  per-ring deviation from its length's median, august vs tonight
    def dev(P):
        out = {}
        for L in LENS:
            ks = [k for k in keys if LENS[(k[0] + k[1]) % 4] == L]
            m = st.median(st.mean(P[k]) for k in ks)
            for k in ks:
                out[k] = st.mean(P[k]) / m - 1
        return out
    da, dt = dev(A), dev(T)
    x = np.array([da[k] for k in keys]); y = np.array([dt[k] for k in keys])
    print("per-ring deviation from its length median: sd august %.4f, tonight %.4f, Pearson r %.5f" % (
        x.std(), y.std(), np.corrcoef(x, y)[0, 1]))
    # does the ratio depend on the ring's period (a fixed additive offset would)?
    p = np.array([st.mean(A[k]) for k in keys]); rr = np.array([r[k] for k in keys])
    b1, b0 = np.polyfit(p / 1000.0, rr, 1)
    print("ratio vs august period: slope %.2e per ns, intercept %.5f (a pure scale gives slope 0)" % (b1, b0))
    # fit tonight = s * august + d (ps)
    tp = np.array([st.mean(T[k]) for k in keys])
    s, d = np.polyfit(p, tp, 1)
    print("tonight = %.5f * august + %.1f ps" % (s, d))


def carry(raw, predp):
    import csv
    P, bad = read_raw(raw)
    print("problems: %d" % len(bad), bad[:5])
    pred = {(int(r["g"]), int(r["b"])): r for r in csv.DictReader(open(predp), delimiter="\t")}
    KINDS = ["L8", "C1", "C4", "F8", "C16", "L16", "C32", "F16"]
    rows = []
    for (g, b), v in sorted(P.items()):
        q = pred[(g, b)]
        kind = q["kind"] + q["n"]
        assert kind == KINDS[(g + b) % 8], (g, b, kind)
        if q["flag"] != "ok":
            continue
        rows.append((g, b, kind, st.mean(v), float(q["lo_ps"]), float(q["R_ps"]), float(q["C_ps"]), float(q["F_ps"])))
    print("rings measured %d, flag ok %d" % (len(P), len(rows)))

    def fit(rs, cols=("R", "C", "F"), free_fixed=False):
        # minimise sum(((m - lo - x R - yc C - yf F [- dc*isC - df*isF]) / m)^2)
        A, bb = [], []
        for g, b, kind, m, lo, R, C, F in rs:
            row = [R / m, C / m, F / m]
            if free_fixed:
                row += [(kind[0] == "C") / m, (kind[0] == "F") / m]
            A.append(row); bb.append((m - lo) / m)
        A = np.array(A); bb = np.array(bb)
        sol, res, rk, sv = np.linalg.lstsq(A, bb, rcond=None)
        r = bb - A @ sol
        dof = max(1, len(bb) - A.shape[1])
        cov = np.linalg.inv(A.T @ A) * (r @ r) / dof
        return sol, np.sqrt(np.diag(cov)), r
    sol, se, r = fit(rows)
    print("own absolute fit: x %.4f +- %.4f, yc %.4f +- %.4f, yf %.4f +- %.4f; median |resid| %.2f %%, max %.2f %%" % (
        sol[0], se[0], sol[1], se[1], sol[2], se[2], 100 * np.median(abs(r)), 100 * max(abs(r))))
    sol2, se2, r2 = fit(rows, free_fixed=True)
    print("own slope fit (free fixed cost per C / F ring): x %.4f, yc %.4f +- %.4f, yf %.4f +- %.4f, C fixed %.0f ps, F fixed %.0f ps" % (
        sol2[0], sol2[1], se2[1], sol2[2], se2[2], sol2[3], sol2[4]))
    # jackknife over groups
    gs = sorted({x[0] for x in rows})
    jk = [fit([x for x in rows if x[0] != g])[0] for g in gs]
    n = len(gs)
    for i, nm in enumerate(("x", "yc", "yf")):
        v = [s[i] for s in jk]
        print("jackknife sigma %s: %.4f" % (nm, ((n - 1) / n * sum((a - st.mean(v)) ** 2 for a in v)) ** 0.5))
    # each kind's own position at the fitted x: solve one-parameter fit per C / F kind
    for k in ("C16", "C32", "F8", "F16"):
        rs = [x for x in rows if x[2] == k]
        col = 6 if k[0] == "C" else 7
        num = sum(((m - lo - sol[0] * R) / m) * (t / m) for (g, b, kind, m, lo, R, C, F), t in ((x, x[col]) for x in rs))
        den = sum((x[col] / x[3]) ** 2 for x in rs)
        print("y from %s alone (x fixed at own fit): %.3f (n %d)" % (k, num / den, len(rs)))
    # where does each measured ring sit inside its own [FAST_MIN, SLOW_MAX] period?
    for k in KINDS:
        rs = [x for x in rows if x[2] == k]
        if rs:
            pos = [(m - lo) / (R + C + F) for g, b, kind, m, lo, R, C, F in rs]
            print("  %-4s n %d measured period at %.3f of its own [FAST_MIN, SLOW_MAX] span (median), range %.3f-%.3f, median %.0f ps" % (
                k, len(rs), st.median(pos), min(pos), max(pos), st.median(x[3] for x in rs)))


if __name__ == "__main__":
    if sys.argv[1] == "ratio":
        ratio(sys.argv[2], sys.argv[3])
    else:
        carry(sys.argv[2], sys.argv[3])
