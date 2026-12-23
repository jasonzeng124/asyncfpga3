#!/usr/bin/env python3
"""table.py RUNS -- the sample table: per kernel, today's on-merges arm and every distinct MILP placement (algorithm,
target CPs that gave it), each with its cycles (sum over the suite call set: dynamatic_est.py, checked against the C and
by dyn_vsim.py's exported-Verilog run) and its routed static period (dyn_sta.py at the GLS band = the headline's sta_ps
column, and at SLOW_MAX), per seed. Figure = cycles x period (ns per call set), as research/data/static/table37's
"Dynamatic cycles x P_meas". The best placement per kernel is chosen on SEED 1 ONLY (the selection seed); the reported
figure is the mean over the held-out seeds (2..5) of both the chosen placement and on-merges, so the choice does not
pick its own luck.
Reads RUNS/K/<arm>/line.txt (front_milp.sh), RUNS/K/<arm>/route/s<S>/row.tsv (route_arm.sh); with STA=final the periods
come from RUNS/K/<arm>/route/s<S>/gls/retime.tsv instead (retime.sh: helper sta's final static method, 2026-12-23 02:22Z:
xray_delay.py XRAY_DB_ORDER=1 + registered-DSP arcs, dyn_sta.py --netlist with DSP setups at max); routes not re-timed are
left out."""
import glob
import os
import re
import statistics
import sys

RU = sys.argv[1]
SEL = 1


def front(d):
    p = os.path.join(d, "line.txt")
    if not os.path.isfile(p):
        return None
    l = open(p).read().strip().splitlines()[-1] if open(p).read().strip() else ""
    m = re.search(r"\| ok \| buffers (\d+) \[(.*?)\] \| cycles_sum (\d+) \| (\d+) calls, (\d+) differ .*\| hw (\w+)", l)
    if not m:
        return dict(status=l.split("|", 2)[-1].strip()[:90] if "|" in l else l[:90])
    return dict(status="ok", nbuf=int(m.group(1)), types=m.group(2).strip(), cycles=int(m.group(3)),
                differ=int(m.group(5)), hw=m.group(6))


NEW = os.environ.get("STA") == "final"   # STA=final: sS/gls/retime.tsv (retime.sh: helper sta's final static method)


def rows(d):
    out = {}
    for f in glob.glob(os.path.join(d, "route", "s*", "row.tsv")):
        x = open(f).read().split("\t")
        if NEW:
            rt = os.path.join(os.path.dirname(f), "gls", "retime.tsv")
            if not os.path.isfile(rt):
                continue           # not re-timed yet: left out rather than mixed
            y = open(rt).read().rstrip("\n").split("\t")
            x[3], x[4], x[9], x[10:] = y[0], y[1], y[3], [y[2]]
        try:
            out[int(x[1])] = dict(npnr=float(x[2]), meas=float(x[3]), smax=float(x[4]), luts=int(x[5]), ramb=int(x[6]),
                                  dsp=int(x[7]), sha=x[8], untimed=x[9].strip(), rule=float(x[10]) if len(x) > 10 and x[10].strip() not in ("", "NA") else None)
        except (ValueError, IndexError):
            pass
    return out


def fmt(v, n=0):
    return "-" if v is None else ("%.*f" % (n, v))


