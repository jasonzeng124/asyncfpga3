#!/usr/bin/env python3
"""runts_shipped.py RESULTS_DIR -- pulses under 150 ps (GATE_RUNTS=1, report only) in the passing draws of PASS routes."""
import glob, re, sys, os
os.chdir(sys.argv[1])
for d in ["suite_v27", "tripcut_a", "tripfuse_a", "val_build_s1", "val_build_s2", "val_build_s3", "val_build_s4m", "u8_v30"]:
    routes = rt_runt = draws = dr_runt = 0
    for f in glob.glob(d + "/*/result.txt"):
        if "status=PASS" not in open(f).read(): continue
        routes += 1; hit = False
        try: L = [l for l in open(f.rsplit("/", 1)[0] + "/draws.txt") if ":: PASS" in l]
        except OSError: continue
        for l in L:
            draws += 1
            m = re.search(r"runts <150/500/1000 ps (\d+)/", l)
            if m and int(m.group(1)) > 0: dr_runt += 1; hit = True
        rt_runt += hit
    print("%-14s PASS routes %4d (%d with a <150 ps pulse in a passing draw); passing draws %4d (%d with one)" % (d, routes, rt_runt, draws, dr_runt))
