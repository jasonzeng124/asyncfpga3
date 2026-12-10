#!/usr/bin/env python3
"""table.py [RUNS] -- research/data/unroll_collatz/README.md's RESULT tables from the runs dir (default /tmp/bot/runs/unr):
per form and seed, the flow-trimmed route's measured-band GLS (col18: ns per iteration from vec_slope.py, per call =
lat_call_sum_ns; col_wide's ns per iteration), PASS counts, ANNOTATE_DONE / SDF warnings and the netlist verdict of all
four GLS runs (untrimmed / trimmed x col18 / col_wide), the chain, P (the flow's event graph, ps per trip), and the
ratios to the single-loop x1 testbed's flow-trimmed route of the same seed number and to shipped v16 (both from
research/data/single_loop/README.md, RESULT, FLOW-TRIMMED), Dynamatic's static 9.45 ns and its GLS edge ~7.6 ns.
Then the diagnostic rungs (rung_search.sh / trim_rungs.sh: the chain cut by LUT INIT, NOT sizes)."""
import os, re, sys
U = sys.argv[1] if len(sys.argv) > 1 else "/tmp/bot/runs/unr"
X1 = {1: (13.369, 22476), 2: (14.449, 24264), 3: (14.513, 24360), 4: (12.776, 21576)}   # single-loop, flow-trimmed
V16 = {1: (14.371, 24192), 2: (14.056, 23652), 3: (13.848, 23316), 4: (13.816, 23304)}  # shipped v16 (trimmed)
DYN, EDGE = 9.45, 7.6


def gls(name):
    f = os.path.join(U, "gls", name, "result.txt")
    if not os.path.exists(f):
        return None
    t = open(f).read(); d = {"raw": t}
    m = re.search(r"\| (PASS|FAIL)\s+(\d+)/(\d+)", t); d["pass"] = "%s %s/%s" % m.groups() if m else "NA"
    d["eq"] = "VERDICT: EQUIVALENT" in t
    m = re.search(r"ANNOTATE_DONE=(\d+) sdf-warn/err=(\d+)", t); d["ann"] = (int(m.group(1)), int(m.group(2))) if m else (0, -1)
    m = re.search(r"([\d.]+) ns per iteration \(\+- ([\d.]+)", t); d["it"] = float(m.group(1)) if m else None
    m = re.search(r"lat_call_sum_ns=(\d+)", t); d["call"] = int(m.group(1)) if m else None
    return d


def ulo(path):
    try:
        return int(re.search(r"ULOOP (\d+)", open(path).read()).group(1))
    except (OSError, AttributeError):
        return None


def ft(n):
    O = os.path.join(U, "ft", "auto", "u_" + n); d = {}
    for k, f in (("P", "it_0.txt"), ("P0", "it_0_untrimmed.txt")):
        try:
            d[k] = int(re.search(r"P=(\d+)", open(os.path.join(O, f)).read()).group(1))
        except (OSError, AttributeError):
            d[k] = None
    d["c1"] = ulo(os.path.join(O, "sizes_0_trim.vh"))
    return d


def mean(v):
    v = [x for x in v if x is not None]; return (sum(v) / len(v), min(v), max(v)) if v else (None, None, None)


print("| form | seed | chain sized -> flow-trimmed | P per trip untrimmed -> trimmed (ps) | ns / iter untrimmed -> **trimmed** | per call trimmed (ns) | col_wide ns / iter trimmed | PASS col18 untr / trim | PASS col_wide untr / trim | / x1 same seed (iter / call) | / v16 (iter / call) | / Dyn 9.45 | / Dyn edge 7.6 |")
print("|---|---|---|---|---|---|---|---|---|---|---|---|---|")
S = {}
allok = True
for F in ("x2", "x4"):
    for s in (1, 2, 3, 4):
        n = "%ss%d" % (F, s)
        if not os.path.isdir(os.path.join(U, "hw", n)):
            continue
        t = ft(n); c0 = ulo(os.path.join(U, "hw", n, "sizes.vh"))
        g = {k: gls(n + suf) for k, suf in (("u", ""), ("uw", ".wide"), ("t", "_trim"), ("tw", "_trim.wide"))}
        for k in g:
            if g[k] is None or not g[k]["eq"] or g[k]["ann"] != (1, 0) or not g[k]["pass"].startswith("PASS"):
                allok = False
        T = g["t"]
        r1 = (T["it"] / X1[s][0], T["call"] / X1[s][1]); rv = (T["it"] / V16[s][0], T["call"] / V16[s][1])
        S.setdefault(F, []).append((T["it"], T["call"], g["u"]["it"], g["u"]["call"], g["tw"]["it"], c0, t["c1"], t["P0"], t["P"]))
        print("| %s | %d | %d -> %d | %d -> %d | %.3f -> **%.3f** | %d | %.3f | %s / %s | %s / %s | %.3f / %.3f | %.3f / %.3f | %.2f | %.2f |" % (
            F, s, c0, t["c1"], t["P0"], t["P"], g["u"]["it"], T["it"], T["call"], g["tw"]["it"],
            g["u"]["pass"], T["pass"], g["uw"]["pass"], g["tw"]["pass"], r1[0], r1[1], rv[0], rv[1], T["it"] / DYN, T["it"] / EDGE))
