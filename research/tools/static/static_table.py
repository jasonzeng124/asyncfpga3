#!/usr/bin/env python3
"""static_table.py -- the headline / validation table on STATIC timing on both sides (PROGRAM 2026-12-22 22:38 UTC: "the
headline is STATIC timing on both sides; edges from test inputs are not a speed"), with the matched margin
(research/data/static/MARGIN.md).

  ours        per route: our time per call set of the route AS SHIPPED (--ours-col; default lat_ship = the bench's
              latmin x its bench period summed over the call set, i.e. WITH the bench's handshake (12 ns at meas; at
              --corner smax the period bench_gate.sh ran the bench at, edge_task.sh's latsum since benchclk3); kwin's kernel window column once
              it lands, owner 22:34) at the measured band (margin_gate.sh `meas`). Never a trimmed rung.
  Dynamatic   per route: cycles (the call set's, dyn TSV) x its STATIC period:
                P_meas    dyn_sta.py at the measured band WITH the DSP fill (--cols: dynsta_cols.sh's sta_meas); a route
                          with no re-timed row keeps the recorded sta_ps (no DSP fill) and is flagged: '*' if its kernel
                          has a multiply (--dsp-kernels; the fill may raise it), '!' if its recorded sta_ps is below its
                          own GLS edge (a missed path: max(sta_ps, edge_ps) is used, a LOWER bound on the fixed STA);
                P_matched P at our sizing rule's data corner x the rule's guard (dynsta_cols.sh's sta_rule x --guard,
                          MARGIN.md); a route with no sta_rule uses P_meas x --factor (the factor named in the header).
  ratio       per kernel: mean over its routes on each side (table38.py's convention, --same A:B joins A's routes to B),
              then ours / Dynamatic; geomean over the kernels with both sides.
Columns: static matched (THE figure), static unmatched (Dynamatic at P_meas), and once, the old edge-vs-edge
(table38.py's headline: ours lat_edge / Dynamatic edge_ps x cycles) for comparison.
--corner smax: the SLOW_MAX table (--ours / --dyn = ours_smax.tsv / dyn_smax.tsv: our ship GLS at SLOW_MAX; Dynamatic's
recorded sta_ps there is dyn_sta.py at band 1): a re-timed route is matched by its sta_smax_old, P = sta_smax (the fill
at band 1), P_matched = P x --guard (no corner terms at SLOW_MAX; rule B's +400 ps RAM setup NOT added, which favours
Dynamatic -- MARGIN.md); the rest P x --factor.  The conservative figure.
--kw FILE (helper kwin's ours_kw.tsv: set kernel seed ... status kwin_meas_ns kwin_smax_ns ...): ours = --kw-col of the
rows with status OK and set --kw-set, per (kernel, seed), in place of --ours-col (a seed with no such row is dropped from
both columns of ours); --ours still gives the old edge column.  --match meas with --corner smax: re-timed routes are found
by their measured-band period (dyn_u8ms.tsv's sta_ps) and take sta_smax; routes not re-timed have no SLOW_MAX period
and are left out (counted in the header).
"""
import argparse
import csv
import math
import os
import sys


def gmean(v):
    v = [x for x in v if x and x > 0]
    return math.exp(sum(math.log(x) for x in v) / len(v)) if v else float("nan")


def rows(p):
    with open(p) as f:
        return list(csv.DictReader((l for l in f if not l.startswith("#")), delimiter="\t"))


