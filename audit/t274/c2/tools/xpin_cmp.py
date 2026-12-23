#!/usr/bin/env python3
"""xpin_cmp.py OLD.tsv NEW.tsv -- audit T274 C2: compare two Dynamatic sweep tables (sweep38.sh rows: period meta verdict
calls right wrong_result wrong_cycles hang echo_bad collision wrong_array ran wall ...) key by key, and recompute EDGE /
FIRST_FAIL from each with edge38.sh's definition (written here from its text, not imported): a period is ok if every
META row of it is PASS; EDGE = the last ok period going down before the first not-ok one (FIRST_FAIL).
For FAIL rows where the two disagree in the calls-run columns, check consistency with an early stop: the new run must have
stopped at its last call (ran_new < ran_old or ran equal) and the old run's counts must allow its first wrong call to be at
index ran_new - 1 (right_old >= right_new)."""
import sys, collections

def rd(p):
    t = {}
    for ln in open(p):
        f = ln.rstrip("\n").split("\t")
        if len(f) < 12 or not f[0].isdigit():
            continue
        k = (int(f[0]), int(f[1]))
        if k in t:
            print("DUPLICATE key %s in %s" % (k, p))
        t[k] = f
    return t

def edge(t):
    ok = collections.defaultdict(lambda: True)
    for (p, m), f in t.items():
        ok[p] &= f[2] == "PASS"
    e = ff = None
    for p in sorted(ok, reverse=True):
        if ok[p]:
            e = p
        else:
            ff = p
            break
    nm = [p for p in sorted(ok, reverse=True) if ff is not None and p < ff and ok[p]]
    return e, ff, nm

o, n = rd(sys.argv[1]), rd(sys.argv[2])
sh = sorted(set(o) & set(n))
vdiff = [k for k in sh if o[k][2] != n[k][2]]
cdiff = [k for k in sh if o[k][2:12] != n[k][2:12]]
print("rows old %d new %d shared %d old-only %d new-only %d" % (len(o), len(n), len(sh), len(set(o) - set(n)), len(set(n) - set(o))))
print("verdict differs on %d shared keys: %s" % (len(vdiff), " ".join("%d_m%d(%s/%s)" % (k + (o[k][2], n[k][2])) for k in vdiff) or "-"))
print("cols 3-12 differ on %d shared keys (all FAIL in both: %s)" % (len(cdiff), all(o[k][2] != "PASS" and n[k][2] != "PASS" for k in cdiff)))
for k in cdiff:
    a, b = o[k], n[k]
    ro, rn, rano, rann = int(a[4]), int(b[4]), int(a[11]), int(b[11])
    kinds_o = "res %s cyc %s hang %s echo %s coll %s arr %s" % tuple(a[5:11])
    kinds_n = "res %s cyc %s hang %s echo %s coll %s arr %s" % tuple(b[5:11])
    cons = rann <= rano and ro >= rn and rann - rn >= 1
    print("  %5d_m%d old: right %2d ran %2d [%s] | new: right %2d ran %2d [%s] | early-stop-consistent %s" % (
        k[0], k[1], ro, rano, kinds_o, rn, rann, kinds_n, cons))
for nm, t in (("old", o), ("new", n)):
    e, ff, nmo = edge(t)
    print("%s: EDGE %s FIRST_FAIL %s passes below FIRST_FAIL %d (%s)" % (nm, e, ff, len(nmo), ",".join(map(str, nmo)) or "-"))
on = sorted(set(o) - set(n)); nn = sorted(set(n) - set(o))
print("old-only:", " ".join("%d_m%d:%s" % (k + (o[k][2],)) for k in on) or "-")
print("new-only:", " ".join("%d_m%d:%s" % (k + (n[k][2],)) for k in nn) or "-")
