#!/usr/bin/env python3
"""ceret_gate.py ROUTED_JSON XRAY_SDF --form band|corner|both [--tsv OUT] [--dut-prefix P] -- the C-element return gate
(auto_size.sh build(), rejudge_rule.sh: --form both).

research/tools/ce_return.py at FAST_MIN and at SLOW_MAX, then for every C-element its worst INTERNAL data input with the guardband of
cells/verify/skew.py applied the way a race is guarded there:
    guarded = GUARD_LO * return - GUARD_HI * loop
(the return is the path that must be late, so it may run GUARD_LO of its predicted delay; the cell's own feedback loop
must be early, so it may run GUARD_HI of it).  The worst pin by raw margin is also the worst by guarded margin (one
loop per cell), so ce_return's per-cell row is all this needs.  A bd_c2n_split pair is two entries (ce_return.q_half: the
hold half X$LUT5 and the q half X$LUT6, each with its own loop), so that stays true; n_neg_guarded counts entries.
Why a gate (adopted 2026-12-09, auto_size.sh build(), unconditional): a negative return lets an input change before the LUT's own feedback holds its new output (a runt; the
GLS's metastability model absorbs it, silicon's answer is board item 2, H_RUNT, never run).  research/data/ceret/
srcfork/README.md: after the literal-link fix, 3 of 32 routes still had a negative guarded internal return, every one a
pipe stage's C-element driving its latch array (long loop) whose consumer answers through two LUTs.
That is the BAND form (--form band).  --form corner is the corner sign-off (formal A113 Q-S4: at FAST and SLOW the
return at the corner's MIN, the loop at its MAX, guards 1.0); --form both runs the two and is NEG when either is (FORMS
below).  Prints one line
    CERET_GATE ok|NEG n_ce=.. worst_raw=.. worst_guarded=.. n_neg_guarded=.. cell=.. loop=.. return=..        (one form)
    CERET_GATE ok|NEG forms_failed=band|corner|band+corner|- [band: ...] [corner: ...] worst_guarded=..      (both)
and exits 0 (no internal C-element below 0 guarded), 1 (one or more), 2 (ce_return failed / nothing analysed)."""
import argparse, io, os, re, sys

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, HERE)
import ce_return  # noqa: E402


def guards():
    """GUARD_LO / GUARD_HI as cells/verify/skew.py defines them (read from its text: importing skew.py runs its CLI)."""
    t = open(os.path.join(REPO, "cells", "verify", "skew.py")).read()
    return tuple(float(re.search(r"^%s\s*=\s*([0-9.]+)" % k, t, re.M).group(1)) for k in ("GUARD_LO", "GUARD_HI"))


GUARD_LO, GUARD_HI = guards()


# The two forms (ceret_both, v34.1b; audit T273 V-14): BAND = today's gate, both legs at FAST_MIN and at SLOW_MAX with
# GUARD_LO / GUARD_HI; CORNER = the corner sign-off (formal A113 Q-S4), at FAST and at SLOW the return (must be LATER) at
# the corner's MIN and the loop (must be EARLIER) at its MAX (ce_return corners fast / slow), guards 1.0.  The flow runs
# BOTH (--form both: auto_size.sh build(), rejudge_rule.sh) and a route gates if EITHER has an internal return below 0:
# which form is stricter on real routes is a measurement (v34.1b ceret_both), and keeping the band form makes the gate
# no weaker than before.  The form is the caller's argument; no environment variable selects it.
FORMS = {"band": ("fast_min", "slow_max"), "corner": ("fast", "slow")}


