#!/usr/bin/env python3
"""Point routes_in.tsv's cycle column (8) at the farm's own auto/cyc_<it>.txt (written by main, 2026-12-25).

h13c's agg.py reads, per ours route, a cycle file with the event graph's "TOTAL chain ... inter-wire ... other ..."
line. The helper's copies (/tmp/bot/tmp/h13c/rc2/<k>_s<n>/cyc.txt) were not kept. The farm task that routed the same
sdf keeps the same file as results/<src>/<task>/auto/cyc_<it>.txt, where <it> is the task's final iteration
(evsplit_all.tsv's it column). This script rewrites column 4 (out json dir) and column 8, and checks that the farm
task's result.txt names the route's sdf and that iteration.

usage (top of a checkout, origin/claude/cluster fetched):
  farmcyc.py EVSPLIT ROUTES_IN OUTDIR CYCDIR [--ref origin/claude/cluster] [--out-json-dir DIR] > ROUTES_FARMCYC
"""
import argparse, csv, os, re, subprocess, sys

ap = argparse.ArgumentParser()
ap.add_argument("evsplit"); ap.add_argument("routes_in"); ap.add_argument("cycdir")
ap.add_argument("--ref", default="origin/claude/cluster")
ap.add_argument("--out-json-dir", default=None, help="replace /tmp/bot/tmp/h13c/out/ in column 4 with this")
a = ap.parse_args()

ev = {}
for r in csv.DictReader(open(a.evsplit), delimiter="\t"):
    ev.setdefault((r["src"], r["task"]), []).append(r)

def show(p):
    t = subprocess.run(["git", "show", "%s:%s" % (a.ref, p)], capture_output=True)
    return t.stdout if t.returncode == 0 else None

os.makedirs(a.cycdir, exist_ok=True)
n = bad = 0
for line in open(a.routes_in):
    f = line.rstrip("\n").split("\t")
    if a.out_json_dir:
        f[3] = f[3].replace("/tmp/bot/tmp/h13c/out/", a.out_json_dir.rstrip("/") + "/")
    f[7] = "-"
    if f[0] == "ours":
        parts = f[6].split("/")            # sdf:X/fasm:Y/<src>/<task>/rc:...
        sdf, src, task = parts[0], parts[2], parts[3]
        rs = ev.get((src, task))
        if rs and rs[0]["P_meas"] not in ("NA", ""):
            it = rs[0]["it"]
            base = "results/%s/%s" % (src, task)
            res = (show(base + "/result.txt") or b"").decode().splitlines()
            m_sdf = re.search(r" sdf=([0-9a-f]+)", res[0]) if res else None
            m_it = re.search(r" it=(\d+)", res[0]) if res else None
            cyc = show("%s/auto/cyc_%s.txt" % (base, it))
            ok = cyc is not None and m_sdf and "sdf:" + m_sdf.group(1) == sdf and m_it and m_it.group(1) == it
            if not ok:
                bad += 1
                print("farmcyc: MISMATCH %s s%s %s it=%s" % (f[1], f[2], base, it), file=sys.stderr)
            else:
                dst = os.path.join(a.cycdir, "%s_s%s.txt" % (f[1], f[2]))
                open(dst, "wb").write(cyc)
                f[7] = dst
                n += 1
    print("\t".join(f))
print("farmcyc: %d cycle files from the farm, %d mismatches" % (n, bad), file=sys.stderr)
sys.exit(1 if bad else 0)