x1m = (sum(v[0] for v in X1.values()) / 4, sum(v[1] for v in X1.values()) / 4)
vm = (sum(v[0] for v in V16.values()) / 4, sum(v[1] for v in V16.values()) / 4)
for F, rs in S.items():
    it = mean([r[0] for r in rs]); ca = mean([r[1] for r in rs]); iu = mean([r[2] for r in rs]); cu = mean([r[3] for r in rs])
    w = mean([r[4] for r in rs]); c0 = mean([r[5] for r in rs]); c1 = mean([r[6] for r in rs]); p0 = mean([r[7] for r in rs]); p1 = mean([r[8] for r in rs])
    print("| %s | mean | %.1f -> %.1f (%d-%d -> %d-%d) | %.0f -> %.0f | %.3f -> **%.3f** (%.3f-%.3f) | **%.0f** (%d-%d) | %.3f | | | **%.3f / %.3f** | %.3f / %.3f | **%.2f** | **%.2f** |" % (
        F, c0[0], c1[0], c0[1], c0[2], c1[1], c1[2], p0[0], p1[0], iu[0], it[0], it[1], it[2], ca[0], ca[1], ca[2], w[0],
        it[0] / x1m[0], ca[0] / x1m[1], it[0] / vm[0], ca[0] / vm[1], it[0] / DYN, it[0] / EDGE))
    print("<!-- %s untrimmed: ns/iter %.3f (%.3f-%.3f), per call %.0f (%d-%d) -->" % (F, iu[0], iu[1], iu[2], cu[0], cu[1], cu[2]))
print("\nevery row of the 4 GLS runs per route (untrimmed / trimmed x col18 / col_wide): PASS, VERDICT EQUIVALENT, "
      "ANNOTATE_DONE, 0 SDF warnings / errors: %s" % ("YES" if allok else "NO -- see the rows"))
print("x1 flow-trimmed mean %.3f / %.0f; v16 %.3f / %.0f" % (x1m + vm))
# diagnostic rungs
print("\n| route | rung (chain, elements) | rule re-run (0.20 / 0.31: A margin; E) | GLS col18 | ns / iter | per call |")
print("|---|---|---|---|---|---|")
for d in sorted(os.listdir(os.path.join(U, "gls"))):
    m = re.match(r"(x[124]s\d)_t(\d+)$", d)
    if not m:
        continue
    n, L = m.group(1), int(m.group(2)); g = gls(d)
    K = os.path.join(U, "rulechk", d, "r0")
    try:
        st = open(os.path.join(K, "status.txt")).read().strip()
    except OSError:
        st = "?"
    am, em = [], []
    for c in ("0.20", "0.31"):
        try:
            rep = open(os.path.join(K, "ca", "rule_" + c, "report.txt")).read().splitlines()
            am += [l.split()[1] for l in rep if re.match(r"^ +A ", l) and "uloop " in l][:1]
            em += [l.split()[1] for l in rep if re.match(r"^ +E ", l)][:1]
        except OSError:
            pass
    print("| %s | %d | %s (A %s; E %s) | %s | %s | %s |" % (n, L, st, " / ".join(am), " / ".join(em), g["pass"] if g else "NA",
          "%.3f" % g["it"] if g and g["it"] else ("NA" if g else "-"), (g["call"] if g["call"] < 10**8 else "NA (a hang)") if g and g["call"] else ("NA (a hang)" if g else "not run / running")))
