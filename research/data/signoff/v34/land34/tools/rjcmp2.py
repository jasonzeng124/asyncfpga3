#!/usr/bin/env python3
"""rjcmp2.py RJDIR TASK... (env ARMS, default "head s5 s8 s9": HEAD and parts-1-5 arms first (the band comparison), binding rows from the
last arm that has a result) -- land34's exactness table from rjx.sh's arms (RJDIR/{head,s5,s8}/N): per route the verdict in
each arm; HEAD vs s5 (same bands): every verdict row (status rule margin key) that differs, and how many rows differ in
their why-text only; s8: the binding rows (gating.tsv: rule, corner, margin, key, fix) with the PAD target the corner's
report gives the row's node, classified (a) fixable by padding a line / (b) a row class padding cannot fix / (c) tool."""
import collections, os, re, sys
D = sys.argv[1]; tasks = sys.argv[2:]
ARMS = os.environ.get("ARMS", "head s5 s8 s9").split()
def res(a, n):
    p = os.path.join(D, a, n, "result.txt")
    if not os.path.exists(p): return None
    return dict(m.groups() for m in re.finditer(r"(?:^| )([a-z_0-9]+)=(\S*)", open(p).read().strip().splitlines()[-1]))
def vrows(a, n, b):
    p = os.path.join(D, a, n, "verdict_%s.tsv" % b)
    if not os.path.exists(p): return None, None
    L = open(p).read().splitlines()
    rows = [l.split("\t") for l in L[2:] if l.strip()]
    return L[0], rows
UNFIX = {"Q", "R", "R!", "Ix", "G", "X", "U", "J!", "Q!"}
def klass(rule, margin, fix):
    if fix != "line" or rule in UNFIX or margin == "-1": return "b"
    return "a"
out = []
for n in tasks:
    r = {a: res(a, n) for a in ARMS}
    F = [a for a in ARMS if r[a]][-1] if any(r.values()) else ARMS[-1]
    k = next((x for x in r.values() if x), {})
    out.append("== task %s: %s s%s %s (set %s, mem %s; sdf %s bits %s)" % (n, k.get("kernel"), k.get("seed"), k.get("form"), k.get("set"), k.get("mem"), k.get("sdf"), k.get("bits")))
    for a in ARMS:
        x = r[a]
        if not x: out.append("  %-4s (no result)" % a); continue
        v = " ".join("%s=%s" % (t, x.get(t)) for t in ("v020", "v031", "vslow", "vfast") if t in x)
        out.append("  %-4s %-9s gating=%s rows=%s worst=%s %s ceret=%s race=%s rule_code=%s wall=%s%s" % (a, x.get("status"), x.get("gating"), x.get("rows"), x.get("worst"), v, x.get("ceret"), x.get("race_rows"), x.get("rule_code"), x.get("wall_s"), "" if x.get("status") in ("CLEAN", "NOT-CLEAN") else " reason=" + x.get("reason", "")))
    # HEAD vs s5, per band
    for b in ("0.20", "0.31"):
        h1, hr = vrows("head", n, b); s1, sr = vrows("s5", n, b)
        if hr is None or sr is None: out.append("  %s: verdict file missing (head %s, s5 %s)" % (b, hr is not None, sr is not None)); continue
        hk = collections.Counter(tuple(x[:4]) for x in hr); sk = collections.Counter(tuple(x[:4]) for x in sr)
        gone = hk - sk; new = sk - hk
        why = sum(1 for x, y in zip(hr, sr) if x[:4] == y[:4] and x[4:] != y[4:]) if len(hr) == len(sr) else "n/a"
        whyr = collections.Counter(x[1] for x, y in zip(hr, sr) if x[:4] == y[:4] and x[4:] != y[4:]) if len(hr) == len(sr) else {}
        out.append("  head->s5 %s: header %s; rows %d/%d, changed rows -%d +%d, why-text-only %s %s" % (b, "same" if h1 == s1 else "'%s' -> '%s'" % (h1[2:70], s1[2:70]), len(hr), len(sr), sum(gone.values()), sum(new.values()), why, dict(whyr)))
        for x in sorted(gone): out.append("     - %s" % "\t".join(x)[:200])
        for x in sorted(new): out.append("     + %s" % "\t".join(x)[:200])
    # binding rows of the final arm F
    g = os.path.join(D, F, n, "gating.tsv")
    if r[F] and r[F].get("status") not in ("CLEAN", "NOT-CLEAN"):
        out.append("  %s class (c) tool: %s" % (F, r[F].get("reason")))
    if os.path.exists(g):
        for l in open(g).read().splitlines()[1:]:
            f = l.split("\t") + [""] * 5
            rule, m, key, fix, corner = f[:5]
            node = key.split()[-1] if key.split() else key
            c = corner.replace("rule_", "") if corner else "?"
            pad = ""
            rp = os.path.join(D, F, n, "report_%s.txt" % c)
            if os.path.exists(rp):
                for ln in open(rp):
                    if node in ln and "PAD to" in ln:
                        pad = re.search(r"(PAD to \d+)", ln).group(1) + " (" + ln.split()[0] + " " + ln.split()[2] + ")"; break
            out.append("     %s row (%s) %-4s %-5s %6s  %s  fix=%s  %s" % (F, klass(rule, m, fix), rule, c, m, key[:90], fix, pad))
print("\n".join(out))


def cons(a, n, b):
    """report_<b>.txt's 'every constraint' rows -> Counter of (rule, node, margin)"""
    p = os.path.join(D, a, n, "report_%s.txt" % b)
    if not os.path.exists(p): return None
    rows, on = collections.Counter(), False
    for l in open(p):
        if l.startswith("every constraint"): on = True; continue
        if on:
            if not l.strip() or not l.startswith("  "): break
            f = l.split()
            if len(f) >= 3: rows[(f[0], f[2], f[1])] += 1
    return rows


if os.environ.get("CONS"):
    print("\n== every-constraint rows (report.txt), head -> s5, per band: rows whose (rule, node, margin) changed")
    for n in tasks:
        for b in ("0.20", "0.31"):
            h, s = cons("head", n, b), cons("s5", n, b)
            if h is None or s is None: print("task %s %s: missing" % (n, b)); continue
            gone, new = h - s, s - h
            byrule = collections.Counter(k[0] for k in gone)
            print("task %s %s: %d / %d rows; changed %d (by rule %s)" % (n, b, sum(h.values()), sum(s.values()), sum(gone.values()), dict(byrule)))
            g2 = sorted(gone); n2 = sorted(new)
            for x in g2[:12]:
                m = [y for y in n2 if y[0] == x[0] and y[1] == x[1]]
                print("   %s %s: %s -> %s" % (x[0], x[1][:70], x[2], ",".join(y[2] for y in m) or "(gone)"))
            if len(g2) > 12: print("   ... %d more" % (len(g2) - 12))