def main():
    hl = {}
    hlx = {}
    summ = []
    t37 = os.environ.get("TABLE37")
    if t37 and os.path.isfile(t37):
        for l in open(t37):
            c = [x.strip() for x in l.split("|")]
            if len(c) > 7 and re.match(r"^\d+$", c[4] or ""):
                hl[c[1]] = float(c[4])
                hlx[c[1]] = dict(ours=float(c[3]), dyn=float(c[4]), dynm=float(c[5]), ratio_m=c[6].strip("*"), ratio=c[7])
    print("kernel | arm | buffers | cycles (call set) | seed-1 P_meas ps | seed-1 figure ns | held-out seeds | "
          "P_meas mean (range) ps | figure mean ns | P_smax mean ps | LUTs | vs on-merges")
    print("|".join(["---"] * 12))
    for kd in sorted(glob.glob(os.path.join(RU, "*", "om"))):
        K = os.path.basename(os.path.dirname(kd))
        arms = {}
        for d in sorted(glob.glob(os.path.join(RU, K, "*"))):
            if not os.path.isdir(d) or os.path.basename(d) in ("om",) and False:
                continue
            fr = front(d)
            if fr is None:
                continue
            arms[os.path.basename(d)] = (fr, rows(d))
        # distinct placements: by hw md5
        groups = {}
        for a, (fr, rw) in arms.items():
            if fr.get("status") != "ok":
                continue
            groups.setdefault(fr["hw"], []).append(a)
        om = arms.get("om")
        omfig = None
        omx = (None, None, 0)
        if om and om[0].get("status") == "ok":
            ho = [s for s in om[1] if s != SEL]
            if ho:
                omfig = statistics.mean(om[0]["cycles"] * om[1][s]["meas"] / 1000 for s in ho)
        best = None
        for hw, names in sorted(groups.items(), key=lambda kv: kv[1]):
            rep = "om" if "om" in names else sorted(names)[0]
            fr = arms[rep][0]
            rw = {}
            for n in sorted(names):    # routes of equal arms (same hw.mlir) are routes of one circuit: merge by seed
                for s, r in arms[n][1].items():
                    rw.setdefault(s, r)
            s1 = rw.get(SEL)
            f1 = fr["cycles"] * s1["meas"] / 1000 if s1 else None
            ho = sorted(s for s in rw if s != SEL)
            pm = [rw[s]["meas"] for s in ho]
            fig = statistics.mean(fr["cycles"] * p / 1000 for p in pm) if pm else None
            smx = statistics.mean(rw[s]["smax"] for s in ho) if ho else None
            label = "on-merges" if "om" in names else ",".join(sorted(names, key=lambda n: (n.split("_")[0], float(n.split("_")[1]))))
            rel = (fig / omfig) if (fig and omfig) else None
            print("%s | %s | %s %s | %d | %s | %s | %s | %s | %s | %s | %s | %s" % (
                K, label, fr["nbuf"], "[%s]" % fr["types"], fr["cycles"], fmt(s1["meas"] if s1 else None, 1), fmt(f1),
                ",".join(map(str, ho)) or "-", ("%.1f (%.1f-%.1f)" % (statistics.mean(pm), min(pm), max(pm))) if pm else "-",
                fmt(fig), fmt(smx, 1), rw[min(rw)]["luts"] if rw else "-", fmt(rel, 3)))
            rul = [rw[s]["rule"] for s in ho if rw[s].get("rule")]
            figm = statistics.mean(fr["cycles"] * p * 1.03 / 1000 for p in rul) if len(rul) == len(ho) and ho else None
            if "om" in names:
                omx = (fig, figm, len(ho))
            if "om" not in names and f1 is not None and (best is None or f1 < best[0]):
                best = (f1, label, fig, figm, len(ho), fr["cycles"])
        for a, (fr, rw) in sorted(arms.items()):
            if fr.get("status") != "ok":
                print("%s | %s | %s" % (K, a, fr.get("status")))
        if best:
            print("%s | BEST by seed 1: %s (seed-1 figure %.0f ns); held-out figure %s ns vs on-merges %s ns: %s; headline "
                  "static (table37, cycles x P_meas) %s ns" % (K, best[1], best[0], fmt(best[2]), fmt(omfig),
                  fmt(best[2] / omfig if best[2] and omfig else None, 3), fmt(hl.get(K))))
            summ.append((K, best, omx, hlx.get(K), om[0]["cycles"] if om else None))
    if summ:
        print()
        print("SUMMARY (held-out seeds 2-5; figure = cycles x P_meas; matched = cycles x sta_rule x 1.03, helper sta's MARGIN.md "
              "rule; factor = pick / on-merges, same nextpnr, same STA; 'ours / Dyn' = table37's ours ship over the figure)")
        print("kernel | on-merges cycles | on-merges figure ns (seeds) | pick | pick cycles | pick figure ns (seeds) | factor | "
              "matched: on-merges / pick ns | factor matched | table37 Dyn static ns (6e5d) | table37 ours / Dyn static, no margin "
              "-> with the pick | table37 ours / Dyn matched -> with the pick (matched)")
        print("|".join(["---"] * 12))
        for K, b, o, h, oc in summ:
            f = b[2] / o[0] if b[2] and o[0] else None
            fm = b[3] / o[1] if b[3] and o[1] else None
            r1 = r2 = "-"
            if h:
                r1 = "%s -> %s" % (h["ratio"], fmt(h["ours"] / b[2], 3) if b[2] else "-")
                r2 = "%s -> %s" % (h["ratio_m"], fmt(h["ours"] / b[3], 3) if b[3] else "-")
            print("%s | %s | %s (%d) | %s | %d | %s (%d) | %s | %s / %s | %s | %s | %s | %s" % (
                K, oc, fmt(o[0]), o[2], b[1], b[5], fmt(b[2]), b[4], fmt(f, 3), fmt(o[1]), fmt(b[3]), fmt(fm, 3),
                fmt(h["dyn"]) if h else "-", r1, r2))


if __name__ == "__main__":
    main()
