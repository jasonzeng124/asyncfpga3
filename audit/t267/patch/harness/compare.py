#!/usr/bin/env python3
"""compare.py CASE REF -- resumed case (run_case.sh dir) vs the uninterrupted reference (run_case.sh dir, one start).
Compared (wall-time columns ignored: sweep col 13 wall_s, edge.txt col 16 sim_wall_s):
  asked   multiset of (period, META) rows in the final start's OUT/sweep/sweep.tsv == the reference's
  sorted  sweep_sorted.tsv cols 1-12 == the reference's
  row     edge.txt last line, every column but 16
  line1   edge.txt first line (ladder / controls text); rc = exit code of the final start
  extra   GLS runs (OUT/sweep, any start) outside the reference's run set; redo = runs made more than once (killed in flight)
  flipr   runs into OUT/fliprun (the resumed flip control's rerun)"""
import collections, os, sys
C, R = sys.argv[1], sys.argv[2]
def outdir(d):
    last = int(open(os.path.join(d, "last")).read())
    o = os.path.join(d, "out%d" % last)
    return (o if os.path.isdir(o) else os.path.join(d, "out")), last
def rows(f):
    try: return [l.rstrip("\n").split("\t") for l in open(f) if l.strip()]
    except FileNotFoundError: return None
def edge(o):
    try: L = open(os.path.join(o, "edge.txt")).read().rstrip("\n").split("\n")
    except FileNotFoundError: return None, None
    r = L[-1].split("\t"); r = r[:15] + r[16:] if len(r) > 16 else r
    return r, (L[0] if len(L) > 1 else "")
co, cl = outdir(C); ro, _ = outdir(R)
cs, rs = rows(os.path.join(co, "sweep/sweep.tsv")) or [], rows(os.path.join(ro, "sweep/sweep.tsv")) or []
key = lambda r: (int(r[0]), int(r[1]))
asked = collections.Counter(map(key, cs)) == collections.Counter(map(key, rs))
cso, rso = rows(os.path.join(co, "sweep/sweep_sorted.tsv")), rows(os.path.join(ro, "sweep/sweep_sorted.tsv"))
srt = (cso is None and rso is None) or (cso is not None and rso is not None and [r[:12] for r in cso] == [r[:12] for r in rso])
ce, c1 = edge(co); re_, r1 = edge(ro)
crc = open(os.path.join(C, "hk%d/rc" % cl)).read().strip(); rrc = open(os.path.join(R, "hk0/rc")).read().strip()
refset = set(map(key, rs))
runs = collections.Counter(); flipr = 0
for i in range(cl + 1):
    for l in open(os.path.join(C, "hk%d/ledger" % i)) if os.path.exists(os.path.join(C, "hk%d/ledger" % i)) else []:
        p, m, d = l.split()
        if d == "fliprun": flipr += 1
        else: runs[(int(p), int(m))] += 1
extra = sorted(k for k in runs if k not in refset)
redo = sum(v - 1 for v in runs.values() if v > 1)
ok = asked and srt and ce == re_ and c1 == r1 and crc == rrc and not extra
diff = []
if not asked:
    a, b = collections.Counter(map(key, cs)), collections.Counter(map(key, rs))
    diff.append("missing=" + ",".join("%d/%d" % k for k in sorted(b - a)) + " surplus=" + ",".join("%d/%d" % k for k in sorted(a - b)))
if ce != re_: diff.append("row=%s|ref=%s" % ("\t".join(ce or ["-"])[:200], "\t".join(re_ or ["-"])[:200]))
if c1 != r1: diff.append("line1 differs")
print("\t".join([os.path.basename(C), "EQUAL" if ok else "DIFFERS", "starts=%d" % (cl + 1), "asked=%s" % asked, "sorted=%s" % srt,
                 "row=%s" % (ce == re_), "line1=%s" % (c1 == r1), "rc=%s/%s" % (crc, rrc), "extra=%d" % len(extra),
                 "redo=%d" % redo, "flipr=%d" % flipr, "; ".join(diff)]))
