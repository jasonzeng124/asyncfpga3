#!/usr/bin/env python3
"""mktable.py OUTDIR SPECDIR: A78's table (one row per route) from screen_one.sh's row.txt files (shard A).
A93 (2026-11-29): one more column, the measured band's steers under the Lean extraction's premise (steersafe --srcroot)."""
import glob, os, re, sys
O, S = sys.argv[1], sys.argv[2]
print("route\tfarm part\tsdf (rebuilt = spec)\tdraws\tsteers+muxes whole\tsteers+muxes measured(b)\tRAM whole\tRAM measured(b)\tholds plain/exit measured(b)\tweakest-steer adversary (whole band)\tsteers+muxes measured(b), Lean's premise (A93)")
for r in sorted(glob.glob(O + "/*/row.txt")):
    n = os.path.basename(os.path.dirname(r)); t = open(r).read()
    spec = open("%s/%s.spec" % (S, n)).read()
    part = re.search(r"farm (\S+)\)", spec); part = part.group(1) if part else "?"
    want = re.search(r"^SDF=(\S+)", spec, re.M).group(1)
    m = re.search(r"sdf ([0-9a-f]+)", t); got = m.group(1) if m else "?"
    draws = re.search(r"draws ((?:PASS \d+ FAIL \d+ ?)+)", t); draws = draws.group(1).strip() if draws else "none"
    def band(lbl):
        m = re.search(lbl + r"[^:]*: steers ([^ ]+) / output [^/]*/ ([^/]+)/ link holds bounded (\S+) (\S+)", t)
        if not m: return "?", "?", "?"
        ram = re.search(r"min kappa_lo ([-0-9.]+)", m.group(2)); ram = ram.group(1) if ram else m.group(2).strip()
        return m.group(1), ram, "%s %s" % (m.group(3), m.group(4))
    sw, rw, hw = band("full band"); sm, rm, hm = band(r"measured band \(band_1129b\)")
    adv = re.search(r"weakest-steer adversary first failure: ([^|]+)", t); adv = adv.group(1).strip() if adv else "not run"
    msrc = re.search(r"measured band \(band_1129b\).*?steers, Lean's premise (\S+)", t); msrc = msrc.group(1) if msrc else "not run"
    print("\t".join([n, part, "%s %s" % (got, "SAME" if got == want else "DIFFERENT (spec %s)" % want), draws, sw, sm, rw, rm, hm, adv, msrc]))
