#!/usr/bin/env python3
"""test_twin_order.py TREE XRAY_SDF slow|fast OUTDIR -- npnr review2 #3: under TREE's sign-off twin (signoff_audit.write_corner
+ install_twin), no arc's must-be-later value (tighten.arc_later = the twin's wmin) may exceed its must-be-earlier MAX
weight: credit() = MAX - MIN >= 0 on every arc, the premise of check()'s pair pruning (A117, CAP).  prjxray-db's BRKH_INT
NL1BEG*->>*_SLOW pips carry FAST [0.202, 0.105] ns, so a route crossing one has arcs with FAST_MIN > FAST_MAX: HEAD reads
them as given (FAIL at FAST); the patch reads [min, max] and counts them.  PASS iff 0 arcs have MIN twin > MAX."""
import pathlib, sys
tree, xray, corner, od = sys.argv[1], sys.argv[2], sys.argv[3], pathlib.Path(sys.argv[4])
od.mkdir(parents=True, exist_ok=True)
sys.path.insert(0, tree + "/cells/verify")
sys.path.insert(0, tree + "/research/tools")
import signoff_audit as SO
lo, hi = SO.CORNERS[corner]
wc = SO.write_corner
if len(sys.argv) > 5:       # --raw-from TREE0: TREE0's write_corner (HEAD's: no sort), TREE's install_twin -- the clamp's NEG
    import importlib.util
    sp = importlib.util.spec_from_file_location("so_raw", sys.argv[6] + "/research/tools/signoff_audit.py")
    raw = importlib.util.module_from_spec(sp)
    sp.loader.exec_module(raw)
    wc = raw.write_corner
nmin = wc(xray, od / "min.sdf", lo, lo)
nmax = wc(xray, od / "max.sdf", hi, hi)
sys.argv = [sys.argv[0], str(od / "max.sdf")]
import skew
import tighten as T
import corner_audit as CA
SO.install_twin(T, skew, CA, str(od / "min.sdf"), str(od / "max.sdf"), False, None, e_hooks=False)
edges = T.parse_sdf(od / "max.sdf")[0]
n = bad = 0
worst = None
for s, lst in edges.items():
    for d, w in lst:
        n += 1
        m = T.arc_later(s, d, w)
        if m > w:
            bad += 1
            if worst is None or w - m < worst[0]:
                worst = (w - m, s, d, m, w)
sw = {k: v for k, v in list(nmin.items()) + list(nmax.items()) if k.startswith("swapped_")}
print("%s %s: %d arcs, %d with the MIN twin above MAX (worst credit %s); write_corner swapped %s; twin clamped %s"
      % (corner, xray.split("/")[-3] if xray.count("/") > 2 else xray, n, bad,
         "%d on %s -> %s (%d > %d)" % worst if worst else ">= 0", sw or "n/a", SO.CR.get("inverted", "n/a")))
print("PASS" if not bad else "FAIL")
sys.exit(0 if not bad else 1)
