#!/usr/bin/env python3
"""v30_mul_lines.py SPECS_TXT RESULTS_DIR -- for each shipped flow-v30 route (specs_v30.txt: kernel seed record spec),
the multiplier lines (BD_SZ_*_UMULI*) in the rule's own line tables of the shipped iteration (last trim step), both
corners, and all lines whose name mentions MUL."""
import glob, re, sys, os
specs, res = sys.argv[1], sys.argv[2]
for ln in open(specs):
    w = ln.split()
    if len(w) == 3: w = [w[0], w[1], "-", w[2]]
    k, s, rec, spec = w
    d = os.path.join(res, rec)
    if not os.path.isdir(d):
        print(k, s, rec, "NO RECORD"); continue
    r = open(d + "/result.txt").read().split("\n")[0]
    if " form=x4" in r and os.path.isdir(d + "/u4/auto"):     # suite_x4.sh: the x4 form's own run is under u4/
        d = d + "/u4"; r = open(d + "/result.txt").read().split("\n")[0] + " form=x4"
    m = re.search(r" it=(\d+)", r)
    if not m:
        print(k, s, rec, "no it="); continue
    it = m.group(1)
    out = []
    for c in ("0.20", "0.31"):
        fs = sorted(glob.glob(d + "/auto/lines_%st*_%s.txt" % (it, c)), key=lambda p: int(re.search(r"t(\d+)_", p).group(1))) \
            or glob.glob(d + "/auto/lines_%s_%s.txt" % (it, c))
        for l in (open(fs[-1]) if fs else []):
            w = l.rstrip("\n").split("\t")
            if len(w) > 7 and "MUL" in w[0].upper():
                out.append((c, os.path.basename(fs[-1]), w[0].replace("BD_SZ_BRIDGE_I_UDUT_", ""), w[1], w[2], w[3], w[7][:90]))
    print(k, s, rec, "status=" + re.search(r"status=(\S+)", r).group(1), "n_mul_rows=%d" % len(out))
    for o in out: print("   ", *o)
