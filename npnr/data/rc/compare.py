#!/usr/bin/env python3
"""compare.py PY_ARCS C_ARCS [PY_RAW C_RAW] -- M1's check: the C++ delay layer (nextpnr NEXTPNR_XRAY_SDF hook) against
xray_delay.py on the same route.  Arcs are matched by (kind, src, dst, occurrence), not by line order.
  - arc set: arcs only in one side (missing / extra);
  - rounded (the arcs.tsv both write, integer ps): exact-equal fraction over the four corners, max |diff|;
  - unrounded (PY_RAW from scratch/rc/xray_delay_raw.py, C_RAW from NEXTPNR_XRAY_RAW): max |diff| in ps per corner,
    arcs over 0.5 ps and over 1 ps, exact-equal fraction;
  - the other columns (rc, pips, flag, net, emulated nextpnr ps): rows that differ.
Exit 1 if an arc is missing / extra or any corner differs by more than 1 ps (TOL_PS)."""
import collections, sys

TOL_PS = 1.0
COLS = ("fast_min_ps", "fast_max_ps", "slow_min_ps", "slow_max_ps")


def load(path):
    rows = collections.OrderedDict()
    seen = collections.Counter()
    with open(path) as f:
        hdr = f.readline().rstrip("\n").split("\t")
        for line in f:
            r = dict(zip(hdr, line.rstrip("\n").split("\t")))
            k = (r["kind"], r["src"], r["dst"])
            seen[k] += 1
            rows[k + (seen[k],)] = r
    return rows


def main():
    py, c = load(sys.argv[1]), load(sys.argv[2])
    bad = 0
    miss = [k for k in py if k not in c]
    extra = [k for k in c if k not in py]
    common = [k for k in py if k in c]
    kinds = collections.Counter(k[0] for k in common)
    print("arcs: python %d, c++ %d, common %d (%s); missing in c++ %d, extra in c++ %d"
          % (len(py), len(c), len(common), ", ".join("%s %d" % kv for kv in sorted(kinds.items())), len(miss), len(extra)))
    for k in (miss[:5] + extra[:5]):
        print("  only in %s: %s" % ("python" if k in py else "c++", "\t".join(map(str, k))))
    bad += len(miss) + len(extra)
    # rounded
    eq = 0
    mx = 0
    other = collections.Counter()
    for k in common:
        a, b = py[k], c[k]
        d = [abs(int(a[x]) - int(b[x])) for x in COLS]
        mx = max(mx, max(d))
        eq += all(x == 0 for x in d)
        for col in a:
            if col not in COLS and a[col] != b.get(col):
                other[col] += 1
    print("rounded (integer ps, the arcs.tsv columns): all four corners equal on %d / %d arcs (%.4f %%), max |diff| %d ps"
          % (eq, len(common), 100.0 * eq / max(1, len(common)), mx))
    print("other columns differing: %s" % (", ".join("%s %d" % kv for kv in sorted(other.items())) or "none"))
    if len(sys.argv) > 4:
        pr, cr = load(sys.argv[3]), load(sys.argv[4])
        keys = [k for k in pr if k in cr]
        if len(keys) != len(common) or len(pr) != len(py) or len(cr) != len(c):
            print("raw files' arc sets differ from the rounded ones' (%d / %d common)" % (len(keys), len(common)))
            bad += 1
        mxc = [0.0] * 4
        over05 = over1 = exact = 0
        worst = []
        for k in keys:
            d = [abs(float(pr[k][x]) - float(cr[k][x])) for x in COLS]
            for i in range(4):
                mxc[i] = max(mxc[i], d[i])
            m = max(d)
            over05 += m > 0.5
            over1 += m > TOL_PS
            exact += m == 0.0
            if m > 0:
                worst.append((m, k))
        print("unrounded: max |diff| per corner (fast_min, fast_max, slow_min, slow_max) = %s ps" %
              ", ".join("%.3g" % x for x in mxc))
        print("unrounded: arcs over 0.5 ps %d, over %.1f ps %d; bit-exact on all four corners %d / %d (%.4f %%)"
              % (over05, TOL_PS, over1, exact, len(keys), 100.0 * exact / max(1, len(keys))))
        for m, k in sorted(worst, reverse=True)[:5]:
            print("  diff %.6g ps: %s  python %s  c++ %s" % (m, "\t".join(map(str, k[:3])),
                  "/".join(pr[k][x] for x in COLS), "/".join(cr[k][x] for x in COLS)))
        bad += over1
    else:
        bad += mx > TOL_PS
    print("VERDICT: %s" % ("PASS (arc set equal, every corner within %.1f ps)" % TOL_PS if bad == 0 else "FAIL"))
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
