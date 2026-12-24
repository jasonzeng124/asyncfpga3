#!/usr/bin/env python3
"""test_ceret_both.py [TREE] -- v34.1b part ceret_both (audit T273 V-14): the C-element return gate runs BOTH forms and a
route gates if EITHER fails (TREE: a checkout, default this script's).

research/tools/ceret_gate.py is run on constructed ce_return results (ce_return.run replaced by a stub that returns one
internal C-element per corner, (loop, return) chosen per case), so each case isolates the gate's own logic:
  BANDONLY    NEG in the band form only (FAST_MIN: GUARD_LO x 140 - GUARD_HI x 100 < 0; every corner-form margin > 0):
              --form both must be NEG with forms_failed=band, rc 1;
  CORNERONLY  NEG in the corner form only (SLOW: return at SLOW_MIN 190 - loop at SLOW_MAX 200 = -10; every band margin
              > 0): --form both must be NEG with forms_failed=corner, rc 1;  [HEAD's gate, band only, passes it: FAIL there]
  BOTH        NEG in both: forms_failed=band+corner, and the line's LAST worst_guarded= (what rule()'s Q row reads with
              its sed) is the more negative failing form's;
  CLEAN       both forms ok: --form both ok, forms_failed=-, rc 0;
  ERROR       ce_return raises at the corner form's SLOW: --form both rc 2 with a "CERET_GATE ERROR " line (the callers'
              FAILED case: a Q row "did not run", fail closed);
  NOFORM      no --form: refused (argparse, rc 2), never a default form;
  NOKNOB      CERET_SIGNOFF=1 in the environment changes nothing (--form band on BANDONLY still NEG, same line);
  SINGLE      --form band / --form corner alone give the one-form line (the form's verdict) on BANDONLY / CORNERONLY;
  CALLERS     research/tools/static/rejudge_rule.sh and research/tools/auto/auto_size.sh call ceret_gate.py with --form both,
              and their case patterns ("CERET_GATE NEG "*, "CERET_GATE ok "*, "CERET_GATE ERROR n_ce="*) match the lines.
Prints one line per check and TEST PASS / TEST FAIL; exit 0 only on PASS."""
import contextlib, io, os, re, subprocess, sys

TREE = os.path.abspath(sys.argv[1] if len(sys.argv) > 1 else os.path.join(os.path.dirname(os.path.abspath(__file__)),
                                                                          "..", "..", ".."))
sys.path.insert(0, os.path.join(TREE, "research", "tools"))
os.environ.pop("CERET_SIGNOFF", None)
import ceret_gate as CG  # noqa: E402

# per case: corner -> (loop, return) of the one internal C-element; ce_return's corners: fast_min / slow_max (band),
# fast / slow (corner form: return at the corner's MIN, loop at its MAX)
CASES = {
    "BANDONLY": {"fast_min": (100, 140), "slow_max": (200, 400), "fast": (120, 140), "slow": (200, 300)},
    "CORNERONLY": {"fast_min": (100, 200), "slow_max": (200, 400), "fast": (150, 200), "slow": (200, 190)},
    "BOTH": {"fast_min": (100, 140), "slow_max": (200, 400), "fast": (150, 200), "slow": (200, 150)},
    "CLEAN": {"fast_min": (100, 200), "slow_max": (200, 400), "fast": (120, 200), "slow": (200, 300)},
    "ERROR": {"fast_min": (100, 200), "slow_max": (200, 400), "fast": (120, 200), "slow": None},
}
case = None


def stub(routed_json, sdf, corner, dut_prefix=None, out=None, tsv=None, quiet=True):
    v = CASES[case][corner]
    if v is None:
        raise RuntimeError("constructed failure at %s" % corner)
    loop, ret = v
    return {"n_ce": 1, "n_q": 0, "per": {"c_x": ("INTERNAL", ret - loop, "I1", loop, ret, "p")}}


CG.ce_return.run = stub


def run(c, *args):
    global case
    case = c
    sys.argv = ["ceret_gate.py", "r.json", "x.sdf"] + list(args)
    o, e = io.StringIO(), io.StringIO()
    with contextlib.redirect_stdout(o), contextlib.redirect_stderr(e):
        try:
            rc = CG.main()
        except SystemExit as x:
            rc = x.code
    return rc, o.getvalue().strip()


ok = True


def check(name, cond, msg):
    global ok
    ok = ok and bool(cond)
    print("%-10s %s: %s" % (name, "ok" if cond else "FAIL", msg[:230]))


def qrow_wg(line):  # rule()'s sed: s/.*worst_guarded=\(-*[0-9]*\).*/\1/p
    m = re.match(r".*worst_guarded=(-*[0-9]*)", line)
    return m.group(1) if m else None


