#!/usr/bin/env python3
"""mkreq_dyncmp.py KERNEL_TABLE_TSV [LOCALCHECK.txt] -- the DRAFT Dynamatic complement request (NOT filed): every
(kernel, seed, form/front) that research/tools/static/kernel_table.py lists in its cmp_dyn column (a Dynamatic form on
a kernel's menu with OK rows on only some of the kernel's seeds, where that kernel has no complete Dynamatic form or a
partial form leads the pick on its own seeds; PROGRAM 4.2 compares forms on the same seed set).  Each route is an
existing dyn_routes.tsv / dyn_routes_v32.tsv recipe (same kernel, form, front, manifest, env) with only the seed changed.
Writes research/data/static/dyn_routes_cmp.tsv and requests_NOT_FILED/dynsta_cmp.sh (dynsta_v32.sh's body -- dynsta_a21's
body on another routes file -- unchanged but for NAME / RT / the array; the same ST9 GLS sample rule: the first x2 row of
each kernel runs the full GLS at P and P/2)."""
import os
import re
import sys

R = os.path.dirname(os.path.abspath(__file__))
kt = sys.argv[1]
H = None
want = []
for l in open(kt):
    f = l.rstrip("\n").split("\t")
    if H is None:
        H = f
        continue
    r = dict(zip(H, f))
    for x in (r.get("cmp_dyn") or "NA").split(" | "):
        m = re.match(r"(\S+) s(\d+) (\S+)/(\S+) \(", x)
        if m and "(waiting" not in x:
            want.append(m.groups())
tmpl = {}
for fn in ("dyn_routes.tsv", "dyn_routes_v32.tsv"):
    for l in open(os.path.join(R, fn)):
        f = l.rstrip("\n").split("\t")
        if l.startswith("#") or len(f) < 10:
            continue
        tmpl.setdefault((f[1], f[3], f[4]), f)
        tmpl[(f[1], f[2], f[3], f[4])] = f
rows, miss = [], []
for k, s, form, front in want:
    if (k, s, form, front) in tmpl:
        miss.append("%s s%s %s/%s: already a route in dyn_routes (re-time, not a complement)" % (k, s, form, front))
        continue
    t = tmpl.get((k, form, front))
    if t is None:
        miss.append("%s s%s %s/%s: no recipe for this (kernel, form, front)" % (k, s, form, front))
        continue
    rows.append([k, s, form, front, t[5], t[6], "-", "-", "complement(of %s)" % t[0]])
rt = os.path.join(R, "dyn_routes_cmp.tsv")
with open(rt, "w") as f:
    f.write("# n\tkernel\tseed\tform\tfront\tmanifest\tenv\tref_sta_ps\tref_edge_ps\ttables (mkreq_dyncmp.py from %s: "
            "Dynamatic's complement routes; each the recipe of dyn_routes row <n> with only the seed changed)\n" % os.path.basename(kt))
    for i, r in enumerate(rows, 1):
        f.write("\t".join([str(i)] + r) + "\n")
    for m in miss:
        f.write("# not tasked: %s\n" % m)
body = open(os.path.join(R, "requests_NOT_FILED", "dynsta_v32.sh")).read()
body = body[body.index("NAME=dynsta_v32"):]
body = body.replace("NAME=dynsta_v32", "NAME=dynsta_cmp").replace("RT=research/data/static/dyn_routes_v32.tsv", "RT=research/data/static/dyn_routes_cmp.tsv")
lc = open(sys.argv[2]).read().rstrip("\n") if len(sys.argv) > 2 else "<not yet run>"
ks = sorted(set(r[0] for r in rows))
hdr = """#!/bin/bash
#CLUSTER array=1-%d cores=2 mem=32G time=90
# dynsta_cmp (helper table 2026-12-23, NOT FILED): Dynamatic's COMPLEMENT routes for the re-based static table (PROGRAM 5
# item 3, 4.2 "each side its best form PER KERNEL": a form competes only with OK rows on the kernel's full seed set,
# research/tools/static/forms_table.py pick_full). %d routes of %d kernels (%s): every Dynamatic form on such a kernel's
# a21 menu whose seed set is partial, at the seeds it lacks; each is an existing dyn_routes.tsv recipe (same front,
# manifest, env) with only the seed changed. Rows: research/data/static/dyn_routes_cmp.tsv (mkreq_dyncmp.py).
# Body: dynsta_v32.sh's = dynsta_a21's (npnr_a21 e5015ac1c00ecc25, the 9 dynsta patches, the ONE arm), unchanged.
# ST9 GLS SAMPLE (dynsta_a21's rule, fixed in advance): the first x2 row of each kernel (DYNSTA_FULL_GLS=1
# DYNSTA_GLS_CHECK=1: GLS at P = sta_meas rounded up must PASS, at P/2 must FAIL).
# NEGATIVE CONTROL: the ST9 sample rows' P/2 GLS (must FAIL), as in dynsta_a21 / dynsta_v32.
# PREDICTION (research, before filing): <research: per kernel, does the completed form change Dynamatic's pick?>
# TIME 90 / mem 32G: dynsta_a21's (its 247 walls max 623 s, 3x = 31 min < 90; u8 / x4 forms, so 32G as a21).
# LOCAL CHECK: %s
# Collect: python3 research/tools/static/collect_cols.py results/dynsta_cmp > research/data/static/dyn_cols_cmp.tsv;
#   research/tools/static/mk_kernel_table.sh reads dyn_cols_cmp.tsv and dynsta_cmp's routes once both exist.
""" % (len(rows), len(rows), len(ks), ", ".join(ks), lc)
op = os.path.join(R, "requests_NOT_FILED", "dynsta_cmp.sh")
open(op, "w").write(hdr + body)
os.chmod(op, 0o755)
print("%s: %d rows (%s); not tasked %d" % (rt, len(rows), ", ".join(ks), len(miss)))
for m in miss:
    print("  not tasked: " + m)
