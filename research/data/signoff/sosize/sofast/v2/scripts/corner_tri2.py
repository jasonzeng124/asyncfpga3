#!/usr/bin/env python3
"""corner_tri2.py XRAY_SDF OUT slow|fast -- sofast v2: corner_tri.py (sosize v3, blob 1d34237f) except that an arc
whose corner MIN exceeds its MAX (prjxray: FAST_MIN > FAST_MAX on a few wires) is kept as written and counted instead of
refused. corner_tri.py's text: the route's prjxray SDF with every IOPATH / INTERCONNECT triple rewritten to
(LO:LO:HI) of ONE corner: slow = (SLOW_MIN:SLOW_MIN:SLOW_MAX), fast = (FAST_MIN:FAST_MIN:FAST_MAX), so cells/gls/gen.py's
GLS_SDF_FIELD=band reads band 0 as the corner's MIN and band 1 as its MAX and never mixes the two corners in one arc
(PROGRAM 4.3: "never mix a fast-corner value with a slow-corner one in one analysis").

Why: the suite's two sign-off vertices (PROGRAM 4.3, owner 2026-12-22 23:16 item 4: "draws ... run at the two sign-off
vertices (chains MIN / rest MAX and the reverse), not random m50 draws") are band runs on this SDF --
  v1  GLS_SDF_BAND=1 (every arc at the corner's MAX) and the delay chains (research/tools/band_inst_list.py, the draws'
      own chain list: IOPATHs of the chain cells and every INTERCONNECT into them) at band 0 (the corner's MIN);
  v2  the reverse: GLS_SDF_BAND=0, chains at 1.
cells/gls/fid/xray_delay.py writes (FAST_MIN:SLOW_MIN:SLOW_MAX); FAST_MAX only as "/* FAST_MAX n */" after the arc with
research/data/signoff/xray_fastmax.patch (not landed): without it the fast corner is refused (exit 2), except for an arc
xray_delay kept at nextpnr's one number (v:v:v), which is v at every corner (signoff_audit.write_corner's rule).
SETUPHOLD and everything else is copied as written. Prints "corner_tri: CORNER: n IOPATH, m INTERCONNECT, k kept (v:v:v)".
"""
import collections
import re
import sys

RE_ARC = re.compile(r"\((INTERCONNECT|IOPATH)\s")
RE_TRI = re.compile(r"\((-?\d+):(-?\d+):(-?\d+)\)")
RE_FMAX = re.compile(r"[ \t]*/\* FAST_MAX (-?\d+) \*/")


def main():
    if len(sys.argv) != 4 or sys.argv[3] not in ("slow", "fast"):
        sys.exit("usage: corner_tri.py XRAY_SDF OUT slow|fast")
    src, out, corner = sys.argv[1:4]
    n = collections.Counter()
    with open(out, "w") as f:
        for ln in open(src):
            m = RE_ARC.search(ln)
            if m and RE_TRI.search(ln):
                tris = RE_TRI.findall(ln)
                if corner == "slow":
                    lo, hi = tris[0][1], tris[0][2]
                else:
                    mf = RE_FMAX.search(ln)
                    if mf:
                        lo, hi = tris[0][0], mf.group(1)
                    elif len(set(tris[0])) == 1:
                        lo = hi = tris[0][0]
                        n["kept"] += 1
                    else:
                        sys.stderr.write("corner_tri: no FAST_MAX on: %s (research/data/signoff/xray_fastmax.patch is "
                                         "not in the xray_delay.py that wrote %s)\n" % (ln.strip()[:120], src))
                        sys.exit(2)
                if any(t != tris[0] for t in tris[1:]):     # xray_delay writes the same triple twice (no rise/fall)
                    sys.stderr.write("corner_tri: two different triples on: %s\n" % ln.strip()[:120])
                    sys.exit(2)
                if int(lo) > int(hi):       # sofast v2: kept as written (gen.py's band reads lo + b * (hi - lo): band 0 = the
                    n["lo>hi"] += 1         # corner's MIN column, band 1 its MAX column, as signoff_audit.write_corner reads them)
                    if n["lo>hi"] <= 5:
                        sys.stderr.write("corner_tri2: %s MIN %s > MAX %s (kept) on: %s\n" % (corner, lo, hi, ln.strip()[:100]))
                ln = RE_FMAX.sub("", RE_TRI.sub("(%s:%s:%s)" % (lo, lo, hi), ln))
                n[m.group(1)] += 1
            f.write(ln)
    if not n["IOPATH"] or not n["INTERCONNECT"]:
        sys.stderr.write("corner_tri: %s has no IOPATH or no INTERCONNECT triple\n" % src)
        sys.exit(2)
    print("corner_tri2: %s: %d IOPATH, %d INTERCONNECT, %d kept (v:v:v), %d with MIN > MAX kept as written" % (
        corner, n["IOPATH"], n["INTERCONNECT"], n["kept"], n["lo>hi"]))


if __name__ == "__main__":
    main()
