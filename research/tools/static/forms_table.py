#!/usr/bin/env python3
"""forms_table.py -- the FORMS MENU (PROGRAM 23:16 item 3a): each side takes its best form PER KERNEL (not per seed) by
the mean over its seeds of its own static time; the table shows both picks, the ratio, and the form-matched ratio
(Dynamatic forced onto the form ours shipped) beside it.

  --dyn FORM=FILE      (repeatable) Dynamatic rows of that form: kernel seed status sta_ps cycles (dyn38 collect38.sh
                       columns); several files may give one form (later files fill only (kernel, seed) not yet seen)
  --cols FILE          (repeatable) dynsta_cols.sh / collect_cols.py rows: a route whose sta_meas_old equals a row's sta_ps
                       takes its --cols-col (default sta_meas: with the DSP fill) instead
  --factor F           Dynamatic's period x F (default 1: no margin; the matched margin is MARGIN.md's)
  --ours FILE          ours rows (assemble_*.sh columns) with a form column (--ours-form-col, default 'form'; rows
                       without one are form 'x2'), time --ours-col (default lat_ship)
  --same A:B           rows of kernel A join kernel B (default digitsum:digitdiv, table38.py's convention)
Selection (PROGRAM 4.2: "pick the form per kernel, not per (kernel, seed)"): per kernel and side, a form is a CANDIDATE
only when it has an OK row on EVERY seed of the kernel's FULL seed set on that side = every seed on which ANY form of the
kernel has an OK row. So all candidates are compared on the same seeds. A seed on which no form has an OK row (a route
that failed or was never timed) is out for every form alike and is named in the row ("seeds out"). Each candidate's mean
over the full set; the smallest wins (ties: name them together). A form with OK rows on only some of the full set (e.g.
v32's x8 rows, which exist only on the seeds where x8 won at build time) is NOT a candidate: its seeds were selected per
seed on the vectors it would report. It is listed in the menu as "(partial n/N)"; "partial leads" flags a kernel where
such a form's mean over its own seeds is below the pick's mean over the same seeds (the pick is then provisional until
that form's complement routes are timed). A kernel with no complete form gets no pick ("no complete form") until its
complement routes are timed. --min-seeds (default 2): a full set smaller than that is no pick either (a 1-seed mean is a
seed pick)."""
import argparse
import collections
import csv
import math
import sys


def rows(p):
    with open(p) as f:
        return list(csv.DictReader((l for l in f if not l.startswith("#")), delimiter="\t"))


def gmean(v):
    v = [x for x in v if x and x > 0]
    return math.exp(sum(math.log(x) for x in v) / len(v)) if v else float("nan")


def full_set(d):
    """The kernel's full seed set on one side: every seed on which any form has an OK row (d: form -> {seed: time})."""
    return set().union(*(set(v) for v in d.values())) if d else set()


