#!/usr/bin/env python3
"""qs4_test.py TREE OUT [--neg] -- formal A113 Q-S4: the C-element return at the corner's MIN, the loop at its MAX.
A synthetic C-element c (LUT6, hold pin I0, data pin I1) in a tiny prjxray-style SDF with xray_delay.py's FAST_MAX
comments: loop = IOPATH I0 -> O6 (FAST 100..250, a DSP-like 2.5 spread) + its feedback wire (50..60); a return
c/O6 -> x -> c/I1 of 80 + 60 + 60 ps plus I1 -> O6 40 ps (FAST_MIN). At FAST: return at MIN = 240, loop at MAX = 310,
margin -70. Today's gate (both legs at FAST_MIN, guards 0.772 / 1.155) says +12: covered only while every loop arc has
MAX / MIN <= 1.295. PASS iff ce_return.parse_sdf keeps FAST_MAX and analyse() at corner "fast" gives loop 310 and
margin -70. HEAD keeps two columns (no FAST_MAX, no "fast" corner): FAIL. --neg: patched with the loop read at MIN
(CORNER_IDX fast = (0, 0)): FAIL."""
import os, pathlib, sys
tree, out = sys.argv[1], pathlib.Path(sys.argv[2])
neg = "--neg" in sys.argv
out.mkdir(parents=True, exist_ok=True)
sys.path.insert(0, os.path.join(tree, "research", "tools"))
import ce_return as C  # noqa: E402
(out / "c.sdf").write_text("""(DELAYFILE
(CELL (CELLTYPE "LUT6")
  (INSTANCE c)
  (DELAY (ABSOLUTE
    (IOPATH I0 O6 (100:220:300) (100:220:300)) /* FAST_MAX 250 */
    (IOPATH I1 O6 (40:90:110) (40:90:110)) /* FAST_MAX 50 */
)))
(CELL (CELLTYPE "LUT6")
  (INSTANCE x)
  (DELAY (ABSOLUTE
    (IOPATH I1 O6 (60:130:160) (60:130:160)) /* FAST_MAX 75 */
)))
(CELL (CELLTYPE "top")
  (INSTANCE)
  (DELAY (ABSOLUTE
    (INTERCONNECT c/O6 c/I0 (50:120:140) (50:120:140)) /* FAST_MAX 60 */
    (INTERCONNECT c/O6 x/I1 (80:180:220) (80:180:220)) /* FAST_MAX 95 */
    (INTERCONNECT x/O6 c/I1 (60:140:170) (60:140:170)) /* FAST_MAX 70 */
)))
)
""")
ok, why = True, []
try:
    ic, io, ctype = C.parse_sdf(out / "c.sdf")
    four = io["c"][("I0", "O6")]
    if len(four) < 4 or four[2] != 250:
        ok = False
        why.append("parse_sdf keeps %r for c I0 -> O6 (want FAST_MAX 250 among four values)" % (four,))
    if neg:
        C.CORNER_IDX["fast"] = (0, 0)
    ci = C.CORNER_IDX["fast"]
    adj = {}
    for dst, (src, d) in ic.items():
        adj.setdefault(src, []).append((dst, d[ci[0]], None))
    for cell, arcs in io.items():
        for (i, o), d in arcs.items():
            adj.setdefault(cell + "/" + i, []).append((cell + "/" + o, d[ci[0]], None))
    r = {"name": "c", "fb": "I0", "data": ["I1"], "out": "O6"}
    loop, rows = C.analyse(adj, io, ic, ci, r, "", 5000)
    row = rows[0]
    if loop != 310 or row["ret"] != 240 or row["margin"] != -70:
        ok = False
        why.append("fast corner: loop %s return %s margin %s (want 310 / 240 / -70)" % (loop, row["ret"], row["margin"]))
except Exception as e:  # noqa: BLE001
    ok = False
    why.append("%s: %s" % (type(e).__name__, str(e)[:160]))
print("%s Q-S4 return at MIN / loop at MAX%s" % ("PASS" if ok else "FAIL", (": " + "; ".join(why)) if why else
      " (loop 310, return 240, margin -70; today's guarded one-column reading: +12)"))
sys.exit(0 if ok else 1)
