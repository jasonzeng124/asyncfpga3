#!/usr/bin/env python3
"""toggle_pulse.py -- the clock pulse every toggle stage of toggle_ro_top gives its RAM / flop, against the ring.

    python3 cells/hw/toggle_ring/toggle_pulse.py XRAY.sdf [--tsv OUT.tsv]

WHY (claude/audit T201, 2026-11-29, pre-run): a toggle stage's clock is clk = a ^ d(a), d = a delayed by PW LUT1s.
It is high from the edge of a through the XOR's direct input until the same edge arrives through the delay line,
and low from then until the NEXT edge of a, one ring loop later.  On the first build of item 50 a T1 ring's whole
loop was about as long as the delay line, so the clock-low time was -226 .. +374 ps (s1 grp[5].ro[5] negative: the
next edge arrived before the pulse ended) and the GLS lost the ring.  Nothing checked it.  This does, from the
route's prjxray SDF (cells/gls/fid/xray_delay.py, the routed JSON's instance names), per stage:

    high(f) = (a -> pd[0] -> ... -> pd[PW-1] -> ux.I_delayed -> ux.O) - (a -> ux.I_direct -> ux.O)
    low(f)  = L(f) - high(f),   L = one ring loop = toggle_predict.py's period / 2
    RAM:    the port's clock period = L (one rising clock edge per loop)

at the four corners of the band (x, y) in {0, 1}^2, x = LUT / wire / site-pip arcs (FAST_MIN .. SLOW_MAX),
y = RAM and flop arcs; every term is linear in (x, y), so the four corners bound every band point.  The clock net
from ux.O to the RAM / flop pin carries both edges of the pulse, so it cancels (transport delays, as the GLS).

Limits (DS187 v1.21 as read by claude/audit 15:47: no minimum pulse width row for the slice flip-flop or for the
block RAM; the largest CLB pulse-width row is the distributed RAM's T_MPW_LRAM 1.25 ns; F_MAX_BRAM_WF_NC 388.20 MHz
at -1 = 2.576 ns): high >= 1250 ps and low >= 1250 ps for every stage, and L >= 2576 ps for every RAM stage, at every
corner, FAST_MIN included (a die anywhere in prjxray's band).  Exit 0 = every stage meets them; 1 = some stage does
not (listed); 2 = a stage's pulse path could not be walked.
"""
import importlib.util
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
spec = importlib.util.spec_from_file_location("toggle_predict", os.path.join(HERE, "toggle_predict.py"))
tp = importlib.util.module_from_spec(spec)
spec.loader.exec_module(tp)

H_MIN, L_MIN, RAM_PERIOD_MIN = 1250, 1250, 2576
CORNERS = [(0.0, 0.0), (0.0, 1.0), (1.0, 0.0), (1.0, 1.0)]


def at(w, x):
    """an arc's (FAST_MIN, SLOW_MIN, SLOW_MAX) triple at band position x (gen.py's band interpolation)"""
    return w[0] + x * (w[2] - w[0])


def stage_pulse(E, R, pref, i):
    """-> (direct arcs, delayed arcs) for stage i of the ring with prefix pref, or raise"""
    x_inst = "%string.st[%d].ux" % (pref, i)
    ins = [s for s in E if s.startswith(x_inst + "/") and any(d == x_inst + "/O6" for d, _, _ in E[s])]
    if len(ins) != 2:
        raise ValueError("%s: %d XOR inputs" % (x_inst, len(ins)))
    direct = delayed = None
    for pin in ins:
        drv = R.get(pin)
        if drv is None:
            raise ValueError("%s undriven" % pin)
        if ".pd[" in drv[0]:
            delayed = pin
        else:
            direct = pin
    if direct is None or delayed is None:
        raise ValueError("%s: no direct / delayed input" % x_inst)
    a = R[direct][0]                                   # the stage's input node, a/O6
    arcs_d = [R[direct][1], iop(E, direct, x_inst + "/O6")]
    arcs_p = [R[delayed][1], iop(E, delayed, x_inst + "/O6")]
    node = R[delayed][0]                               # pd[PW-1]/O6
    hops = 0
    while node != a:
        inst = node.rpartition("/")[0]
        if ".pd[" not in inst or hops > 64:
            raise ValueError("%s: delay line does not lead back to %s (at %s)" % (x_inst, a, node))
        lin = [s for s in E if s.startswith(inst + "/") and any(d == node for d, _, _ in E[s])]
        if len(lin) != 1:
            raise ValueError("%s: %d inputs" % (inst, len(lin)))
        arcs_p.append(iop(E, lin[0], node))
        arcs_p.append(R[lin[0]][1])
        node = R[lin[0]][0]
        hops += 1
    return arcs_d, arcs_p, hops


