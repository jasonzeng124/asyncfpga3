#!/usr/bin/env python3
"""corner_table.py --ours ROWS_TSV... --fit DIR --dyn DYN_TSV... [--kernels K,K...] -- the headline's Dynamatic ratio
with both sides at one corner (PROGRAM.md, owner 2026-11-29).  research/data/corner/README.md says what each corner is.

Ours: per judged clean route, P at each corner (research/tools/corner/corner_routes.sh rows: K, seed, the P the flow
recorded, then corner=P); the kernel's figure is the median over its routes, as the headline's.  For a kernel whose
headline figure is a fit (the event graph's marker on another loop: branchloop, brhash), the fit is redone at each
corner from the corner run's own BENCHRES over the gate's vectors (--fit DIR: corner_routes.sh run with VEC=all):
least-squares slope of latmin x fclk on the most executed loop's header executions per call
(research/data/suite/dynamatic/dynamatic_lat.tsv), suite_table.py's slope().
Dynamatic: per route (research/tools/suite/dyn_corner.sh rows: K, seed, nextpnr's period, dyn_sta.py on nextpnr's own
SDF, then the prjxray SDF at slowmax, meas, worst, fastmin), the mean over its routes x the simulated cycles per
iteration of research/tools/suite/dynamatic_ref.tsv ("x C simulated cycles per iteration").
Prints one markdown table row per kernel and the geometric means of four ratios:
  headline   ours at our flow's column (worst) / Dynamatic's nextpnr period (the ratio published so far: two corners)
  slowmax    both at SLOW_MAX, both through the prjxray delay calculator
  meas       both at the measured band (board item 36, 2026-11-29)
  worst      both at our flow's column
and, named apart (not a one-corner ratio): deployed = ours at the measured band / Dynamatic's nextpnr period (its
sign-off clock: a clocked circuit is run at the period it was signed off for, an asynchronous one at its silicon's speed).
"""
import argparse, collections, glob, math, os, re, statistics as st, sys

R = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../.."))
CORNERS = ("worst", "slowmax", "meas")


def host_ps(rows_tsv, k, s):
    """the bench clock of the `worst` P's run: the fclk_ps of the BENCHRES lines in corner_routes.sh's pc/K_S_worst.out
    beside the rows file (research/tools/corner/fullstack_bands.sh runs the bench at bench_sta.py's period, benchclk3);
    without one, 12000 -- the period of every worst P made before that, and of the flow's own (lane2's fullstack_dump.sh
    refuses any other).  Two periods in one run: exit."""
    out = os.path.join(os.path.dirname(os.path.abspath(rows_tsv)), "pc", "%s_%s_worst.out" % (k, s))
    if not os.path.exists(out):
        return 12000
    ps = {m.group(1) for m in (re.search(r"\bfclk_ps=(\d+)", l) for l in open(out) if l.startswith("BENCHRES")) if m}
    if len(ps) > 1:
        sys.exit("corner_table: %s has BENCHRES at %s ps" % (out, ", ".join(sorted(ps))))
    return int(ps.pop()) if ps else 12000


def gmean(v):
    return math.exp(sum(math.log(x) for x in v) / len(v)) if v else float("nan")


def slope(x, y):
    n = len(x)
    mx, my = sum(x) / n, sum(y) / n
    sxx = sum((a - mx) ** 2 for a in x)
    return None if sxx == 0 else sum((a - mx) * (b - my) for a, b in zip(x, y)) / sxx


def dyn_ref():
    out = {}
    for l in open(os.path.join(R, "research/tools/suite/dynamatic_ref.tsv")):
        if l.startswith("#") or not l.strip():
            continue
        f = l.rstrip("\n").split("\t")
        m = re.search(r"x ([0-9.]+) simulated cycles per iteration", f[3]) if len(f) > 3 else None
        out[f[0]] = dict(ns=float(f[1]), tag=f[2], cyc=float(m.group(1)) if m else None)
    return out


