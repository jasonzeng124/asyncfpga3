#!/usr/bin/env python3
"""collect.py [RUNS] -- the result table of research/data/unroll_collatz from the runs dir (default /tmp/bot/runs/unr):
per form and seed, the route's chain (sizes.vh), the flow trim (ft/auto/u_NAME: P untrimmed -> trimmed, the trims, the
trimmed chain), and the measured-band GLS of the untrimmed and the trimmed route on col18 and col_wide (gls/NAME,
gls/NAME.wide, gls/NAME_trim, gls/NAME_trim.wide: PASS k/N, VERDICT, ANNOTATE_DONE, SDF warnings / errors, ns per
iteration from vec_slope.py, lat_call_sum_ns). Prints a markdown table and the means / ranges over the seeds."""
import os, re, sys
U = sys.argv[1] if len(sys.argv) > 1 else "/tmp/bot/runs/unr"


def gls(name):
    f = os.path.join(U, "gls", name, "result.txt")
    if not os.path.exists(f):
        return None
    t = open(f).read()
    d = {}
    m = re.search(r"\| (PASS|FAIL)\s+(\d+)/(\d+)", t); d["pass"] = "%s %s/%s" % m.groups() if m else ("HANG/NA: " + t.split("|")[1].strip()[:40] if "|" in t else "NA")
    d["equiv"] = "EQUIVALENT" if "VERDICT: EQUIVALENT" in t else "NOT-EQUIV"
    m = re.search(r"ANNOTATE_DONE=(\d+) sdf-warn/err=(\d+)", t); d["ann"] = m.groups() if m else ("?", "?")
    m = re.search(r"([\d.]+) ns per iteration \(\+- ([\d.]+), (\d+) calls", t); d["nsit"] = float(m.group(1)) if m else None
    m = re.search(r"lat_call_sum_ns=(\d+)", t); d["call"] = int(m.group(1)) if m else None
    return d


def chain(path):
    try:
        m = re.search(r"ULOOP (\d+)", open(path).read()); return int(m.group(1))
    except (OSError, AttributeError):
        return None


def ft(name):
    O = os.path.join(U, "ft", "auto", "u_" + name)
    d = {}
    for k, f in (("P", "it_0.txt"), ("P0", "it_0_untrimmed.txt")):
        try:
            m = re.search(r"P=(\d+)", open(os.path.join(O, f)).read()); d[k] = int(m.group(1))
        except (OSError, AttributeError):
            d[k] = None
    try:
        d["trims"] = " ".join(l.strip().replace("BD_SZ_BRIDGE_I_UDUT_", "") for l in open(os.path.join(O, "trim_0.txt")) if l.strip())
    except OSError:
        d["trims"] = ""
    return d


def fmt(v, f="%.3f"):
    return "NA" if v is None else f % v


rows = {}
print("| form | seed | chain sized -> trimmed | P untrimmed -> trimmed (ps) | ns/iter untrimmed | ns/iter trimmed | per call trimmed (ns) | col18 untr / trim | col_wide untr / trim | ANNOTATE_DONE / SDF w+e (4 runs) | netlist |")
print("|---|---|---|---|---|---|---|---|---|---|---|")
for F in ("x2", "x4"):
    for s in (1, 2, 3, 4):
        n = "%ss%d" % (F, s)
        if not os.path.exists(os.path.join(U, "hw", n)):
            continue
        c0 = chain(os.path.join(U, "hw", n, "sizes.vh")); t = ft(n)
        c1 = c0
        for tr in t["trims"].split():
            if tr.startswith("ULOOP="):
                c1 = int(tr.split("=")[1])
        g = {k: gls(n + suf) for k, suf in (("u", ""), ("uw", ".wide"), ("t", "_trim"), ("tw", "_trim.wide"))}
        ann = [g[k]["ann"] for k in g if g[k]]
        eq = sorted(set(g[k]["equiv"] for k in g if g[k]))
        rows.setdefault(F, []).append((g["t"]["nsit"] if g["t"] else None, g["t"]["call"] if g["t"] else None,
                                       g["u"]["nsit"] if g["u"] else None, g["u"]["call"] if g["u"] else None, c0, c1))
        print("| %s | %d | %s -> %s | %s -> %s | %s | %s | %s | %s / %s | %s / %s | %s | %s |" % (
            F, s, c0, c1, t["P0"], t["P"], fmt(g["u"]["nsit"] if g["u"] else None), fmt(g["t"]["nsit"] if g["t"] else None),
            fmt(g["t"]["call"] if g["t"] else None, "%d"),
            g["u"]["pass"] if g["u"] else "NA", g["t"]["pass"] if g["t"] else "NA",
            g["uw"]["pass"] if g["uw"] else "NA", g["tw"]["pass"] if g["tw"] else "NA",
            " ".join("%s/%s" % a for a in ann), ",".join(eq)))
print()
for F, rs in rows.items():
    for i, lab in ((0, "ns/iter trimmed"), (1, "per call trimmed"), (2, "ns/iter untrimmed"), (3, "per call untrimmed"), (4, "chain sized"), (5, "chain trimmed")):
        v = [r[i] for r in rs if r[i] is not None]
        if v:
            print("%s %-20s mean %.3f range %s-%s (n=%d)" % (F, lab, sum(v) / len(v), min(v), max(v), len(v)))
