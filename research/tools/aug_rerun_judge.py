#!/usr/bin/env python3
"""aug_rerun_judge.py AUGUST_TSV TONIGHT_TSV [RING_RATIO] -- BOARD-QUEUE item 48: the August collatz bench bitstream
re-measured with the August script (cells/hw/collatz_branch.sh), against its August run.

Both TSVs are collatz_branch.sh's (n, even, odd, steps, cycles per 200-call batch, latmin, latmax).  A point is in the
TSV only if every call of its batches returned the result derived from the C (collatz_branch.sh asserts it), so a
point missing tonight that August has is a WRONG ANSWER or a hang on silicon: FAIL.
Fit per night (cells/hw/collatz_branch_fit.py's model): cycles per call = base + a * even + b * odd, least squares.
Prints both fits, the per-point ratio tonight / August of the cycles per call above the base, its median, and the
ratio of the summed loop time (a * even + b * odd over all points).  RING_RATIO (optional): the August ring route's
median ratio tonight / August from the same session (ro_many_measure.py), printed beside it.
Exit 0 and '=== PASS ... ===' when every August point is present tonight with the same n, even and odd; exit 1 (FAIL)
on a missing point; exit 2 on a malformed file.
"""
import statistics as st
import sys


def load(p):
    rows = {}
    with open(p) as f:
        head = f.readline().split()
        if head[:5] != ["n", "even", "odd", "steps", "cycles"]:
            sys.exit("aug_rerun_judge: %s is not a collatz_branch.sh TSV (header %r)" % (p, head))
        for ln in f:
            t = ln.split()
            if len(t) < 5:
                continue
            rows[int(t[0])] = (int(t[1]), int(t[2]), float(t[4]) / 200.0)
    return rows


def fit(rows):
    X = [(1.0, float(e), float(o)) for e, o, _ in rows.values()]
    y = [c for _, _, c in rows.values()]
    k = 3
    A = [[sum(x[a] * x[b] for x in X) for b in range(k)] + [sum(x[a] * v for x, v in zip(X, y))] for a in range(k)]
    for c in range(k):
        p = max(range(c, k), key=lambda r: abs(A[r][c]))
        A[c], A[p] = A[p], A[c]
        d = A[c][c]
        A[c] = [v / d for v in A[c]]
        for r in range(k):
            if r != c and A[r][c]:
                f = A[r][c]
                A[r] = [v - f * w for v, w in zip(A[r], A[c])]
    return [A[r][k] for r in range(k)]


def main():
    if len(sys.argv) < 3:
        sys.exit(__doc__)
    aug, ton = load(sys.argv[1]), load(sys.argv[2])
    ring = float(sys.argv[3]) if len(sys.argv) > 3 else None
    missing = [n for n in aug if n not in ton]
    differ = [n for n in aug if n in ton and ton[n][:2] != aug[n][:2]]
    if differ:
        print("aug_rerun_judge: points whose step counts differ (not the same experiment): %s" % differ)
        sys.exit(2)
    ba, bt = fit(aug), fit(ton) if len(ton) >= 3 else None
    print("August : base %.3f + %.3f * even + %.3f * odd host cycles per call (10 ns at FCLK0 100 MHz)" % tuple(ba))
    if bt:
        print("tonight: base %.3f + %.3f * even + %.3f * odd" % tuple(bt))
    r = []
    for n in sorted(aug):
        if n in ton:
            e, o, ca = aug[n]
            ct = ton[n][2]
            la, lt = ca - ba[0], ct - (bt[0] if bt else ba[0])
            r.append(lt / la if la > 0 else float("nan"))
            print("  n=%-6d even %3d odd %3d  August %9.3f  tonight %9.3f cycles/call  loop part ratio %.4f" % (n, e, o, ca, ct, r[-1]))
    if bt:
        la = sum(ba[1] * e + ba[2] * o for e, o, _ in aug.values())
        lt = sum(bt[1] * e + bt[2] * o for e, o, _ in aug.values())
        print("loop time over all points, tonight / August: %.4f (fit); per point median %.4f (range %.4f-%.4f)" % (
            lt / la, st.median(r), min(r), max(r)))
        if ring:
            print("the August ring route in the same session, tonight / August: %.4f" % ring)
    if missing:
        print("=== FAIL: %d of %d August points missing tonight (a wrong answer or a hang: %s) ===" % (
            len(missing), len(aug), missing))
        sys.exit(1)
    print("=== PASS: all %d points right both nights; kernel loop tonight / August %.4f ===" % (len(aug), lt / la))


if __name__ == "__main__":
    main()
