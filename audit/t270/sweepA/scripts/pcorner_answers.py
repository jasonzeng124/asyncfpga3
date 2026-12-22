#!/usr/bin/env python3
"""pcorner_answers.py RESULTS_DIR -- p_corner.sh's SLOW_MAX / meas GLS runs (suite_one.sh SUITE_CORNERS) print every call's
odata but nothing compares it with the oracle (p_corner.sh:41-45). Compare them with exp.txt (the C oracle the draws
used), where the run's vector is the gate's vector (same call count) and the kernel returns a value."""
import glob, re, collections, os, sys
os.chdir(sys.argv[1])
c = collections.Counter(); bad = []
def h(s):
    try: return int(s, 16)
    except ValueError: return None
sets = ["suite_v27", "tripcut_a", "tripfuse_a", "val_build_s1", "val_build_s2", "val_build_s3", "val_build_s4m", "u8_v30", "u8b_v30"]
for d in sets:
    for f in glob.glob(d + "/*/pc_*.txt") + glob.glob(d + "/*/*/pc_*.txt"):
        base = os.path.dirname(f)
        try:
            exp = [l.split()[0] for l in open(base + "/exp.txt") if l.strip()]
        except OSError:
            continue
        rx = base + ("/result_x2.txt" if os.path.exists(base + "/result_x2.txt") else "/result.txt")  # the run's own line
        r = open(rx).read()
        got = [re.search(r"odata=(\S+)", l).group(1) for l in open(f) if l.startswith("BENCHRES") and "odata=" in l]
        cor = os.path.basename(f)[3:-4]
        if not got: c[cor + ": no BENCHRES"] += 1; continue
        if len(got) != len(exp): c[cor + ": period vector != gate vector"] += 1; continue
        if any(e == "void" for e in exp): c[cor + ": void kernel (arrays only)"] += 1; continue
        ok = all(h(g) is not None and h(g) == h(e) for g, e in zip(got, exp))
        c[cor + (": right" if ok else ": WRONG")] += 1
        if not ok:
            nh = sum(1 for l in open(f) if " HANG" in l)
            bad.append("%s  %s  route sdf=%s draws=%s rule=%s  %d/%d answers wrong, %d HANG" % (
                f, " ".join(r.split()[:2]), re.search(r"sdf=(\w+)", r).group(1), re.search(r"draws=(\S+)", r).group(1),
                re.search(r"rule=(\S+)", r).group(1), sum(1 for g, e in zip(got, exp) if h(g) != h(e)), len(exp), nh))
for k, v in sorted(c.items()): print("%-50s %d" % (k, v))
for b in bad: print("WRONG:", b)
