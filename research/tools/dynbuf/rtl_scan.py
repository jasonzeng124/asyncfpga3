#!/usr/bin/env python3
"""rtl_scan.py ROWS KEEPROOT SCANOUT... > OUTDIR/rtl_scan.tsv -- the wrapper-port decision of every MILP route row whose
kernel has a store memory (helper dynbuf3, 2026-12-23).
ROWS: wave n kernel form front env tables (the store rows of routes_f20 / f22 / alt). SCANOUT: rtl_scan.sh's lines
(wave n kernel form front env pb rc verdict detail), pb 0 = the row's own env (the default single-port wrapper unless it
already has WRAP38_PORTB=1), pb 1 = WRAP38_PORTB=1; KEEPROOT/<wave>_<n>_pb<pb>.keep/judge.txt = judge38's report of a
failing run. Decision: default PASS -> 'default'; default COLLISION and port B PASS -> 'portb' (reason "portb: default
COLLISION <n> elements", n = array elements that differ from the C summed over the call's arrays); anything else ->
'refuse' with both verdicts. Stops if a row lacks the result its decision needs. Nothing is routed here."""
import os, re, sys

ROWS, KEEP = sys.argv[1], sys.argv[2]
res = {}
for f in sys.argv[3:]:
    for l in open(f):
        x = l.rstrip("\n").split("\t")
        if len(x) < 9:
            continue
        res[(x[0], x[1], x[6])] = (x[7], x[8], x[9] if len(x) > 9 else "-")


def detail(w, n, pb):
    rc, v, c = res[(w, n, pb)]
    j = os.path.join(KEEP, "%s_%s_pb%s.keep" % (w, n, pb), "judge.txt")
    el = coll = 0
    if os.path.exists(j):
        t = open(j).read()
        el = sum(int(a) for a in re.findall(r"(\d+) of \d+ elements differ", t))
        m = re.search(r"collision=(\d+)", t)
        coll = int(m.group(1)) if m else 0
        m = re.search(r"right=(\d+) wrong_result=(\d+) wrong_cycles=(\d+) hang=(\d+)", t)
        if m:
            c = "right=%s wrong_result=%s wrong_cycles=%s hang=%s collision=%d elements=%d" % (m.groups() + (coll, el))
    return v, c, coll, el


print("# kernel\tform\tfront\tenv\tdefault_verdict\tdefault_detail\tportb_verdict\tportb_detail\tdecision\treason "
      "(rtl_scan.py: build38's zero-delay RTL check, default wrapper against WRAP38_PORTB=1)")
bad = []
for l in open(ROWS):
    if not l.strip() or l.startswith("#"):
        continue
    w, n, k, form, fr, env = l.rstrip("\n").split("\t")[:6]
    if (w, n, "0") not in res:
        bad.append("%s %s %s %s: no default result" % (w, n, k, fr))
        continue
    v0, c0, coll0, el0 = detail(w, n, "0")
    if (w, n, "1") in res:
        v1, c1, _, _ = detail(w, n, "1")
    else:
        v1, c1 = "-", "-"
    if v0 == "VERDICT PASS":
        d, why = "default", "-"
    elif v1 == "-":
        bad.append("%s %s %s %s: default %s, no port-B result" % (w, n, k, fr, v0))
        continue
    elif coll0 > 0 and v1 == "VERDICT PASS":
        d, why = "portb", "portb: default COLLISION %d elements" % el0
    else:
        d, why = "refuse", "default %s (%s); portb %s (%s)" % (v0, c0, v1, c1)
    print("\t".join((k, form, fr, env, v0, c0, v1, c1, d, why)))
if bad:
    sys.exit("rtl_scan: " + "; ".join(bad[:10]) + (" ... (%d)" % len(bad) if len(bad) > 10 else ""))
