#!/usr/bin/env python3
"""ring_box.py XRAY4.sdf MEASURED.tsv -- do the August n=128 rings fit ONE die point's prjxray MIN..MAX window?

Research's corner sign-off (SIGNOFF_ASK.md Q-S3) uses the corner's within-corner MIN / MAX as the only derate between two
legs, with no residual guard. This tests that on the only per-path board data there is: the 128 rings of the August
ro_many_top route (research/board/ro_many_aug: route files + measured.tsv), each a sum of LUT and wire arcs.

XRAY4.sdf is cells/gls/fid/xray_delay.py's output WITH research's FAST_MAX patch (FAST_MIN:SLOW_MIN:SLOW_MAX triples and
a "/* FAST_MAX n */" comment). The ring walk is ring_predict.py's (start at <ring>inv/O6, the one in-ring successor of
every pin, once around; period = 2 x loop). For a die point t in [0, 1] between the corners (formal's Adm model at
kappa = 0: every arc in [lerp(FAST_MIN, SLOW_MIN, t), lerp(FAST_MAX, SLOW_MAX, t)]) a ring's period can be anything in
[lo(t), hi(t)] = 2 x [sum lerp MIN, sum lerp MAX]. Reported:
  * for each t, how many rings are inside [lo(t), hi(t)];
  * g*(t): the smallest residual g >= 1 with every ring inside [lo(t) / g, hi(t) * g]; and its minimum over t;
  * the per-ring position r = (measured - lo) / (hi - lo) at the best t (r in [0, 1] = inside the window);
  * pairwise: the largest ratio (m_i / m_j) / (hi_i / lo_j) over all ring pairs -- a pair of rings read as the two legs
    of a race, the later leg at MIN and the earlier at MAX; > 1 means the measured spread exceeds the sign-off's.
Untrusted Python; nothing here is Lean."""
import re
import sys
from collections import defaultdict

RE_INST = re.compile(r"\(INSTANCE\s+(\S*?)\)")
RE_IO = re.compile(r"\(IOPATH\s+(\S+)\s+(\S+)\s+\((\d+):(\d+):(\d+)\)")
RE_IC = re.compile(r"\(INTERCONNECT\s+(\S+)\s+(\S+)\s+\((\d+):(\d+):(\d+)\)")
RE_FM = re.compile(r"/\* FAST_MAX (-?\d+) \*/")


def unesc(s):
    return s.replace("\\", "")


def four(m, line):
    fmin, smin, smax = (int(m.group(k)) for k in (3, 4, 5))
    f = RE_FM.search(line)
    if f:
        fmax = int(f.group(1))
    else:
        if not (fmin == smin == smax):
            sys.exit("no FAST_MAX comment on a non-constant arc: " + line.strip())
        fmax = fmin
    return (fmin, fmax, smin, smax)


def parse(path):
    edges, inst, kept = defaultdict(list), None, 0
    for line in open(path):
        m = RE_IC.search(line)
        if m:
            w = four(m, line)
            kept += not RE_FM.search(line)
            edges[unesc(m.group(1))].append((unesc(m.group(2)), w))
            continue
        m = RE_INST.search(line)
        if m:
            inst = unesc(m.group(1))
            continue
        m = RE_IO.search(line)
        if m and inst is not None:
            w = four(m, line)
            kept += not RE_FM.search(line)
            edges["%s/%s" % (inst, m.group(1))].append(("%s/%s" % (inst, m.group(2)), w))
    return edges, kept


def loop(edges, pref):
    start = pref + "inv/O6"
    tot, pin, seen, n = [0, 0, 0, 0], start, set(), 0
    while True:
        nxt = [(d, w) for d, w in edges.get(pin, ()) if d.rpartition("/")[0].startswith(pref)]
        if len(nxt) != 1:
            return None, n
        d, w = nxt[0]
        tot = [a + b for a, b in zip(tot, w)]
        n += 1
        pin = d
        if pin == start:
            return [2 * x for x in tot], n
        if pin in seen:
            return None, n
        seen.add(pin)


def main():
    edges, kept = parse(sys.argv[1])
    meas = {}
    for ln in open(sys.argv[2]).read().splitlines()[1:]:
        g, b, n, m = ln.split("\t")[:4]
        meas["grp[%s].ro[%s]." % (g, b)] = (int(n), float(m))
    R = []
    for pref, (n, m) in sorted(meas.items()):
        s, k = loop(edges, pref)
        if s is None:
            sys.exit("ring %s: loop walk failed after %d arcs" % (pref, k))
        R.append((pref, n, m, s))
    print("rings %d (arcs held at one value without a FAST_MAX comment in the SDF: %d)" % (len(R), kept))
    lerp = lambda a, b, t: a + (b - a) * t

    def window(s, t):
        return lerp(s[0], s[2], t), lerp(s[1], s[3], t)

    best = None
    print("t      inside  g*(t)   below  above")
    for i in range(0, 1001):
        t = i / 1000.0
        ins = below = above = 0
        g = 1.0
        for _, _, m, s in R:
            lo, hi = window(s, t)
            if m < lo:
                below += 1
                g = max(g, lo / m)
            elif m > hi:
                above += 1
                g = max(g, m / hi)
            else:
                ins += 1
        if best is None or g < best[1] - 1e-12 or (abs(g - best[1]) < 1e-12 and ins > best[2]):
            best = (t, g, ins)
        if i % 25 == 0:
            print("%.3f  %4d   %.4f  %4d  %4d" % (t, ins, g, below, above))
    t, g, ins = best
    print("best t %.3f: g* = %.4f, %d / %d rings inside the unguarded window" % (t, g, ins, len(R)))
    rr = []
    for pref, n, m, s in R:
        lo, hi = window(s, t)
        rr.append(((m - lo) / (hi - lo), pref, n, m, lo, hi))
    rr.sort()
    by = defaultdict(list)
    for r, pref, n, m, lo, hi in rr:
        by[n].append(r)
    for n in sorted(by):
        v = sorted(by[n])
        print("  links %2d: %3d rings, r = (m - lo) / (hi - lo) min %.3f median %.3f max %.3f"
              % (n, len(v), v[0], v[len(v) // 2], v[-1]))
    print("  lowest r:  " + "; ".join("%s r %.3f" % (p, r) for r, p, *_ in rr[:3]))
    print("  highest r: " + "; ".join("%s r %.3f" % (p, r) for r, p, *_ in rr[-3:]))
    # within-corner MAX / MIN of each ring at the corners, for scale
    for name, a, b in (("FAST", 0, 1), ("SLOW", 2, 3)):
        v = sorted(s[b] / s[a] for *_, s in R)
        print("  %s MAX / MIN per ring: min %.3f median %.3f max %.3f" % (name, v[0], v[len(v) // 2], v[-1]))
    # pairs as race legs: i must be later (at MIN), j earlier (at MAX), at the best t
    worst = (0, None)
    for pi, ni, mi, si in R:
        loi, _ = window(si, t)
        for pj, nj, mj, sj in R:
            if pi == pj:
                continue
            _, hij = window(sj, t)
            # measured ratio mi / mj must be >= loi / hij for the sign-off's derate to cover the pair
            x = (loi / hij) / (mi / mj)
            if x > worst[0]:
                worst = (x, (pi, ni, pj, nj))
    print("pairs at t %.3f: worst (lo_i / hi_j) / (m_i / m_j) = %.4f (%s) -- <= 1 means every measured pair is inside the"
          " derate" % (t, worst[0], worst[1]))


if __name__ == "__main__":
    main()
