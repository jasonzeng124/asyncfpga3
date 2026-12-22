#!/usr/bin/env python3
"""Judge pulse_top's board table against the two wire models.

    python3 cells/hw/pulse_width/pulse_judge.py MEASURED.tsv PREDICTED.tsv

MEASURED.tsv: pulse_measure.py's (per cell: the width w the board measured by its own rings, the fraction f of
launched pulses that toggled the flop).  PREDICTED.tsv: pulse_predict.py's (per cell: the GLS ring periods, the DUT
path's largest routed wire dmax_x at the GLS band).

Each model's rule is applied to the width THE BOARD measured (never to the GLS's width):
  TRANSPORT (the flow: prims.v ICBUF -DGLS_TRANSPORT_IC, GLS_FID LUT / CARRY4): a pulse passes every wire and cell
      unchanged; the only filter is the flop's assumed clock minimum pulse width, TMPW 70 ps, decided at random in
      [50, 90] ps.  Arrives if |w| > 90, not if |w| < 50.
  INERTIAL (ICBUF as a specify path): a pulse narrower than a wire's delay dies on that wire.  Arrives if
      |w| > max(90, 1.15 * D), not if |w| < 0.85 * min-bound(D) (or < 50), D = dmax_x * s, s = the board's ring
      periods over the GLS's (median p_ra ratio: the board's band relative to the GLS's).
  Board: arrived if f >= 0.75, not if f <= 0.25, half otherwise (one launch polarity passes: rise / fall asymmetry).
A cell counts for a model only where both that model and the board decide.  Prints, per kind, the board's threshold
bracket (largest |w| that did not arrive, smallest |w| above which every cell arrived) beside each model's; then
  AGREE transport a/n inertial b/m
  === BOARD: TRANSPORT-LIKE === | === BOARD: INERTIAL-LIKE === | === BOARD: NEITHER (...) ===
A model is matched only when >= 90 % of the discriminating cells AND >= 90 % of all cells it decides agree with the board.
Exit 0 when a verdict is printed; 1 when fewer than 8 cells discriminate (the two models predict differently and
the board decided): then the run does not separate the models.
"""
import csv
import statistics
import sys

KINDS = ["W", "L1", "L2", "L8", "C4", "C16", "RM", "RF"]
T_LO, T_HI = 50.0, 90.0


def judge(measp, predp):
    meas = {(int(r["g"]), int(r["b"])): r for r in csv.DictReader(open(measp), delimiter="\t")}
    pred = {(int(r["g"]), int(r["b"])): r for r in csv.DictReader(open(predp), delimiter="\t")}
    keys = sorted(set(meas) & set(pred))
    s = statistics.median(float(meas[k]["p_ra"]) / float(pred[k]["p_ra"]) for k in keys)
    print("board / GLS ring period ratio s = %.3f (median over %d cells; scales the GLS's wire delays)" % (s, len(keys)))
    agree = {"transport": [0, 0], "inertial": [0, 0]}
    disc = [0, 0, 0]          # cells where the models differ and the board decided: [n, transport right, inertial right]
    per_kind = {k: [] for k in KINDS}
    for k in keys:
        m, p = meas[k], pred[k]
        aw, f = abs(float(m["w"])), float(m["f"])
        sig = float(m["sigma_w"])
        board = 1 if f >= 0.75 else 0 if f <= 0.25 else None
        tp = 1 if aw - sig > T_HI else 0 if aw + sig < T_LO else None
        d = float(p["dmax_x"]) * s
        ip = 1 if aw - sig > max(T_HI, 1.15 * d) else 0 if (aw + sig < 0.85 * d or aw + sig < T_LO) else None
        per_kind[m["kind"]].append((aw, f, d))
        for name, pr in (("transport", tp), ("inertial", ip)):
            if pr is not None and board is not None:
                agree[name][1] += 1
                agree[name][0] += int(pr == board)
        if tp is not None and ip is not None and tp != ip and board is not None:
            disc[0] += 1
            disc[1] += int(tp == board)
            disc[2] += int(ip == board)
    print("%-4s %3s %22s %10s %12s %s" % ("kind", "n", "board threshold (ps)", "transport", "inertial D", "cells |w|:f"))
    for kind in KINDS:
        rows = sorted(per_kind[kind])
        if not rows:
            continue
        no = [aw for aw, f, d in rows if f < 0.5]
        yes = [aw for aw, f, d in rows if f >= 0.5]
        lo = max(no) if no else None
        above = [aw for aw, f, d in rows if all(f2 >= 0.5 for aw2, f2, d2 in rows if aw2 >= aw)]
        hi = min(above) if above else None       # None: even the widest cell of this kind did not arrive
        br = "(%s, %s)" % ("%.0f" % lo if lo is not None else "-", "%.0f" % hi if hi is not None else "-")
        if lo is not None and hi is not None and lo > hi:
            br += " NONMONO"
        dmed = statistics.median(d for _, _, d in rows)
        print("%-4s %3d %22s %10s %12.0f %s" % (kind, len(rows), br, "50-90", dmed,
                                                " ".join("%.0f:%.2f" % (aw, f) for aw, f, _ in rows)))
    print("AGREE transport %d/%d inertial %d/%d; discriminating cells %d (transport right %d, inertial right %d)"
          % (agree["transport"][0], agree["transport"][1], agree["inertial"][0], agree["inertial"][1],
             disc[0], disc[1], disc[2]))
    if disc[0] < 8:
        print("=== NO SEPARATION: only %d cells where the models differ and the board decided ===" % disc[0])
        return 1
    ft, fi = disc[1] / disc[0], disc[2] / disc[0]
    # a model is matched only if it is right on the discriminating cells AND on every other cell it decides (the
    # discriminating cells all have transport = arrives, inertial = dies, so a board that passes most pulses at
    # random would otherwise look transport-like: the shuffled-f negative control in pulse_selfcheck.py)
    at = agree["transport"][0] / max(1, agree["transport"][1])
    ai = agree["inertial"][0] / max(1, agree["inertial"][1])
    mt = ft >= 0.9 and at >= 0.9          # the board matches transport
    mi = fi >= 0.9 and ai >= 0.9          # the board matches inertial
    if mt and not mi and fi < 0.5:
        print("=== BOARD: TRANSPORT-LIKE (%.0f %% of the discriminating cells, %.0f %% of all it decides) ==="
              % (100 * ft, 100 * at))
    elif mi and not mt and ft < 0.5:
        print("=== BOARD: INERTIAL-LIKE (%.0f %% of the discriminating cells, %.0f %% of all it decides) ==="
              % (100 * fi, 100 * ai))
    else:
        print("=== BOARD: NEITHER (transport %.0f %% / %.0f %%, inertial %.0f %% / %.0f %% of %d discriminating / all "
              "decided cells): the threshold table above is the answer ===" % (100 * ft, 100 * at, 100 * fi, 100 * ai,
                                                                             disc[0]))
    return 0


if __name__ == "__main__":
    sys.exit(judge(sys.argv[1], sys.argv[2]))