def load_cols(paths, key="sta_meas_old"):
    """dynsta_cols.sh rows (several files allowed): {(kernel, seed, KEY rounded 0.1): row}."""
    out = {}
    for p in paths or []:
        for r in rows(p):
            try:
                out[(r["kernel"], r["seed"], round(float(r[key]), 1))] = r
            except (KeyError, ValueError):
                pass
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--ours", required=True)
    ap.add_argument("--dyn", required=True)
    ap.add_argument("--ours-col", default="lat_ship")
    ap.add_argument("--ours-label", default="ours ship, WITH the bench's handshake (lat_ship: latmin x 12 ns)")
    ap.add_argument("--cols", action="append", help="dynsta_cols.sh / farm cols.tsv (repeatable)")
    ap.add_argument("--guard", type=float, default=1.03)
    ap.add_argument("--factor", type=float, default=None, help="fallback P_matched / P_meas for routes without sta_rule")
    ap.add_argument("--factor-note", default="")
    ap.add_argument("--dsp-kernels", default="")
    ap.add_argument("--same", default="digitsum:digitdiv")
    ap.add_argument("--title", default="")
    ap.add_argument("--corner", choices=("meas", "smax"), default="meas")
    ap.add_argument("--match", choices=("meas", "smax"), default=None)
    ap.add_argument("--kw", default=None)
    ap.add_argument("--kw-set", default="h")
    ap.add_argument("--kw-col", default="kwin_meas_ns")
    ap.add_argument("--tsv", help="also write the per-kernel numbers here")
    a = ap.parse_args()
    same = dict(x.split(":") for x in a.same.split(",") if x)
    smax = a.corner == "smax"
    match = a.match or a.corner
    cols = load_cols(a.cols, "sta_smax_old" if match == "smax" else "sta_meas_old")
    kw = {}
    if a.kw:
        for r in rows(a.kw):
            if r.get("status") == "OK" and r.get("set") == a.kw_set:
                try:
                    kw[(r["kernel"], r["seed"])] = float(r[a.kw_col])
                except (KeyError, ValueError):
                    pass
    nkw_miss = nskip = 0
    dspk = set(filter(None, a.dsp_kernels.split(",")))

    ours = {}
    for r in rows(a.ours):
        if r.get("status") not in ("EDGE", "EDGE-AT-FLOOR"):
            continue
        k = same.get(r["kernel"], r["kernel"])
        try:
            v = kw[(r["kernel"], r["seed"])] if a.kw else float(r[a.ours_col])
        except (KeyError, ValueError):
            nkw_miss += 1
            continue
        if any(x[2] == r["seed"] for x in ours.get(k, [])):
            continue
        ours.setdefault(k, []).append((v, float(r["lat_edge"]), r["seed"]))
    dyn = {}
    nfix = nfac = 0
    for r in rows(a.dyn):
        if r.get("status") != "OK":
            continue
        k = same.get(r["kernel"], r["kernel"])
        if any(x["seed"] == r["seed"] for x in dyn.get(k, [])):
            continue
        cyc, sta, edge = float(r["cycles"]), float(r["sta_ps"]), float(r["edge_ps"])
        c = cols.get((r["kernel"], r["seed"], round(sta, 1)))
        flag = ""
        if c is not None:
            pm = float(c["sta_smax" if smax else "sta_meas"])
            pr = pm * a.guard if smax else float(c["sta_rule"]) * a.guard
            nfix += 1
        elif smax and match == "meas":
            nskip += 1
            continue
        else:
            pm = sta
            if edge > sta:
                pm, flag = edge, "!"
            elif r["kernel"] in dspk:
                flag = "*"
            pr = pm * a.factor if a.factor else float("nan")
            nfac += 1
        dyn.setdefault(k, []).append(dict(seed=r["seed"], cyc=cyc, pm=pm, pr=pr, edge=edge, flag=flag,
                                          fixed=c is not None))
    ks = sorted(set(ours) | set(dyn))
    out = []
    print(a.title or "STATIC TABLE")
    print()
    if smax:
        print("ours: %s, the shipped route's GLS at SLOW_MAX. Dynamatic: cycles x static period at SLOW_MAX (dyn_sta.py at"
              " band 1; with the DSP fill where re-timed: %d routes); matched = x %.3f%s. THE CONSERVATIVE FIGURE (every arc"
              " at prjxray's sign-off maximum); 'P_meas' below means P at SLOW_MAX." % (
                  a.ours_label, nfix, a.guard, a.factor_note))
    else:
        print("ours: %s. Dynamatic: cycles x static period (dyn_sta.py with the DSP fill); matched = x our rule's"
              " data-corner margin (MARGIN.md): exact per route where re-timed (%d routes), else P_meas x %s%s." % (
                  a.ours_label, nfix, ("%.3f" % a.factor) if a.factor else "-", a.factor_note))
    if a.kw:
        print("ours = %s of %s (set %s, status OK): %d of our ship rows have none and are left out." % (
            a.kw_col, a.kw, a.kw_set, nkw_miss))
    if nskip:
        print("%d Dynamatic routes have no SLOW_MAX period yet (not re-timed) and are left out." % nskip)
    print()
    print("| kernel | routes ours / dyn | %s (ns, call set) | Dynamatic cycles x P_meas | Dynamatic x matched margin |"
          " **ours / Dynamatic, static, matched margin** | static, no margin on Dynamatic | old: both at the GLS edge |"
          " flags |" % "ours ship")
    print("|---|---|---|---|---|---|---|---|---|")
    g_m, g_u, g_e = [], [], []
    for k in ks:
        o, d = ours.get(k, []), dyn.get(k, [])
        if not o or not d:
            print("| %s | %d / %d | %s | - | - | - | - | - | %s |" % (
                k, len(o), len(d), ("%.0f" % (sum(x[0] for x in o) / len(o))) if o else "-",
                "no Dynamatic row" if o else "no row of ours"))
            continue
        os_ = sum(x[0] for x in o) / len(o)
        oe = sum(x[1] for x in o) / len(o)
        dm = sum(x["cyc"] * x["pm"] for x in d) / len(d) / 1000.0
        dr = sum(x["cyc"] * x["pr"] for x in d) / len(d) / 1000.0
        de = sum(x["cyc"] * x["edge"] for x in d) / len(d) / 1000.0
        rm, ru, re_ = os_ / dr, os_ / dm, oe / de
        fl = "".join(sorted(set(x["flag"] for x in d if x["flag"])))
        nf = sum(1 for x in d if x["fixed"])
        g_m.append(rm); g_u.append(ru); g_e.append(re_)
        out.append((k, len(o), len(d), os_, dm, dr, rm, ru, re_, fl, nf))
        print("| %s | %d / %d | %.0f | %.0f | %.0f | **%.3f** | %.3f | %.3f | %s%s |" % (
            k, len(o), len(d), os_, dm, dr, rm, ru, re_, fl, (" re-timed %d/%d" % (nf, len(d))) if nf else ""))
    print()
    print("geomean over %d kernels (one row for: %s): **ours / Dynamatic, static, matched margin: %.3f**; static with no"
          " margin on Dynamatic: %.3f; old edge-vs-edge (same rows): %.3f" % (
              len(g_m), ", ".join("%s as %s" % kv for kv in same.items()) or "none", gmean(g_m), gmean(g_u), gmean(g_e)))
    print("flags: '!' recorded sta_ps below the route's own GLS edge (a missed path, HOLE 1): the edge is used, a lower "
          "bound on the fixed STA; '*' a kernel with a multiply whose route is not re-timed with the DSP fill yet.")
    print("Read with: the matched margin keeps the RATIO fair at one corner; it shows NEITHER side safe across dies (one"
          " board's calibration; 8.5 %% is the median ring scatter, not a worst case). The SLOW_MAX table is the"
          " conservative figure.%s" % ("" if a.kw else " Ours here is bench-inclusive (WITH the bench's handshake), not"
                                     " kernel-only."))
    if a.tsv:
        with open(a.tsv, "w") as f:
            f.write("kernel\troutes_ours\troutes_dyn\tours_ship_ns\tdyn_static_meas_ns\tdyn_static_matched_ns\t"
                    "ratio_static_matched\tratio_static_nomargin\tratio_edge_edge\tflags\tretimed\n")
            for r in out:
                f.write("%s\t%d\t%d\t%.1f\t%.1f\t%.1f\t%.4f\t%.4f\t%.4f\t%s\t%d\n" % r)
    return 0


if __name__ == "__main__":
    sys.exit(main())
