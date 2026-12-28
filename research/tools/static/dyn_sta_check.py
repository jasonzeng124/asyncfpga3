#!/usr/bin/env python3
"""dyn_sta_check.py [--routes LIST] [--out DIR] -- HOLE 1's check (PROGRAM 2026-12-22 22:38, "close the holes in static
timing"): on every Dynamatic route with a recorded GLS edge, the static period must not be below the edge (a static
period shorter than a simulated pass means a missed path).

BEFORE (no route needed): every distinct recorded row (kernel, seed, sta_ps, edge_ps) of research/data/headline38/
dyn*.tsv, research/data/validation/table/dyn_*.tsv and research/data/unroll8/*/*/edge.txt; the measured-band rows
compare sta_ps (dyn_sta.py at the GLS band, edge38.sh) with edge_ps; dyn_smax.tsv's rows are the SLOW_MAX column
(sta at band 1 against the SLOW_MAX GLS edge).  -> OUT/before.tsv (all rows, with a 'below' flag).

AFTER (needs the route): for each build dir in LIST (a build38.sh / gls38.sh image: route/route.txt, gls/xray.sdf,
gls/san_routed.json), dyn_sta.py (this tree's) at the GLS band and at band 1, with --dsp off (the old figure: must equal
a recorded sta_ps of that kernel and seed, which identifies the route) and with the DSP fill (setup band, and max).
-> OUT/after.tsv.  A route whose --dsp off figure matches no recorded row is listed as 'unmatched' (not used).

--cols FILE (repeatable; research/tools/static/dynsta_cols.sh rows: kernel seed sta_meas_old sta_meas sta_meas_dmax
sta_rule sta_smax_old sta_smax ...): the same matching without the build (sta_meas_old / sta_smax_old must equal a
recorded sta_ps of that kernel, seed and corner) -> OUT/hole1_check.tsv (research/data/static/hole1_check.tsv).
"""
import argparse
import csv
import glob
import os
import re
import subprocess
import sys

R = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "..", ".."))
STA = os.path.join(R, "research/tools/suite/dyn_sta.py")
GLS_CELL = "CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30"


def recorded():
    rows = []
    files = sorted(glob.glob(os.path.join(R, "research/data/headline38/dyn*.tsv"))) + \
        sorted(glob.glob(os.path.join(R, "research/data/validation/table/dyn_*.tsv")))
    for f in files:
        corner = "slowmax" if os.path.basename(f) == "dyn_smax.tsv" else "band"
        for r in csv.DictReader(open(f), delimiter="\t"):
            try:
                s, e = float(r["sta_ps"]), float(r["edge_ps"])
            except (ValueError, KeyError, TypeError):
                continue
            rows.append(dict(kernel=r["kernel"], seed=r["seed"], sta=s, edge=e, corner=corner,
                             form=r.get("form", ""), src=os.path.relpath(f, R)))
    for f in sorted(glob.glob(os.path.join(R, "research/data/unroll8/*/*/edge.txt"))):
        l = open(f).read().strip().split("\n")[-1].split("\t")
        try:
            rows.append(dict(kernel=l[0], seed=l[1], sta=float(l[6]), edge=float(l[7]), corner="band", form="u8",
                             src=os.path.relpath(f, R)))
        except (IndexError, ValueError):
            pass
    return rows


def distinct(rows):
    d = {}
    for r in rows:
        k = (r["kernel"], r["seed"], r["corner"], r["sta"], r["edge"])
        if k not in d:
            d[k] = dict(r, srcs=[r["src"]])
        else:
            d[k]["srcs"].append(r["src"])
    return list(d.values())


def run_sta(sdf, band, cell, extra):
    cmd = [sys.executable, STA, sdf, "--band", str(band), "--paths", "1", "--census"] + (["--cell", cell] if cell else []) + extra
    out = subprocess.run(cmd, capture_output=True, text=True)
    if out.returncode != 0:
        return None, out.stderr.strip().split("\n")[-1], ""
    m = re.search(r"period_ps (\S+)", out.stdout)
    unt = re.search(r"untimed cells[^:]*: (.*)", out.stdout)
    # the critical path's capture cell type (last line)
    lines = [l for l in out.stdout.split("\n") if re.match(r"^\s+-?\d", l)]
    cap = re.search(r"\[(\S+)\]\s*$", lines[-1]).group(1) if lines else "-"
    lau = re.search(r"\[(\S+)\]\s*$", lines[0]).group(1) if lines else "-"
    return float(m.group(1)), (unt.group(1) if unt else "?"), "%s->%s" % (lau, cap)