g_lo, g_hi = CG.GUARD_LO, CG.GUARD_HI
band = lambda lr: g_lo * lr[1] - g_hi * lr[0]
for c in ("BANDONLY", "CORNERONLY", "BOTH", "CLEAN"):   # the constructed margins are what each case says
    bw = min(band(CASES[c][k]) for k in ("fast_min", "slow_max"))
    cw = min(CASES[c][k][1] - CASES[c][k][0] for k in ("fast", "slow"))
    want = {"BANDONLY": (bw < 0, cw >= 0), "CORNERONLY": (bw >= 0, cw < 0), "BOTH": (bw < 0, cw < 0),
            "CLEAN": (bw >= 0, cw >= 0)}[c]
    assert all(want), (c, bw, cw)

try:
    rc, l = run("BANDONLY", "--form", "both")
    check("BANDONLY", rc == 1 and l.startswith("CERET_GATE NEG forms_failed=band "), "rc %s: %s" % (rc, l))
    rc, l = run("CORNERONLY", "--form", "both")
    check("CORNERONLY", rc == 1 and l.startswith("CERET_GATE NEG forms_failed=corner "), "rc %s: %s" % (rc, l))
    rc, l = run("BOTH", "--form", "both")
    wb = band(CASES["BOTH"]["fast_min"]); wc = CASES["BOTH"]["slow"][1] - CASES["BOTH"]["slow"][0]
    check("BOTH", rc == 1 and l.startswith("CERET_GATE NEG forms_failed=band+corner ") and qrow_wg(l) == "%.0f" % min(wb, wc),
          "rc %s, Q row worst %s (want %.0f): %s" % (rc, qrow_wg(l), min(wb, wc), l))
    rc, l = run("CLEAN", "--form", "both")
    check("CLEAN", rc == 0 and l.startswith("CERET_GATE ok forms_failed=- "), "rc %s: %s" % (rc, l))
    rc, l = run("ERROR", "--form", "both")
    check("ERROR", rc == 2 and l.startswith("CERET_GATE ERROR ") and not l.startswith("CERET_GATE ERROR n_ce="),
          "rc %s: %s" % (rc, l))
    rc, l = run("BANDONLY")
    check("NOFORM", rc == 2 and not l, "rc %s, stdout %r" % (rc, l))
    rc0, l0 = run("BANDONLY", "--form", "band")
    os.environ["CERET_SIGNOFF"] = "1"
    rc1, l1 = run("BANDONLY", "--form", "band")
    os.environ.pop("CERET_SIGNOFF")
    check("NOKNOB", rc0 == rc1 == 1 and l0 == l1, "CERET_SIGNOFF unset %s / set %s, lines equal %s" % (rc0, rc1, l0 == l1))
    r = [run("BANDONLY", "--form", "band"), run("BANDONLY", "--form", "corner"), run("CORNERONLY", "--form", "band"),
         run("CORNERONLY", "--form", "corner")]
    check("SINGLE", [x[0] for x in r] == [1, 0, 0, 1] and all(" worst_guarded=" in x[1] and "forms_failed" not in x[1] for x in r),
          "rc band/corner on BANDONLY %s %s, on CORNERONLY %s %s" % (r[0][0], r[1][0], r[2][0], r[3][0]))
except Exception as e:  # noqa: BLE001 -- a tree without --form (HEAD) lands here: the test FAILS
    check("RUN", False, "%s: %s" % (type(e).__name__, e))

calls = {}
for f in ("research/tools/static/rejudge_rule.sh", "research/tools/auto/auto_size.sh"):
    t = open(os.path.join(TREE, f)).read()
    n_all = len(re.findall(r"ceret_gate\.py\"", t))
    j = t.replace("\\\n", " ")
    n_both = len(re.findall(r"ceret_gate\.py\"[^\n]*--form both", j))
    calls[f] = (n_all, n_both)
check("CALLERS", all(a >= 1 and a == b for a, b in calls.values()),
      "; ".join("%s: %d call(s), %d with --form both" % (os.path.basename(f), a, b) for f, (a, b) in calls.items()))
pat = lambda line: subprocess.run(["bash", "-c", 'case $1 in "CERET_GATE NEG "*) echo NEG;; "CERET_GATE ERROR n_ce="*) echo none;; '
                                   '"CERET_GATE ok "*) echo ok;; *) echo FAILED;; esac', "x", line],
                                  capture_output=True, text=True).stdout.strip()
try:
    got = [pat(run(c, "--form", "both")[1]) for c in ("BANDONLY", "CORNERONLY", "CLEAN", "ERROR")]
except Exception as e:  # noqa: BLE001
    got = ["%s" % type(e).__name__]
check("PATTERNS", got == ["NEG", "NEG", "ok", "FAILED"], "the callers' case on BANDONLY/CORNERONLY/CLEAN/ERROR: %s" % got)
print("TEST PASS" if ok else "TEST FAIL")
sys.exit(0 if ok else 1)
