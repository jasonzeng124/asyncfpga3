#!/usr/bin/env python3
"""test_racemc_sd0.py TREE -- a race whose margin has sd = 0 must never pass the race check (research, 2026-12-23;
npnr M6's question).  Under race_mc's model every arc draws its own factor, so sd = 0 means every arc of both sides has
zero delay: margin F - S = 0 at every model point.  The check: TREE's race_mc.run on a fake route of two zero-delay arcs,
its lines put in race_find's line format, then TREE's race_pad.py -> NEG.tsv must hold an R! row for that race.
Control: a race with real delays (F 1000..2000 ps, S 100..200 ps) passes (no row) and race_mc's stdout must equal
CONTROL_SHA (the output before the fix, so the fix leaves every sd > 0 race byte-identical).
Exit 0 = PASS.  On HEAD before the fix: race_mc crashes after printing "(mean / sd inf)", race_pad reads z = 1e9: no
row -> FAIL."""
import contextlib, hashlib, io, os, subprocess, sys, tempfile, traceback
TREE = sys.argv[1]
sys.path.insert(0, os.path.join(TREE, "research/tools"))
import race_mc  # noqa: E402

def arc(src, dst, lo, hi):
    return {"kind": "IO", "src": src, "dst": dst, "fast_min_ps": str(lo), "slow_max_ps": str(hi)}

def route(f, s):
    arcs = [arc("uf/I", "uf/O", *f), arc("us/I", "us/O", *s)]
    index = {}
    for a in arcs:
        index.setdefault((a["kind"], a["src"], a["dst"]), []).append(a)
    return arcs, {}, {}, index

RULES = ["F IO uf/I uf/O", "S IO us/I us/O"]

def mc(f, s, n=2000):
    rules, chain = race_mc.spec_rules(RULES)
    out = io.StringIO()
    err = ""
    with contextlib.redirect_stdout(out):
        try:
            race_mc.run(rules, chain, n, route(f, s))
        except Exception:
            err = traceback.format_exc().strip().splitlines()[-1]
    return out.getvalue(), err

def pad(out, err, d):
    o = out.splitlines()
    corners = [l.split("= ")[-1] for l in o if l.startswith("corner")]
    dist = [l for l in o if l.startswith("model points")]
    below = [l.strip() for l in o if l.strip().startswith("below")]
    line = "ucond_t (O6 cond I1, req I2) link n9: corners %s | %s | %s\n" % (
        " / ".join(corners), dist[0].split(": ", 1)[1] if dist else err[-200:], below[0] if below else "")
    rt, cur, prop, neg = (os.path.join(d, x) for x in ("race.txt", "cur.vh", "prop.vh", "neg.tsv"))
    open(rt, "w").write(line)
    for p in (cur, prop):
        open(p, "w").write("`define BD_SZ_BRIDGE_I_UDUT_N9 4\n")
    open(neg, "w").write("kind\tneed\twhat\tfix\n")
    p = subprocess.run([sys.executable, os.path.join(TREE, "research/tools/auto/race_pad.py"), rt, "4.5", cur, prop, neg],
                       stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
    rows = [l for l in open(neg).read().splitlines()[1:] if l.strip()]
    return line.strip(), rows, p.stdout.strip()

ok = True
with tempfile.TemporaryDirectory() as d:
    out, err = mc((0, 0), (0, 0))
    line, rows, txt = pad(out, err, d)
    gating = [r for r in rows if r.startswith("R!") or r.startswith("R\t")]
    print("zero-delay race: race_mc %s; line: %s" % ("raised " + err if err else "ok", line[:160]))
    print("  race_pad rows: %s" % (gating or "none"))
    if not gating:
        ok = False
        print("FAIL: a race with margin 0 at every model point (sd 0) passed the race check")
with tempfile.TemporaryDirectory() as d:
    out, err = mc((1000, 2000), (100, 200))
    h = hashlib.sha256(out.encode()).hexdigest()[:16]
    line, rows, txt = pad(out, err, d)
    print("control race: race_mc %s, stdout sha %s; rows %s" % ("raised " + err if err else "ok", h, rows or "none"))
    if err or rows:
        ok = False
        print("FAIL: the control race (F 1000..2000, S 100..200) did not pass cleanly")
    if len(sys.argv) > 2 and h != sys.argv[2]:
        ok = False
        print("FAIL: the control race's race_mc stdout changed (sha %s, want %s)" % (h, sys.argv[2]))
print("PASS" if ok else "FAIL")
sys.exit(0 if ok else 1)
