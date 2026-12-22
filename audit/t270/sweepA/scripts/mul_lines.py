#!/usr/bin/env python3
"""mul_lines.py RESULTS_DIR -- the multiplier lines (BD_SZ_*_UMULI*) of PASS routes in the v29 / v30 farm sets: the rule's
own line table (auto/lines_<it>[t<k>]_<corner>.txt, the last trim step of the shipped iteration) and the ps it leaves."""
import glob, re, sys, os
os.chdir(sys.argv[1])
rows = []
for d in ["tripcut_a", "tripfuse_a", "val_build_s1", "val_build_s2", "val_build_s3", "val_build_s4m", "u8_v30"]:
    for f in glob.glob(d + "/*/result.txt"):
        r = open(f).read()
        if "status=PASS" not in r: continue
        it = re.search(r" it=(\d+)", r).group(1); b = f.rsplit("/", 1)[0] + "/auto/"
        for c in ("0.20", "0.31"):
            fs = sorted(glob.glob(b + "lines_%st*_%s.txt" % (it, c))) or glob.glob(b + "lines_%s_%s.txt" % (it, c))
            for l in (open(fs[-1]) if fs else []):
                w = l.rstrip("\n").split("\t")
                if len(w) > 7 and "UMULI" in w[0]:
                    m = re.search(r"\((-?\d+) ps left\)", w[7])
                    rows.append((int(m.group(1)) if m else 99999, d, r.split()[0], r.split()[1], c,
                                 w[0].replace("BD_SZ_BRIDGE_I_UDUT_", ""), w[1], w[3], w[7][:60]))
rows.sort()
print("ps_left set kernel seed corner line size D_ps why")
for x in rows[:16]: print(*x)
u = set((x[2], x[3], x[5]) for x in rows)
print("distinct (kernel, seed, line):", len(u), "; with < 100 ps left at a rule corner:",
      len(set((x[2], x[3], x[5]) for x in rows if x[0] < 100)))
