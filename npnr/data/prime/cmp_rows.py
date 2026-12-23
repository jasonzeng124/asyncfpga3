#!/usr/bin/env python3
"""cmp_rows.py PY_SIGNOFF_ROWS.tsv CPP_DUMP_DIR -- the base run's rows at one corner: research's signoff_size.py
signoff_rows.tsv (written by its base run: key, rule, a, b, knob, how) against rulec_size --signoff --so-dump's base.tsv
(key, rule, status, a, b, credit, how).  size_step.sh runs signoff_size.py without so_dump.py, so the sensitivity and
verify runs' rows are not on record; the sizes they lead to (sizes.vh, negative_sized) are compared by the caller.
Per family (the first word of the key): rows, (a) and (b) equal, how text equal; the first differences.  Exit 1 if any
row differs in (a), (b) or how, or is on one side only."""
import collections, sys


def num(x):
    return None if x in ("None", "", None) else float(x)


def main():
    py, cx = sys.argv[1], sys.argv[2] + "/base.tsv"
    P, C = {}, {}
    for ln in open(py):
        if ln.startswith("key\t"):
            continue
        f = ln.rstrip("\n").split("\t")
        P[f[0]] = (f[1], num(f[2]), num(f[3]), f[5] if len(f) > 5 else "")
    for ln in open(cx):
        if ln.startswith("#") or ln.startswith("key\t"):
            continue
        f = ln.rstrip("\n").split("\t")
        C[f[0]] = (f[1], num(f[3]), num(f[4]), f[6] if len(f) > 6 else "")
    t = collections.defaultdict(collections.Counter)
    first = []
    for k in sorted(set(P) | set(C)):
        fam = k.split(" ", 1)[0]
        if k not in P or k not in C:
            t[fam]["one_side"] += 1
            first.append(("one side", k, P.get(k), C.get(k)))
            continue
        p, c = P[k], C[k]
        t[fam]["rows"] += 1
        d = []
        if p[2] != c[2]:
            d.append("b")
        if p[1] != c[1]:
            d.append("a")
        if (p[3] or "") != (c[3] or ""):
            d.append("how")
        for x in d:
            t[fam][x] += 1
        if d and len(first) < 12:
            first.append(("/".join(d), k, p, c))
    bad = sum(t[f]["one_side"] + t[f]["a"] + t[f]["b"] + t[f]["how"] for f in t)
    print("base rows: python %d, c++ %d; %s" % (len(P), len(C), "ALL EQUAL in (a), (b) and how" if not bad else
                                                  "%d difference(s)" % bad))
    print("  " + ", ".join("%s %d%s" % (f, t[f]["rows"], "" if not (t[f]["a"] or t[f]["b"] or t[f]["how"] or t[f]["one_side"])
                                          else " (b %d, a %d, how %d, one side %d)" % (t[f]["b"], t[f]["a"], t[f]["how"],
                                                                                    t[f]["one_side"]))
                       for f in sorted(t)))
    for w, k, p, c in first:
        print("  DIFF %s: %s\n     py  %s\n     cpp %s" % (w, k, str(p)[:300], str(c)[:300]))
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
