#!/usr/bin/env python3
"""test_corner_tri.py -- research/tools/verdict/corner_tri.py on a hand-made prjxray SDF (no route): at slow every arc is
(SLOW_MIN:SLOW_MIN:SLOW_MAX), at fast (FAST_MIN:FAST_MIN:FAST_MAX) from the "/* FAST_MAX n */" comment (dropped), an
arc kept at one number (v:v:v) is v at both corners, SETUPHOLD is copied as written, and an SDF without FAST_MAX is
refused at fast (exit 2) but not at slow. Prints PASS / FAIL per case; exit 1 on any FAIL.
NEG: a corner_tri.py that takes the slow corner's MIN from the FAST_MIN column (one arc mixing the two corners, the
thing PROGRAM 4.3 forbids; made here) must FAIL a case."""
import os
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
CT = os.path.join(HERE, "corner_tri.py")

SDF = """(DELAYFILE
  (CELL (CELLTYPE "SLICE_LUTX") (INSTANCE SLICE_X1Y1/A6LUT)
    (DELAY (ABSOLUTE
        (IOPATH A1 O6 (45:100:124) (45:100:124)) /* FAST_MAX 56 */
        (IOPATH A2 O6 (77:77:77) (77:77:77))
    ))
  )
  (CELL (CELLTYPE "SLICE_FFX") (INSTANCE SLICE_X1Y1/AFF)
    (TIMINGCHECK
      (SETUPHOLD (posedge D) (posedge CK) (-45:-45:-45) (241:241:241))
    )
  )
  (CELL (CELLTYPE "top") (INSTANCE )
    (DELAY (ABSOLUTE
        (INTERCONNECT a/O b/A1 (300:600:720) (300:600:720)) /* FAST_MAX 350 */
    ))
  )
)
"""


def run(sdf, corner, ct=CT):
    d = tempfile.mkdtemp()
    i, o = os.path.join(d, "x.sdf"), os.path.join(d, "o.sdf")
    open(i, "w").write(sdf)
    p = subprocess.run([sys.executable, ct, i, o, corner], capture_output=True, text=True)
    return p.returncode, (open(o).read() if os.path.exists(o) else ""), p.stdout + p.stderr


def cases(ct=CT):
    bad = []

    def chk(name, cond, info):
        print(("PASS " if cond else "FAIL ") + name + ("" if cond else ": " + info))
        if not cond:
            bad.append(name)
    rc, o, msg = run(SDF, "slow", ct)
    chk("slow: LUT arc 100:100:124", rc == 0 and "(IOPATH A1 O6 (100:100:124) (100:100:124))\n" in o, msg + o[:400])
    chk("slow: wire 600:600:720", "(INTERCONNECT a/O b/A1 (600:600:720) (600:600:720))\n" in o, o[:600])
    chk("slow: v:v:v arc kept", "(IOPATH A2 O6 (77:77:77) (77:77:77))" in o, o[:600])
    chk("slow: SETUPHOLD as written", "(SETUPHOLD (posedge D) (posedge CK) (-45:-45:-45) (241:241:241))" in o, o[:600])
    chk("slow: no FAST_MAX comment left", "FAST_MAX" not in o, o[:600])
    rc, o, msg = run(SDF, "fast", ct)
    chk("fast: LUT arc 45:45:56", rc == 0 and "(IOPATH A1 O6 (45:45:56) (45:45:56))\n" in o, msg + o[:400])
    chk("fast: wire 300:300:350", "(INTERCONNECT a/O b/A1 (300:300:350) (300:300:350))\n" in o, o[:600])
    chk("fast: v:v:v arc kept", "(IOPATH A2 O6 (77:77:77) (77:77:77))" in o, o[:600])
    nofmx = SDF.replace(" /* FAST_MAX 56 */", "").replace(" /* FAST_MAX 350 */", "")
    rc, o, msg = run(nofmx, "fast", ct)
    chk("fast without FAST_MAX: refused (exit 2)", rc == 2 and "no FAST_MAX" in msg, "rc %d %s" % (rc, msg))
    rc, o, msg = run(nofmx, "slow", ct)
    chk("slow without FAST_MAX: fine", rc == 0 and "(IOPATH A1 O6 (100:100:124) (100:100:124))" in o, "rc %d %s" % (rc, msg))
    return bad


def main():
    bad = cases()
    d = tempfile.mkdtemp()
    neg = os.path.join(d, "corner_tri_neg.py")
    src = open(CT).read()
    old = 'lo, hi = tris[0][1], tris[0][2]'
    assert old in src
    open(neg, "w").write(src.replace(old, 'lo, hi = tris[0][0], tris[0][2]  # NEG: FAST_MIN with SLOW_MAX'))
    print("NEG (slow MIN from the FAST_MIN column):")
    nb = cases(neg)
    print("NEG %s: %d case(s) failed" % ("PASS" if nb else "FAIL", len(nb)))
    sys.exit(1 if bad or not nb else 0)


if __name__ == "__main__":
    main()
