#!/usr/bin/env python3
"""db_order.py [PRJXRAY_DB_PART_DIR] -- every prjxray-db speed-model 4-tuple that breaks the physical ordering, and what
cells/gls/fid/xray_delay.py's ORDER rule (XRAY_DB_ORDER=1; helper sta, audit T270 ST12 / ST15) makes of it. TSV on stdout.

The ordering of a 4-tuple (FAST_MIN, FAST_MAX, SLOW_MIN, SLOW_MAX):
    FAST_MIN <= FAST_MAX,  SLOW_MIN <= SLOW_MAX,  FAST_MIN <= SLOW_MIN,  FAST_MAX <= SLOW_MAX
(a min never exceeds its max; the fast corner is never slower than the slow corner).  The ORDER rule repairs an entry
that breaks it in two steps: (1) within each corner the pair is sorted (min, max); (2) across corners, a FAST figure
above its SLOW counterpart is taken as the SLOW figure.  Scanned: every pip (both directions) and site pin of every
tile_type_*.json, and every IOPATH of timings/*.sdf ((FAST_MIN::FAST_MAX)(SLOW_MIN::SLOW_MAX)).  Timing checks carry
the slow corner only (prjxray utils/makesdf.py:91), so they have nothing to order."""
import glob
import json
import os
import re
import sys

DB = sys.argv[1] if len(sys.argv) > 1 else os.path.expanduser("~/dev2/lib/xray/prjxray-db/zynq7")


def order(t):
    fmn, fmx, smn, smx = t
    fmn, fmx = min(fmn, fmx), max(fmn, fmx)
    smn, smx = min(smn, smx), max(smn, smx)
    return (min(fmn, smn), min(fmx, smx), smn, smx)


def broken(t):
    fmn, fmx, smn, smx = t
    why = []
    if fmn > fmx:
        why.append("FAST_MIN>FAST_MAX")
    if smn > smx:
        why.append("SLOW_MIN>SLOW_MAX")
    if fmn > smn:
        why.append("FAST_MIN>SLOW_MIN")
    if fmx > smx:
        why.append("FAST_MAX>SLOW_MAX")
    return why


def main():
    rows, n = [], {"pip": 0, "site_pin": 0, "iopath": 0}
    for f in sorted(glob.glob(os.path.join(DB, "tile_type_*.json"))):
        tt = os.path.basename(f)[len("tile_type_"):-5]
        t = json.load(open(f))
        for name, p in sorted(t.get("pips", {}).items()):
            for dirn in ("src_to_dst", "dst_to_src"):
                d = (p.get(dirn) or {}).get("delay")
                if not d:
                    continue
                n["pip"] += 1
                v = tuple(float(x) for x in d)
                w = broken(v)
                if w:
                    rows.append(("pip", tt, "%s %s" % (name, dirn), v, order(v), w))
        for site in t.get("sites", []):
            for pin, sp in sorted((site.get("site_pins") or {}).items()):
                d = (sp or {}).get("delay")
                if not d:
                    continue
                n["site_pin"] += 1
                v = tuple(float(x) for x in d)
                w = broken(v)
                if w:
                    rows.append(("site_pin", tt, "%s.%s" % (site.get("type", ""), pin), v, order(v), w))
    rx = re.compile(r"\(IOPATH\s+(\S+)\s+(\S+)\s+\(([-\d.]+)::([-\d.]+)\)\s*\(([-\d.]+)::([-\d.]+)\)\)")
    for f in sorted(glob.glob(os.path.join(DB, "timings", "*.sdf"))):
        tt = os.path.basename(f)[:-4]
        ct = inst = None
        seen = set()
        for line in open(f):
            m = re.search(r'\(CELLTYPE "([^"]*)"\)', line)
            if m:
                ct = m.group(1)
            m = re.search(r"\(INSTANCE\s+(\S*?)\)", line)
            if m:
                inst = m.group(1)
            m = rx.search(line)
            if m:
                n["iopath"] += 1
                v = tuple(float(x) for x in m.groups()[2:])
                w = broken(v)
                k = (ct, inst, m.group(1), m.group(2), v)
                if w and k not in seen:
                    seen.add(k)
                    rows.append(("iopath", tt, "%s/%s %s->%s" % (ct, inst, m.group(1), m.group(2)), v, order(v), w))
    print("# db_order.py %s: scanned %s; %d entries break the ordering" % (DB, n, len(rows)))
    print("kind\ttile_type\tentry\tdb (FAST_MIN,FAST_MAX,SLOW_MIN,SLOW_MAX) ns\tORDER rule\tbroken")
    for r in rows:
        print("%s\t%s\t%s\t%s\t%s\t%s" % (r[0], r[1], r[2], ",".join("%.3f" % x for x in r[3]),
                                         ",".join("%.3f" % x for x in r[4]), "+".join(r[5])))
    return 0


if __name__ == "__main__":
    sys.exit(main())
