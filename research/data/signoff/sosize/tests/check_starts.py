#!/usr/bin/env python3
"""check_starts.py ROUTE_DIR CORNER OUT -- a DIAGNOSTIC of variant (b) on tighten.check() rows (rule A / B). The sign-off's
(b) credits a check() row with the bridge credit of the WORST start's two paths (signoff_audit install_twin's check():
one record per call, the start tighten.check returns). The sound (b) of the call is the minimum over EVERY start s of
(margin_s + credit_s): another start whose (a) margin lies inside the worst start's credit binds instead. This runs the
sizer's base run (signoff_size.install, --no-size) with each check() call re-measured start by start, and prints the
calls where min_s (margin_s + bridge credit_s) < margin_worst + bridge credit_worst (in-net credit left out on both).
A TEST TOOL; it changes nothing it measures."""
import pathlib, sys
REPO = pathlib.Path(__file__).resolve().parents[5]
sys.path.insert(0, str(REPO / "research" / "tools"))
import signoff_size as SS  # noqa: E402
SO = SS.SO
DIAG = []
o_inst = SO.install_twin


def inst(T, skew, CA, *a, **k):
    o_inst(T, skew, CA, *a, **k)
    tw = T.check

    def diag(timing, srcs, late_pins, early_pin, guard_of, confine=None):
        n0 = len(SO.CR["check"])
        res = tw(timing, srcs, late_pins, early_pin, guard_of, confine)
        if res is None or len(SO.CR["check"]) == n0:
            return res
        worst = SO.CR["check"][-1]
        keep = list(SO.CR["check"])
        per = []
        for s in srcs:
            r = tw(timing, [s], late_pins, early_pin, guard_of, confine)
            if r is not None and len(SO.CR["check"]) > len(keep):
                rr = SO.CR["check"][-1]
                per.append((int(r[0]) + int(rr[10]), s, int(r[0]), int(rr[10])))
            SO.CR["check"][:] = keep
        if per:
            best = min(per)
            DIAG.append((early_pin, int(res[0]), int(worst[10]), best, len(per)))
        return res
    T.check = diag


SO.install_twin = inst


def main():
    rd, corner, out = pathlib.Path(sys.argv[1]).resolve(), sys.argv[2], pathlib.Path(sys.argv[3])
    sys.argv = [SS.__file__, str(rd), "--corner", corner, "--out", str(out), "--prefix", "bridge_i.udut.", "--no-size"]
    SS.main()
    bad = [d for d in DIAG if d[3][0] < d[1] + d[2]]
    for ep, m, c, (b, s, ms, cs), n in bad:
        print("  OVERSTATED %-60s worst start: a %+d + credit %d = %+d; start %s: a %+d + credit %d = %+d (%d starts)"
              % (ep[:60], m, c, m + c, s[:50], ms, cs, b, n))
    print("check_starts %s %s: %d check() call(s), %d with credit > 0 on the worst start, %d where another start binds "
          "below the post-hoc (b)" % (rd, corner, len(DIAG), sum(1 for d in DIAG if d[2] > 0), len(bad)))
    return 0


if __name__ == "__main__":
    sys.exit(main())
