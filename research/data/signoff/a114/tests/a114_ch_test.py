#!/usr/bin/env python3
"""a114_ch_test.py TREE SDF [--neg] -- formal A114's side finding on rule Ch: on a FASTFALL uco line (a link with a
fast-fall side tap) the ack falls on the side taps, not through the line, so "2 x best" is not a lower bound on the RAM's
hold; what is left without a fall path is 1 x best (the address changes after the ack falls, which is after it rose,
which is at least `best` after the clock). Runs TREE's cells/verify/tighten.py on SDF (a route with RAMs; its
soak_routed.json beside it) and reads rule C: for each uco line, its links with a fast-fall side tap (tighten's own
fastfall_side_arcs), `best` ("ack trails the clock edge by B ps") and the printed hold bound H.
PASS iff every uco line with a fast-fall side tap prints H = B ("1x"), every other prints H = 2B, and at least one line
is fast-fall (gather_s4: formal counts 11 of 12 links on each of its 4 lines). The base tree and a113 print 2x on every
line: FAIL. --neg: TREE with the fast-fall census seen by rule C emptied (tighten.fastfall_side_arcs -> {} while rule C
runs; here emptied for the whole run, which also changes `best`, but the bound must still be 1x): every line then prints
2x and the test FAILS."""
import contextlib, io, os, re, sys
tree, sdf = sys.argv[1], sys.argv[2]
neg = "--neg" in sys.argv
sys.path.insert(0, os.path.join(tree, "cells", "verify"))
sys.argv = [sys.argv[0], sdf]
import tighten as T                           # noqa: E402
edges, _, _, _ = T.parse_sdf(__import__("pathlib").Path(sdf))
side = {}
for _s, d in T.fastfall_side_arcs(edges):
    m = T.RE_LINK.match(T.pin_split(d)[0])
    if m:
        side.setdefault(m.group("base"), set()).add(T.pin_split(d)[0])
if neg:                                       # the census emptied (the test's own `side` above is the real one)
    T.fastfall_side_arcs = lambda e: set()
buf = io.StringIO()
with contextlib.redirect_stdout(buf):
    try:
        T.main()
    except SystemExit:
        pass
log = buf.getvalue()
sec = log.split("C. clock-to-out", 1)[1].split("\nD. ", 1)[0] if "C. clock-to-out" in log else ""
rows, bad = 0, []
cur = None
for ln in sec.splitlines():
    m = re.match(r"^  (\S+): \d+ links, ack trails the clock edge by (-?\d+) ps", ln)
    if m:
        cur = (m.group(1), int(m.group(2)))
        continue
    h = re.search(r"hold is bounded below by (\d)x that: (-?\d+) ps", ln)
    if h and cur:
        base, best = cur
        nff = len(side.get(base, ()))
        x, H = int(h.group(1)), int(h.group(2))
        want = 1 if nff else 2
        ok = x == want and H == want * best
        rows += 1
        print("%s %s: %d link(s) with a fast-fall side tap; best %d; bound %dx = %d (want %dx = %d)" % (
            "ok " if ok else "BAD", base.replace("bridge_i.udut.", ""), nff, best, x, H, want, want * best))
        if not ok:
            bad.append(base)
        cur = None
nff_lines = sum(1 for b in side if b.endswith(".uco"))
ok = rows > 0 and not bad and nff_lines > 0
print("%s A114 Ch: %d uco line(s), %d fast-fall, %d wrong" % ("PASS" if ok else "FAIL", rows, nff_lines, len(bad)))
sys.exit(0 if ok else 1)