def judge(a, form, plain_first):
    """-> (rc, line, worst guarded or None) of ONE form: the line and rc this script printed / returned for it alone
    (rc 0 ok, 1 NEG, 2 ERROR).  plain_first: --tsv OUT is the first corner's table (the others OUT_<corner>.tsv)."""
    corners = FORMS[form]
    glo, ghi = (GUARD_LO, GUARD_HI) if form == "band" else (1.0, 1.0)
    # Both corners (PROGRAM 2026-12-22 23:16 item 4: "the return gate checks the slow corner too"): ce_return at
    # fast_min (every arc FAST_MIN, as before; --tsv OUT) and at slow_max (every arc SLOW_MAX; OUT with _slow_max).
    # The line reports the worse corner; NEG when either has an internal return below 0 guarded.
    res, n_ce, n_q = [], 0, 0
    for corner in corners:
        first = corner == corners[0] and plain_first
        tsv = a.tsv if (first or not a.tsv) else re.sub(r"(\.tsv)?$", "_%s.tsv" % corner, a.tsv, count=1)
        try:
            s = ce_return.run(a.routed_json, a.sdf, corner, dut_prefix=a.dut_prefix, out=io.StringIO(), tsv=tsv,
                              quiet=True)
        except Exception as e:  # noqa: BLE001
            return 2, "CERET_GATE ERROR %s at %s: %s" % (type(e).__name__, corner, str(e)[:200]), None
        n_ce, n_q = s["n_ce"], s.get("n_q", 0)
        rows = [(n, v) for n, v in s["per"].items() if v[0] == "INTERNAL"]
        if not rows and s["n_ce"]:
            # With the INIT-dead arcs cut (ce_return.dead_lut_arcs), a small design can have no internal return within
            # loop + cap at all (test_divui: its join's only short return was the dead uhold$LUT6 arc).  That is the
            # gate passing at this corner, not "nothing analysed".
            continue
        if not rows:
            return 2, "CERET_GATE ERROR n_ce=%d at %s: no internal C-element return found" % (s["n_ce"], corner), None
        g = lambda v: glo * v[4] - ghi * v[3]   # v = (cls, margin, pin, loop, return, path)
        name, w = min(rows, key=lambda t: g(t[1]))
        res.append((g(w), corner, s, rows, name, w, sum(1 for _, v in rows if g(v) < 0)))
    if not res:
        return 0, ("CERET_GATE ok n_ce=%d worst_raw=- worst_guarded=- n_neg_guarded=0 cell=- (no internal return within "
                   "loop + cap) q_halves=%d" % (n_ce, n_q)), None
    gw, corner, s, rows, name, w, nneg = min(res, key=lambda r: r[0])
    nneg = max(r[6] for r in res)
    return (1 if nneg else 0), ("CERET_GATE %s n_ce=%d worst_raw=%d worst_guarded=%.0f n_neg_guarded=%d cell=%s loop=%d "
                                "return=%d q_halves=%d corner=%s (%s)" % (
                                    "NEG" if nneg else "ok", s["n_ce"], min(v[1] for _, v in rows), gw, nneg, name, w[3],
                                    w[4], s.get("n_q", 0), corner,
                                    ", ".join("%s %.0f / %d neg" % (r[1], r[0], r[6]) for r in res))), gw


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("routed_json")
    ap.add_argument("sdf")
    ap.add_argument("--tsv")
    ap.add_argument("--dut-prefix", default="bridge_i.udut.")
    ap.add_argument("--form", required=True, choices=("band", "corner", "both"),
                    help="band: both legs at FAST_MIN and at SLOW_MAX, guards GUARD_LO / GUARD_HI (the gate before v34.1b); "
                         "corner: the corner sign-off (formal A113 Q-S4: at FAST and SLOW the return at the corner's MIN, "
                         "the loop at its MAX, no guard); both: the flow's gate, NEG when either form is NEG")
    a = ap.parse_args()
    if a.form != "both":
        rc, line, _ = judge(a, a.form, True)
        print(line)
        return rc
    # both: the band form keeps --tsv OUT (and OUT_slow_max.tsv), the corner form writes OUT_fast.tsv / OUT_slow.tsv.
    # Either form failing to run is the gate failing to run (rc 2, its ERROR line, fail closed); the line names the
    # forms that are NEG (forms_failed=band / corner / band+corner, or -) and carries each form's own line, with the
    # worst guarded margin of the failing forms LAST (rule()'s Q row reads the last worst_guarded=).
    r = {f: judge(a, f, f == "band") for f in ("band", "corner")}
    for f in ("band", "corner"):
        if r[f][0] == 2:
            print("%s (form %s of both)" % (r[f][1], f))
            return 2
    failed = [f for f in ("band", "corner") if r[f][0] == 1]
    gws = [r[f][2] for f in (failed or ("band", "corner")) if r[f][2] is not None]
    seg = lambda f: r[f][1][len("CERET_GATE "):].replace("worst_guarded=", "guarded=")
    print("CERET_GATE %s forms_failed=%s [band: %s] [corner: %s] worst_guarded=%s" % (
        "NEG" if failed else "ok", "+".join(failed) or "-", seg("band"), seg("corner"),
        "%.0f" % min(gws) if gws else "-"))
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
