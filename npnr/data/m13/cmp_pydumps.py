#!/usr/bin/env python3
"""cmp_pydumps.py A B -- two directories of research's so_dump.py dumps (one JSON per audit run, named <pid>_<n>.json) of
the same round, compared as multisets of runs (each run's whole JSON, canonical).  Prints runs per side, matched, and the
row families present; for runs only on one side, the row keys whose values differ from the nearest run on the other.
Used to put the patched tree's Python re-run (refdu13.sh) against c2d4f478bc3's (runs/dack/ref)."""
import collections, glob, json, os, sys
def load(d):
    out = []
    for f in sorted(glob.glob(os.path.join(d, "*.json"))):
        j = json.load(open(f))
        out.append(json.dumps(j, sort_keys=True))
    return out
a, b = load(sys.argv[1]), load(sys.argv[2])
ca, cb = collections.Counter(a), collections.Counter(b)
m = sum((ca & cb).values())
fam = collections.Counter(k.split(" ")[0] for s in a for k in json.loads(s).get("rows", {}))
famb = collections.Counter(k.split(" ")[0] for s in b for k in json.loads(s).get("rows", {}))
print("runs: A %d, B %d, matched %d, only A %d, only B %d" % (len(a), len(b), m, sum((ca - cb).values()), sum((cb - ca).values())))
print("row families A: %s" % " ".join("%s:%d" % kv for kv in sorted(fam.items())))
print("row families B: %s" % " ".join("%s:%d" % kv for kv in sorted(famb.items())))
for s in list((ca - cb).elements())[:3]:
    ra = json.loads(s).get("rows", {})
    best = min(b, key=lambda t: sum(1 for k, v in json.loads(t).get("rows", {}).items() if ra.get(k) != v) + abs(len(ra) - len(json.loads(t).get("rows", {}))))
    rb = json.loads(best).get("rows", {})
    d = sorted(k for k in set(ra) | set(rb) if ra.get(k) != rb.get(k))
    print("  only-A run: %d row(s) differ from the nearest B run: %s" % (len(d), "; ".join(d[:6])))
print("RESULT", "SAME" if m == len(a) == len(b) else "DIFFERS")
