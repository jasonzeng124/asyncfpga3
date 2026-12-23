#!/usr/bin/env python3
"""cmp_lane_m7b.py BASE_LANE NEW_LANE [CREATOR] -- M7b check 3: a new (unpruned) lane against a PRUNED base lane
(npnr/tools/prune_lane.sh kept its TSVs, texts, status and fasm, and the md5 of every .json / .sdf / .bit / .fasm /
arcs.tsv in outputs.md5).
1. Every file the base kept under lane/sizer/ and lane/hw/ (and lane/r/), byte for byte, each lane's own folder in text
   replaced by "<LANE>"; summary.txt with its seconds stripped.  report.txt, verify.txt, inproc.txt and ca_<b>.txt carry
   run times and the binary's version (rulec's own texts): compared with numbers after "s" / "wall" / "cpu" masked.
2. Every route file in the base's outputs.md5: the new lane's md5, a .json's "creator" line (nextpnr's version string)
   set to CREATOR (the base build's) first.
Exit 0 if all SAME."""
import hashlib, os, re, sys

base, new = os.path.realpath(sys.argv[1]), os.path.realpath(sys.argv[2])
creator = sys.argv[3] if len(sys.argv) > 3 else None
TIMED = ("report.txt", "verify.txt", "inproc.txt", "sizer.log")


def norm(p, root, name):
    b = open(p, "rb").read()
    b = b.replace(root.encode(), b"<LANE>")
    if name == "summary.txt":
        b = re.sub(rb"seconds [0-9.e+-]+", b"seconds X", b)
    if name in TIMED or re.match(r"ca_[0-9.]+\.txt$", name):
        b = re.sub(rb"[0-9]+\.[0-9]+ ?(s|ms)\b", b"T", b)
        b = re.sub(rb"(wall|cpu)[ :]*[0-9.]+", rb"\1 T", b)
        b = re.sub(rb"Version [^)\n]*", b"Version V", b)
        b = re.sub(rb"[0-9.]+ MB", b"M MB", b)
    return b


bad = 0
n = 0
diffs = []
for top in ("lane/sizer", "lane/hw", "lane/r"):
    for dp, dn, fn in os.walk(os.path.join(base, top)):
        for f in sorted(fn):
            p = os.path.join(dp, f)
            if os.path.islink(p) or not os.path.exists(p):  # the base's links into its pruned files
                continue
            rel = os.path.relpath(p, base)
            q = os.path.join(new, rel)
            n += 1
            if not os.path.exists(q):
                diffs.append("MISSING " + rel)
                continue
            if f.endswith((".log",)) and "/hw/" in rel:  # build logs (paths, times): not compared
                n -= 1
                continue
            if norm(p, base, f) != norm(q, new, f):
                diffs.append("DIFF " + rel)
print("kept files compared: %d, differ: %d" % (n, len(diffs)))
for d in diffs:
    print("  " + d)
bad += len(diffs)

m = 0
mdiff = []
newmd5 = {}  # a pruned new lane: its own outputs.md5 (raw md5s: a .json's creator line is its build's)
if os.path.exists(os.path.join(new, "outputs.md5")):
    for line in open(os.path.join(new, "outputs.md5")):
        a, sz, r = line.rstrip("\n").split("  ", 2)
        newmd5[r] = a
for line in open(os.path.join(base, "outputs.md5")):
    md5, size, rel = line.rstrip("\n").split("  ", 2)
    q = os.path.join(new, rel)
    if not os.path.exists(q):
        if rel in newmd5:
            if rel.endswith(".json"):
                mdiff.append("NOT COMPARED (pruned before the comparison; raw md5 carries the build's creator line) " + rel)
                continue
            m += 1
            if newmd5[rel] != md5:
                mdiff.append("DIFF %s (base %s, new %s; from outputs.md5)" % (rel, md5[:8], newmd5[rel][:8]))
            continue
        mdiff.append("MISSING " + rel)
        continue
    b = open(q, "rb").read()
    if rel.endswith(".json") and creator:
        b = re.sub(rb'\n  "creator": "[^"\n]*",\n', ('\n  "creator": "%s",\n' % creator).encode(), b, count=1)
    m += 1
    h = hashlib.md5(b).hexdigest()
    if h != md5:
        mdiff.append("DIFF %s (base %s, new %s)" % (rel, md5[:8], h[:8]))
print("route files (outputs.md5) compared: %d, differ: %d" % (m, len(mdiff)))
for d in mdiff:
    print("  " + d)
bad += len(mdiff)
print("VERDICT %s (%d difference(s))" % ("SAME" if bad == 0 else "DIFF", bad))
sys.exit(1 if bad else 0)