def pick_full(d, min_seeds=2):
    """d: form -> {seed key: time} (OK rows only).  A form is a candidate only with a row on every seed of full_set(d).
    Returns None (no form at all), or (mean, -n, name, leads) with mean None when no form is complete; leads lists the
    partial forms whose mean over their own seeds is below the pick's mean over the same seeds."""
    if not d:
        return None
    full = full_set(d)
    c = [(sum(v.values()) / len(v), -len(v), f) for f, v in d.items() if set(v) == full and len(v) >= min_seeds]
    if not c:
        return (None, -len(full), "no complete form", [])
    best = min(c)
    # the same routes under two names (a kernel whose default form IS the rolled C): name them together
    tied = sorted(f for m, n, f in c if abs(m - best[0]) <= 1e-6 * best[0] and n == best[1])
    name = "=".join(tied) if len(tied) > 1 else best[2]
    bv = d[best[2]]
    leads = []
    for f, v in sorted(d.items()):
        if set(v) != full and v:
            mp, mb = sum(v.values()) / len(v), sum(bv[x] for x in v) / len(v)
            if mp < mb:
                leads.append("%s %.0f vs %.0f on %s" % (f, mp, mb, ",".join(sorted(v))))
    return (best[0], best[1], name, leads)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--dyn", action="append", required=True)
    ap.add_argument("--cols", action="append", default=[])
    ap.add_argument("--cols-col", default="sta_meas")
    ap.add_argument("--factor", type=float, default=1.0)
    ap.add_argument("--ours", required=True)
    ap.add_argument("--ours-col", default="lat_ship")
    ap.add_argument("--ours-form-col", default="form")
    ap.add_argument("--same", default="digitsum:digitdiv")
    ap.add_argument("--min-seeds", type=int, default=2)
    ap.add_argument("--title", default="FORMS MENU")
    ap.add_argument("--tsv", default=None)
    a = ap.parse_args()
    same = dict(x.split(":") for x in a.same.split(",") if x)
    cols = {}
    for p in a.cols:
        for r in rows(p):
            try:
                cols[(r["kernel"], r["seed"], round(float(r["sta_meas_old"]), 1))] = float(r[a.cols_col])
            except (KeyError, ValueError):
                pass
    dyn = collections.defaultdict(lambda: collections.defaultdict(dict))   # kernel -> form -> seed -> ns
    seen = {"dyn": collections.defaultdict(set), "ours": collections.defaultdict(set)}   # kernel -> every seed with a row
    nfix = 0
    for spec in a.dyn:
        form, path = spec.split("=", 1)
        for r in rows(path):
            k = same.get(r["kernel"], r["kernel"])
            key = r["seed"] + ("" if k == r["kernel"] else "/" + r["kernel"])
            seen["dyn"][k].add(key)
            if r.get("status") != "OK":
                continue
            if key in dyn[k][form]:
                continue
            sta = float(r["sta_ps"])
            c = cols.get((r["kernel"], r["seed"], round(sta, 1)))
            if c is not None:
                sta, nfix = c, nfix + 1
            dyn[k][form][key] = float(r["cycles"]) * sta * a.factor / 1000.0
    ours = collections.defaultdict(lambda: collections.defaultdict(dict))
    for r in rows(a.ours):
        k = same.get(r["kernel"], r["kernel"])
        f = r.get(a.ours_form_col) or "x2"
        key = r["seed"] + ("" if k == r["kernel"] else "/" + r["kernel"])
        seen["ours"][k].add(key)
        if r.get("status") not in ("EDGE", "EDGE-AT-FLOOR", "OK"):
            continue
        try:
            ours[k][f].setdefault(key, float(r[a.ours_col]))
        except (KeyError, ValueError):
            pass

    def pick(d):
        return pick_full(d, a.min_seeds)
    print(a.title)
    print()
    print("Per kernel: each side's form with the smallest MEAN of its own time over the kernel's FULL seed set on that side "
          "(every seed on which any form has an OK row: a form is a candidate only with an OK row on all of them; >= %d "
          "seeds); Dynamatic "
          "= cycles x period x %.3f (%d routes with a re-timed period); ours = %s. '(partial n/N)': not a candidate." % (
              a.min_seeds, a.factor, nfix, a.ours_col))
    print()
    print("| kernel | ours form (seeds) | ours ns | Dynamatic best form (seeds) | Dynamatic ns | ours / Dynamatic, "
          "best forms | Dynamatic in ours' form (seeds) | ours / Dynamatic, form-matched | Dynamatic forms (mean ns) |")
    print("|---|---|---|---|---|---|---|---|---|")
    gb, gm, out, nroll = [], [], [], 0
    nprov = 0
    for k in sorted(set(ours) | set(dyn)):
        fo, fd = full_set(ours.get(k, {})), full_set(dyn.get(k, {}))
        po, pd = pick(ours.get(k, {})), pick(dyn.get(k, {}))
        menu = " ".join("%s %.0f(%s)" % (f, sum(v.values()) / len(v), len(v) if set(v) == fd else "partial %d/%d" % (
            len(v), len(fd))) for f, v in sorted(dyn.get(k, {}).items()))
        lead = [s_ + " partial leads: " + ", ".join(p[3]) for s_, p in (("ours", po), ("Dynamatic", pd)) if p and p[3]]
        lead += ["%s seeds out (no OK row in any form): %s" % (s_, ",".join(sorted(seen[t].get(k, set()) - f_)))
                 for s_, t, f_ in (("ours", "ours", fo), ("Dynamatic", "dyn", fd)) if seen[t].get(k, set()) - f_]
        nprov += any("partial leads" in x for x in lead)
        if po is None or pd is None or po[0] is None or pd[0] is None:
            def why(p, d, full):
                if p is not None and p[0] is not None:
                    return p[2]
                if not d:
                    return "none"
                return "no complete form (%s over %d seeds)" % (", ".join("%s %d" % (f, len(v)) for f, v in sorted(d.items())),
                                                                 len(full))
            print("| %s | %s | - | %s | - | - | - | - | %s |" % (k, why(po, ours.get(k, {}), fo), why(pd, dyn.get(k, {}), fd),
                                                                 menu + ("; " + "; ".join(lead) if lead else "")))
            continue
        fm = dyn[k].get(po[2].split("=")[0])
        dm = (sum(fm.values()) / len(fm)) if fm else None
        rb = po[0] / pd[0]
        rm = po[0] / dm if dm else None
        gb.append(rb)
        if rm:
            gm.append(rm)
        nroll += pd[2] == "rolled"       # strictly the rolled C (not a tie with the default form)
        out.append((k, po[2], -po[1], po[0], pd[2], -pd[1], pd[0], rb, rm))
        print("| %s | %s (%d) | %.0f | %s (%d) | %.0f | **%.3f** | %s | %s | %s |" % (
            k, po[2], -po[1], po[0], pd[2], -pd[1], pd[0], rb,
            ("%.0f (%d)" % (dm, len(fm))) if dm else "none", ("%.3f" % rm) if rm else "-",
            menu + ("; " + "; ".join(lead) if lead else "")))
    print()
    print("geomean over %d kernels: **ours / Dynamatic, each side's best form per kernel: %.3f**; form-matched (Dynamatic "
          "in ours' form, %d kernels): %.3f. Dynamatic's best form is the rolled C on %d kernels. Kernels where a partial "
          "form leads on its own seeds (pick provisional): %d." % (len(gb), gmean(gb), len(gm), gmean(gm), nroll, nprov))
    if a.tsv:
        with open(a.tsv, "w") as f:
            f.write("kernel\tours_form\tours_seeds\tours_ns\tdyn_form\tdyn_seeds\tdyn_ns\tratio_best\tratio_matched\n")
            for r in out:
                f.write("%s\t%s\t%d\t%.1f\t%s\t%d\t%.1f\t%.4f\t%s\n" % (r[:8] + (("%.4f" % r[8]) if r[8] else "-",)))
    return 0


if __name__ == "__main__":
    sys.exit(main())