def dyn_execs():
    out = {}
    for l in open(os.path.join(R, "research/data/suite/dynamatic/dynamatic_lat.tsv")):
        if l.startswith("#") or not l.strip():
            continue
        f = l.rstrip("\n").split("\t")
        if len(f) > 10 and f[10] not in ("", "-"):
            out[f[0]] = [int(x) for x in f[10].split(",")]
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--ours", nargs="+", default=[])
    ap.add_argument("--fit", nargs="*", default=[], help="directories with pc/K_S_CORNER.out of VEC=all runs")
    ap.add_argument("--dyn", nargs="+", default=[])
    ap.add_argument("--kernels", default="")
    ap.add_argument("--once", default="digitsum", help="kernels left out of the 'counted once' mean (same circuit)")
    ap.add_argument("--no-ratio", default="isprime,stencil_2d",
                    help="kernels kept out of every mean, as the headline's suite_table.py --no-ratio (flow v10: isprime, "
                         "whose ratio the README calls 'not a ratio yet', and stencil_2d)")
    a = ap.parse_args()
    ours = collections.defaultdict(list)       # K -> [(seed, recorded, {corner: P ns})]
    dropped = []                               # (K, seed, why): routes left out, printed after the table
    skipped = []                               # (K, seed): routes not timed (no ratio in the headline)
    twice = []                                 # (K, seed): routes timed twice with equal results (kept once)
    for f in a.ours:
        for l in open(f):
            t = l.rstrip("\n").split("\t")
            if len(t) >= 4 and t[3].startswith("SKIPPED"):
                # not timed on purpose (launch's rows_skip.tsv): a kernel with no ratio in the headline
                skipped.append((t[0], t[1]))
                continue
            if len(t) < 4 or "REBUILD-FAILED" in l:
                if len(t) >= 2:
                    dropped.append((t[0], t[1], "rebuild failed"))
                continue
            d = dict(x.split("=", 1) for x in t[3:] if "=" in x)
            ps = {c: int(v) / 1000.0 for c, v in d.items() if v.isdigit()}
            # the check that makes a rebuild the judged route (README "How each side is measured"; 121 of the 171
            # specs name no judged fasm): P at the flow's own column must equal the P the flow recorded, to the ps
            # (2026-11-29: it was described there but not applied here).  A kernel whose recorded P is not a number
            # (a fit) is re-fitted from --fit and not checked here.
            if t[2].isdigit() and "worst" in d and d["worst"].isdigit() and abs(int(d["worst"]) - int(t[2])) > 1:
                dropped.append((t[0], t[1], "P at the flow column %s ps, the flow recorded %s" % (d["worst"], t[2])))
                continue
            if "worst" in d and d["worst"].isdigit() and int(d["worst"]) % host_ps(f, t[0], t[1]) == 0:
                # suite_table.py's rule: a P that is a multiple of the host clock is a marker clocked by the host (the
                # memory's host port during the array fill), not the kernel's loop; the headline refused it
                dropped.append((t[0], t[1], "P at the flow column %s ps = a multiple of the host clock" % d["worst"]))
                continue
            if t[2].isdigit() and not ("worst" in d and d["worst"].isdigit()):
                dropped.append((t[0], t[1], "no P at the flow column (%s)" % d.get("worst", "-")))
                continue
            # the same route timed twice (the local run and the farm's corner_v10a / b overlap on purpose): kept once,
            # and the two must agree to the ps -- a disagreement is printed with the left-out routes
            # (a row may carry fewer corners: corner_v10c ran the flow column only; the corners both have must agree,
            # and the kept row gets the union)
            prev = [r for r in ours[t[0]] if r[0] == t[1]]
            if prev:
                common = set(prev[0][2]) & set(ps)
                bad = [c for c in common if abs(prev[0][2][c] - ps[c]) > 0.0015]
                if bad or (not common and prev[0][2] and ps):
                    dropped.append((t[0], t[1], "timed twice and the two disagree at %s: %s vs %s" % (
                        ",".join(sorted(bad)) or "no common corner", prev[0][2], ps)))
                else:
                    prev[0][2].update(ps)
                    twice.append((t[0], t[1]))
                continue
            ours[t[0]].append((t[1], t[2], ps))
    execs = dyn_execs()
    fitted = collections.defaultdict(dict)     # (K, seed) -> {corner: slope ns} from the --fit runs
    if a.fit:
        for out in sorted(f for d in a.fit for f in glob.glob(os.path.join(d, "pc", "*_*_*.out"))):
            m = re.match(r"(.+)_(\d+)_(worst|slowmax|meas)\.out$", os.path.basename(out))
            if not m:
                continue
            k, s, c = m.groups()
            lat = {}
            for l in open(out):
                d = dict(re.findall(r"(\w+)=(\S+)", l))
                if l.startswith("BENCHRES") and "latmin" in d:
                    lat[int(d["batch"])] = int(d["latmin"]) * int(d.get("fclk_ps", 12000)) / 1000.0
            v = [lat[b] for b in sorted(lat)]
            ex = execs.get(k)
            if ex and len(ex) == len(v):
                b = slope(ex, v)
                if b:
                    fitted[(k, s)][c] = b
        # a kernel with a fit (its headline figure is the slope: the event graph's marker sat on another loop) takes
        # every corner from the fit, never the refused event-graph P; a corner whose fit run is missing stays empty
        for k in set(k for k, _ in fitted):
            rows = []
            for s in sorted(set(r[0] for r in ours.get(k, [])) | set(s for kk, s in fitted if kk == k)):
                rows.append((s, "fit", dict(fitted.get((k, s), {}))))
            ours[k] = rows
    dyn = collections.defaultdict(list)        # K -> [(seed, nextpnr, sta_nextpnr, slowmax, meas, worst, fastmin)]
    for f in a.dyn:
        for l in open(f):
            t = l.rstrip("\n").split("\t")
            if len(t) == 9 and t[1].isdigit():
                dyn[t[0]].append([t[1]] + [float(x) / 1000.0 for x in t[2:8]])
    ref = dyn_ref()
    ks = [k for k in (a.kernels.split(",") if a.kernels else sorted(ours)) if k]
    print("| kernel | our routes | ours ns/iter: flow column (headline) / SLOW_MAX / measured band, median | Dynamatic"
          " routes, cycles/iter | Dynamatic ns/iter: nextpnr (headline) / prjxray SLOW_MAX / measured band / flow"
          " column | ratio headline (two corners) | ratio both SLOW_MAX | ratio both measured | ratio both flow column |")
    print("|---|---|---|---|---|---|---|---|---|")
    R4 = collections.defaultdict(list)
    noratio = set(a.no_ratio.split(",")) - {""}
    for k in ks:
        rs = ours.get(k, [])
        med = {c: st.median([r[2][c] for r in rs if c in r[2]]) if any(c in r[2] for r in rs) else None for c in CORNERS}
        dr = dyn.get(k, [])
        rf = ref.get(k)
        cyc = rf["cyc"] if rf else None
        if dr and cyc:
            dm = [st.mean(x[i] for x in dr) * cyc for i in (1, 3, 4, 5)]   # nextpnr, slowmax, meas, worst
        else:
            dm = [None] * 4
        rat = [med["worst"] / dm[0] if med["worst"] and dm[0] else None,
               med["slowmax"] / dm[1] if med["slowmax"] and dm[1] else None,
               med["meas"] / dm[2] if med["meas"] and dm[2] else None,
               med["worst"] / dm[3] if med["worst"] and dm[3] else None,
               # deployed (named apart, never the headline): ours at the board's measured band against Dynamatic at the
               # period nextpnr signs off (a clocked circuit runs at its sign-off clock on every board; ours runs at
               # whatever its silicon does)
               med["meas"] / dm[0] if med["meas"] and dm[0] else None]
        for i, x in enumerate(rat):
            if x and k not in noratio:
                R4[i].append((k, x))
        fm = lambda v: "%.2f" % v if v else "-"
        print("| %s | %d | %s / %s / %s | %d, %s | %s / %s / %s / %s | %s | %s | %s | %s |" % (
            k, len(rs), fm(med["worst"]), fm(med["slowmax"]), fm(med["meas"]), len(dr), fm(cyc),
            fm(dm[0]), fm(dm[1]), fm(dm[2]), fm(dm[3]), fm(rat[0]), fm(rat[1]), fm(rat[2]), fm(rat[3])))
    names = ("headline (ours flow column / Dynamatic nextpnr)", "both at SLOW_MAX (prjxray)",
             "both at the measured band", "both at our flow column",
             "deployed (ours measured band / Dynamatic nextpnr sign-off)")
    once = set(a.once.split(",")) - {""}
    for i, nm in enumerate(names):
        v = [x for _, x in R4[i]]
        v1 = [x for k, x in R4[i] if k not in once]
        print("geomean %-50s %.3f over %d kernels; %.3f over %d with %s counted once" % (
            nm, gmean(v), len(v), gmean(v1), len(v1), "/".join(sorted(once)) or "-"))
    print("routes not timed (kernels with no ratio in the headline): %d, %s" % (
        len(skipped), ", ".join(sorted(set(k for k, _ in skipped))) or "-"))
    print("routes timed twice (local and farm), equal to the ps, counted once: %d" % len(twice))
    print("routes left out: %d" % len(dropped))
    for k, s, why in sorted(dropped):
        print("  %s seed %s: %s" % (k, s, why))


if __name__ == "__main__":
    sys.exit(main())
