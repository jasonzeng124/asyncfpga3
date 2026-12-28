#!/usr/bin/env python3
"""test_annot_tails.py [TREE] -- annot_gate.py's SDF line classes on the tails real routed.sdf lines carry (2026-12-23).
cells/gls/fid/xray_delay.py (since 0647ce6577) writes each IOPATH / INTERCONNECT with its FAST_MAX as a block comment,
and fasm2net's copy adds a ")" after an INTERCONNECT's comment (its uncommented copy drops the line's ")").  Before this
fix annot_gate.py classed every commented line as unparsed: on twoloops s1 x8 it parsed 0 IOPATH (of 55527) and
refused the route, and research/tools/dyn38/gls38.sh stops on its warnings.  ACCEPT lines must match their class;
REJECT lines (other text after the ")") must match no class.  Exit 0 = PASS."""
import os, sys
TREE = sys.argv[1] if len(sys.argv) > 1 else os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)),
                                                                           "..", "..", "..", ".."))
sys.path.insert(0, os.path.join(TREE, "research/data/speed/gen"))
_argv = sys.argv
sys.argv = [sys.argv[0]]
import annot_gate as AG  # noqa: E402
sys.argv = _argv
I8 = " " * 8
ACCEPT = [
    ("io", I8 + "(IOPATH A5 O6 (45:100:124) (45:100:124))"),
    ("io", I8 + "(IOPATH A5 O6 (45:100:124) (45:100:124)) /* FAST_MAX 56 */"),
    ("ic", I8 + "(INTERCONNECT a/O b/A1 (221:816:899) (221:816:899))"),
    ("ic", I8 + "(INTERCONNECT a/O b/A1 (221:816:899) (221:816:899)"),
    ("ic", I8 + "(INTERCONNECT a/O b/A1 (221:816:899) (221:816:899)) /* FAST_MAX 235 */"),
    ("ic", I8 + "(INTERCONNECT a/O b/A1 (221:816:899) (221:816:899)) /* FAST_MAX 235 */)"),
]
REJECT = [
    I8 + "(IOPATH A5 O6 (45:100:124) (45:100:124)) /* SLOW_MAX 56 */",
    I8 + "(IOPATH A5 O6 (45:100:124) (45:100:124)) (7:7:7)",
    I8 + "(IOPATH A5 O6 (45:100:124) (45:100:124)) /* FAST_MAX 56 */)",
    I8 + "(INTERCONNECT a/O b/A1 (221:816:899) (221:816:899)) /* FAST_MAX 235 */))",
    I8 + "(INTERCONNECT a/O b/A1 (221:816:899) (221:816:899)) junk",
    I8 + "(INTERCONNECT a/O b/A1 (221:816:899) (221:816:899) /* FAST_MAX 235 */",
]
cls = dict(AG.RX_R)
bad = 0
for k, ln in ACCEPT:
    ok = bool(cls[k].match(ln))
    bad += not ok
    print("%s accept %-3s %s" % ("ok  " if ok else "FAIL", k, ln.strip()))
for ln in REJECT:
    hit = [k for k, rx in AG.RX_R if rx.match(ln)]
    bad += bool(hit)
    print("%s reject     %s%s" % ("FAIL" if hit else "ok  ", ln.strip(), "  (matched %s)" % hit if hit else ""))
print("PASS" if not bad else "FAIL (%d)" % bad)
sys.exit(1 if bad else 0)
