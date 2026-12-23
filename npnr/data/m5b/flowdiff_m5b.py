#!/usr/bin/env python3
"""flowdiff_m5b.py ID... -- M5b check 1, the flow build (full precision, canonical orders) vs research's Python at
f095e385ee on one round: per job, the merged sizes (rule/sizes.vh) that differ with their direction (LONGER = the flow
build's line is longer: more conservative), the per-band proposals that differ with the line's binding row and its
'N ps left' in both (lines.tsv: the need vs the budget at the boundary), rows of negative_sized.tsv in one only, and the
verdict per band (its first line, and the (status, rule, key) set of verdict.tsv; margins compared apart).
Reads runs/m5b/ref/ID and runs/m5b/fl/ID."""
import os, re, sys
D = os.path.expanduser("~/dev2/proj/afpga-npnr/runs/m5b")


def sizes(p):
    r = {}
    for l in open(p):
        m = re.match(r"`define (\S+) (\d+)", l)
        if m:
            r[m.group(1)] = int(m.group(2))
    return r


def lines(p):
    r = {}
    for l in list(open(p))[1:]:
        f = l.rstrip("\n").split("\t")
        r[f[0]] = f
    return r


def neg(p):
    return {tuple(l.rstrip("\n").split("\t")[i] for i in (0, 2)): l.rstrip("\n").split("\t")[1] for l in list(open(p))[1:] if l.strip()}


def verdict(p):
    L = open(p).read().splitlines()
    rows = {}
    for l in L[2:]:
        f = l.split("\t")
        if len(f) >= 4:
            rows[(f[0], f[1], f[3])] = f[2]
    return L[0], rows


tot = {"jobs": 0, "sizes": 0, "longer": 0, "shorter": 0, "verdict_word": 0}
for id in sys.argv[1:]:
    R, C = os.path.join(D, "ref", id), os.path.join(D, "fl", id)
    tot["jobs"] += 1
    out = []
    a, b = sizes(R + "/rule/sizes.vh"), sizes(C + "/rule/sizes.vh")
    for k in sorted(set(a) | set(b)):
        if a.get(k) != b.get(k):
            d = (b.get(k) or 0) - (a.get(k) or 0)
            tot["sizes"] += 1
            tot["longer" if d > 0 else "shorter"] += 1
            out.append("  merged %s: Python %s, flow %s (%s by %d)" % (k, a.get(k), b.get(k), "LONGER" if d > 0 else "SHORTER", abs(d)))
    for band in ("0.20", "0.31"):
        la, lb = lines("%s/rule_%s/lines.tsv" % (R, band)), lines("%s/rule_%s/lines.tsv" % (C, band))
        for k in sorted(set(la) | set(lb)):
            x, y = la.get(k), lb.get(k)
            if x is None or y is None or x[1:3] != y[1:3]:
                out.append("  %s %s: Python size %s -> %s (%s) | flow %s -> %s (%s)" % (
                    band, k, x and x[1], x and x[2], x and x[7], y and y[1], y and y[2], y and y[7]))
        na, nb = neg("%s/rule_%s/negative_sized.tsv" % (R, band)), neg("%s/rule_%s/negative_sized.tsv" % (C, band))
        for k in sorted(set(na) ^ set(nb)):
            out.append("  %s negative_sized row only in %s: %s %s margin %s" % (band, "Python" if k in na else "flow", k[0], k[1], na.get(k, nb.get(k))))
        va, vb = verdict("%s/rule_%s/verdict.tsv" % (R, band)), verdict("%s/rule_%s/verdict.tsv" % (C, band))
        wa, wb = va[0].split(":")[0], vb[0].split(":")[0]
        if wa != wb:
            tot["verdict_word"] += 1
        md = [int(vb[1][k]) - int(va[1][k]) for k in set(va[1]) & set(vb[1]) if re.fullmatch(r"-?\d+", va[1][k]) and re.fullmatch(r"-?\d+", vb[1][k])]
        only = sorted(set(va[1]) ^ set(vb[1]))
        out.append("  %s verdict: Python '%s' | flow '%s'%s; rows only in one: %d%s; margin deltas (flow - Python) over %d common rows: %s" % (
            band, va[0][2:70], vb[0][2:70], "" if wa == wb else "  ** VERDICT DIFFERS **", len(only),
            "".join(" [%s %s %s in %s]" % (k[0], k[1], k[2][:60], "Python" if k in va[1] else "flow") for k in only[:4]),
            len(md), "min %+d max %+d, %d nonzero" % (min(md), max(md), sum(1 for v in md if v)) if md else "-"))
    print("%s:" % id)
    print("\n".join(out))
print("TOTAL %d jobs: %d merged sizes differ (%d LONGER, %d SHORTER in the flow build); verdict word differs in %d band(s)" % (
    tot["jobs"], tot["sizes"], tot["longer"], tot["shorter"], tot["verdict_word"]))