def iop(E, s, d):
    w = [w for dd, w, _ in E.get(s, ()) if dd == d]
    if len(w) != 1:
        raise ValueError("%s -> %s: %d arcs" % (s, d, len(w)))
    return w[0]


def main():
    sdf = sys.argv[1]
    tsv = sys.argv[sys.argv.index("--tsv") + 1] if "--tsv" in sys.argv else None
    E = tp.parse(sdf)
    R = {}
    for s, lst in E.items():
        for d, w, _ in lst:
            if s.rpartition("/")[0] != d.rpartition("/")[0]:      # INTERCONNECT: driver of d
                R[d] = (s, w)
    terms, bad = tp.load_all(sdf)
    if bad:
        print("toggle_pulse: ring walk failed: %s" % bad)
        return 2
    rows, fails, broken = [], [], []
    for (g, b), t in sorted(terms.items()):
        k = tp.kind(g, b)
        if k[0] == "L":
            continue
        pref = "grp[%d].ro[%d]." % (g, b)
        n = int(k[1:])
        for i in range(n):
            try:
                ad, ap, hops = stage_pulse(E, R, pref, i)
            except (ValueError, KeyError) as e:
                broken.append("g%d.b%d st%d: %s" % (g, b, i, e))
                continue
            hmin = min(sum(at(w, x) for w in ap) - sum(at(w, x) for w in ad) for x, _ in CORNERS)
            lmin = min(tp.period(t, x, y, y) / 2.0 - (sum(at(w, x) for w in ap) - sum(at(w, x) for w in ad))
                       for x, y in CORNERS)
            Lmin = min(tp.period(t, x, y, y) / 2.0 for x, y in CORNERS)
            r = dict(ring="g%d.b%d" % (g, b), kind=k, stage=i, pw_hops=hops, high_min=hmin, low_min=lmin,
                     loop_min=Lmin)
            rows.append(r)
            why = []
            if hmin < H_MIN:
                why.append("high %.0f < %d" % (hmin, H_MIN))
            if lmin < L_MIN:
                why.append("low %.0f < %d" % (lmin, L_MIN))
            if k[0] == "B" and Lmin < RAM_PERIOD_MIN:
                why.append("RAM clock period %.0f < %d" % (Lmin, RAM_PERIOD_MIN))
            if why:
                fails.append("%s %s st%d: %s" % (r["ring"], k, i, ", ".join(why)))
    if tsv:
        with open(tsv, "w") as f:
            f.write("ring\tkind\tstage\tpw_hops\thigh_min_ps\tlow_min_ps\tloop_min_ps\n")
            for r in rows:
                f.write("%s\t%s\t%d\t%d\t%.0f\t%.0f\t%.0f\n" % (r["ring"], r["kind"], r["stage"], r["pw_hops"],
                                                              r["high_min"], r["low_min"], r["loop_min"]))
    by = {}
    for r in rows:
        by.setdefault(r["kind"], []).append(r)
    print("kind  stages  high_min(ps)  low_min(ps)  loop_min(ps)   [minimum over stages and the band's 4 corners]")
    for k in sorted(by, key=lambda k: ("BT".index(k[0]), int(k[1:]))):
        v = by[k]
        print("%-4s  %6d  %12.0f  %11.0f  %12.0f" % (k, len(v), min(r["high_min"] for r in v),
                                                   min(r["low_min"] for r in v), min(r["loop_min"] for r in v)))
    for s in broken:
        print("WALK FAILED " + s)
    for s in fails:
        print("PULSE FAIL " + s)
    if broken:
        print("toggle_pulse: %d stage(s) could not be walked -> BROKEN" % len(broken))
        return 2
    print("toggle_pulse: %d stages, %d below the limits (high, low >= %d / %d ps; RAM clock period >= %d ps) -> %s"
          % (len(rows), len(fails), H_MIN, L_MIN, RAM_PERIOD_MIN, "FAIL" if fails else "PASS"))
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
