#!/usr/bin/env python3
"""mk_milp_tasks.py SCOPE MILP_OUT OUT_TSV [--cps NEXT_TSV] -- the task table of dynbuf_milp (the MILP sweep on the
farm; helper dynbuf2). One task per (kernel/front of SCOPE, algorithm): fpga20 and fpl22 at the grid's CPs that have no
arm yet in MILP_OUT ($SHARED/dyn38/milp_out/<kf>/<algo>_<cp>.tar.gz: the arms run locally before the sweep moved to the
farm -- on-merges and fpga20 CP 3 of every kernel/front -- are reused as they are, same tools and binaries).
--cps NEXT_TSV (pick.py --next: "kernel front algo cps why"): instead of the grid, only those CPs of those
(kernel/front, algorithm) pairs -- the edge rule's next steps (audit T272 A4-6c), for a dynbuf_milp-style request with
the same body; a pair whose kernel/front is not in SCOPE stops the script.
Columns: n kf kernel form front fixroot algo cps. fixroot is repo-relative, or SHARED:<path under $SHARED/dyn38> for the
kernel/fronts whose front was made from an older fixture (fixhist.sh). Rows sorted by the kernel/front's local
fpga20 CP 3 MILP wall time, longest first (the long tasks start in the farm's first round)."""
import argparse, os, re, sys

GRID = ["2", "2.5", "3", "4", "5", "6", "8", "16", "32", "64", "100"]
ALGOS = ["fpga20", "fpl22"]
ap = argparse.ArgumentParser()
ap.add_argument("scope"); ap.add_argument("milp_out"); ap.add_argument("out_tsv")
ap.add_argument("--cps", help="pick.py --next rows: only these CPs per (kernel/front, algorithm)")
A = ap.parse_args()
SCOPE, MO, OUTF = A.scope, A.milp_out, A.out_tsv
want = None
if A.cps:
    want = {}
    for l in open(A.cps):
        if l.startswith("#") or not l.strip():
            continue
        k, front, algo, cps = l.rstrip("\n").split("\t")[:4]
        want[("%s@%s" % (k, front), algo)] = cps.split(",")
rows, seen = [], set()
for l in open(SCOPE):
    if l.startswith("#") or not l.strip():
        continue
    kf, k, form, front, fx, mf, env, st = l.rstrip("\n").split("\t")
    if "/helpers/dynbuf2/fixhist/" in fx:   # the local copy (before staging); SHARED:... is kept as it is
        fx = "SHARED:milp_in/fixhist/" + kf
    w = 0.0
    lt = os.path.join(MO, kf, "fpga20_3.tar.gz")
    if os.path.exists(lt):
        import tarfile
        with tarfile.open(lt) as t:
            m = re.search(r"milp_wall_s (\S+)", t.extractfile("fpga20_3/line.txt").read().decode())
            w = float(m.group(1)) if m and m.group(1) != "-" else 0.0
    for a in ALGOS:
        grid = GRID if want is None else want.get((kf, a), [])
        seen.add((kf, a))
        cps = [c for c in grid if not os.path.exists(os.path.join(MO, kf, "%s_%s.tar.gz" % (a, c)))]
        if cps:
            rows.append((-w, kf, a, k, form, front, fx, ",".join(cps)))
if want is not None and set(want) - seen:
    sys.exit("mk_milp_tasks: --cps rows not in the scope: %s" % " ".join("%s/%s" % x for x in sorted(set(want) - seen)))
rows.sort()
with open(OUTF, "w") as fo:
    fo.write("# n\tkf\tkernel\tform\tfront\tfixroot\talgo\tcps (helper dynbuf2 mk_milp_tasks.py; %s; arms already in "
             "$SHARED/dyn38/milp_out are not rerun)\n" % (("grid " + " ".join(GRID)) if want is None else
                                                          "CPs from --cps %s (the edge rule's next steps)" % A.cps))
    for i, r in enumerate(rows, 1):
        fo.write("\t".join(map(str, (i, r[1], r[3], r[4], r[5], r[6], r[2], r[7]))) + "\n")
print("%d tasks, %d arms" % (len(rows), sum(len(r[7].split(",")) for r in rows)))