def check_cols(rows, files, path):
    seen, outl = set(), []
    for f in files:
        for c in csv.DictReader((l for l in open(f) if not l.startswith("#")), delimiter="\t"):
            for corner, old, new, newx in (("band", c["sta_meas_old"], c["sta_meas"], c["sta_meas_dmax"]),
                                           ("slowmax", c["sta_smax_old"], c["sta_smax"], "-")):
                try:
                    old, new = float(old), float(new)
                except ValueError:
                    continue
                for r in rows:
                    if r["kernel"] != c["kernel"] or r["seed"] != c["seed"] or r["corner"] != corner or \
                            abs(r["sta"] - old) >= 0.15:
                        continue
                    k = (r["kernel"], r["seed"], corner, r["sta"], r["edge"])
                    if k in seen:
                        continue
                    seen.add(k)
                    outl.append((r["kernel"], int(r["seed"]), corner, r["edge"], old, new, newx))
    nb0 = sum(1 for l in outl if l[3] > l[4])
    nb1 = sum(1 for l in outl if l[3] > l[5])
    nbelow = sum(1 for r in rows if r["edge"] > r["sta"])
    with open(path, "w") as f:
        f.write("# HOLE 1 check (research/tools/static/dyn_sta_check.py --cols): recorded Dynamatic (route, corner) rows; "
                "static period vs the route's own GLS edge.\n")
        f.write("# before = the recorded sta_ps (dyn_sta.py without DSP arcs); after = dyn_sta.py with the DSP fill "
                "(setup band; window max in after_dmax, measured band only).\n")
        f.write("# %d of %d distinct recorded rows re-timed (route identified by its --dsp off period = recorded sta_ps); "
                "BELOW before %d (of %d in all recorded rows), BELOW after %d.\n" % (len(outl), len(rows), nb0, nbelow, nb1))
        f.write("kernel\tseed\tcorner\tedge_ps\tsta_before\tbefore\tsta_after\tafter_dmax\tafter\tedge/after\n")
        for k, s_, corner, e, old, new, newx in sorted(outl):
            f.write("%s\t%d\t%s\t%.0f\t%.1f\t%s\t%.1f\t%s\t%s\t%.3f\n" % (
                k, s_, corner, e, old, "BELOW" if e > old else "ok", new, newx, "BELOW" if e > new else "ok", e / new))
    print("cols: %d recorded rows re-timed; BELOW before %d, after %d -> %s" % (len(outl), nb0, nb1, path))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--routes", help="file: one build dir per line")
    ap.add_argument("--out", required=True)
    ap.add_argument("--cols", action="append", default=[])
    a = ap.parse_args()
    os.makedirs(a.out, exist_ok=True)
    rows = distinct(recorded())
    with open(os.path.join(a.out, "before.tsv"), "w") as f:
        f.write("kernel\tseed\tcorner\tsta_ps\tedge_ps\tedge/sta\tbelow\tn_src\tfirst_src\n")
        for r in sorted(rows, key=lambda r: (r["kernel"], int(r["seed"]), r["corner"], r["sta"])):
            f.write("%s\t%s\t%s\t%.1f\t%.0f\t%.3f\t%s\t%d\t%s\n" % (
                r["kernel"], r["seed"], r["corner"], r["sta"], r["edge"], r["edge"] / r["sta"],
                "BELOW" if r["edge"] > r["sta"] else "ok", len(r["srcs"]), r["srcs"][0]))
    nb = sum(1 for r in rows if r["edge"] > r["sta"])
    print("before: %d distinct recorded (route, corner) rows; %d with edge > sta" % (len(rows), nb))
    if a.cols:
        check_cols(rows, a.cols, os.path.join(a.out, "hole1_check.tsv"))
    if not a.routes:
        return 0
    out = open(os.path.join(a.out, "after.tsv"), "w")
    out.write("build\tkernel\tseed\tcorner\tsta_old\tsta_dsp_band\tsta_dsp_max\tedge_ps\tmatched_rows\told/edge\t"
              "new/edge\tbelow_before\tbelow_after\tcrit_new\tuntimed_new\n")
    for b in [l.strip() for l in open(a.routes) if l.strip() and not l.startswith("#")]:
        rt = open(os.path.join(b, "route/route.txt")).readline()
        m = re.match(r"(\w+) seed (\d+)", rt)
        k, s = m.group(1), m.group(2)
        sdf = os.path.join(b, "gls/xray.sdf")
        for corner, band, cell in (("band", 0.2305, GLS_CELL), ("slowmax", 1.0, "")):
            old, _, _ = run_sta(sdf, band, cell, ["--dsp", "off"])
            new, unt, crit = run_sta(sdf, band, cell, [])
            newx, _, _ = run_sta(sdf, band, cell, ["--dsp-setup", "max"])
            hit = [r for r in rows if r["kernel"] == k and r["seed"] == s and r["corner"] == corner and
                   old is not None and abs(r["sta"] - old) < 0.15]
            edges = sorted(set(r["edge"] for r in hit))
            if not hit:
                out.write("%s\t%s\t%s\t%s\t%s\t%s\t%s\t-\tunmatched\t-\t-\t-\t-\t%s\t%s\n" % (
                    b, k, s, corner, old, new, newx, crit, unt))
                continue
            for e in edges:
                out.write("%s\t%s\t%s\t%s\t%.1f\t%.1f\t%.1f\t%.0f\t%d\t%.3f\t%.3f\t%s\t%s\t%s\t%s\n" % (
                    b, k, s, corner, old, new, newx, e, sum(1 for r in hit if r["edge"] == e), e / old, e / new,
                    "BELOW" if e > old else "ok", "BELOW" if e > new else "ok", crit, unt))
            out.flush()
    out.close()
    return 0


if __name__ == "__main__":
    sys.exit(main())
