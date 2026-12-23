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
Selection: per kernel and side, each form's mean over its OK seeds; the smallest wins (ties: the form with more seeds).
Forms with fewer than --min-seeds seeds (default 2) are not candidates (a 1-seed mean is a seed pick)."""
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
    nfix = 0
    for spec in a.dyn:
        form, path = spec.split("=", 1)
        for r in rows(path):
            if r.get("status") != "OK":
                continue
            k = same.get(r["kernel"], r["kernel"])
            key = r["seed"] + ("" if k == r["kernel"] else "/" + r["kernel"])
            if key in dyn[k][form]:
                continue
            sta = float(r["sta_ps"])
            c = cols.get((r["kernel"], r["seed"], round(sta, 1)))
            if c is not None:
                sta, nfix = c, nfix + 1
            dyn[k][form][key] = float(r["cycles"]) * sta * a.factor / 1000.0
    ours = collections.defaultdict(lambda: collections.defaultdict(dict))
    for r in rows(a.ours):
        if r.get("status") not in ("EDGE", "EDGE-AT-FLOOR", "OK"):
            continue
        k = same.get(r["kernel"], r["kernel"])
        f = r.get(a.ours_form_col) or "x2"
        key = r["seed"] + ("" if k == r["kernel"] else "/" + r["kernel"])
        try:
            ours[k][f].setdefault(key, float(r[a.ours_col]))
        except (KeyError, ValueError):
            pass

    def pick(d):
        c = [(sum(v.values()) / len(v), -len(v), f) for f, v in d.items() if len(v) >= a.min_seeds]
        if not c:
            return None
        best = min(c)
        # the same routes under two names (a kernel whose default form IS the rolled C): name them together
        tied = sorted(f for m, n, f in c if abs(m - best[0]) <= 1e-6 * best[0] and n == best[1])
        return (best[0], best[1], "=".join(tied) if len(tied) > 1 else best[2])
    print(a.title)
    print()
    print("Per kernel: each side's form with the smallest MEAN over its seeds (>= %d seeds) of its own time; Dynamatic "
          "= cycles x period x %.3f (%d routes with a re-timed period); ours = %s." % (
              a.min_seeds, a.factor, nfix, a.ours_col))
    print()
    print("| kernel | ours form (seeds) | ours ns | Dynamatic best form (seeds) | Dynamatic ns | ours / Dynamatic, "
          "best forms | Dynamatic in ours' form (seeds) | ours / Dynamatic, form-matched | Dynamatic forms (mean ns) |")
    print("|---|---|---|---|---|---|---|---|---|")
    gb, gm, out, nroll = [], [], [], 0
    for k in sorted(set(ours) | set(dyn)):
        po, pd = pick(ours.get(k, {})), pick(dyn.get(k, {}))
        menu = " ".join("%s %.0f(%d)" % (f, sum(v.values()) / len(v), len(v)) for f, v in sorted(dyn.get(k, {}).items()))
        if po is None or pd is None:
            print("| %s | %s | - | %s | - | - | - | - | %s |" % (k, po[2] if po else "none", pd[2] if pd else "none",
                                                                 menu))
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
            ("%.0f (%d)" % (dm, len(fm))) if dm else "none", ("%.3f" % rm) if rm else "-", menu))
    print()
    print("geomean over %d kernels: **ours / Dynamatic, each side's best form per kernel: %.3f**; form-matched (Dynamatic "
          "in ours' form, %d kernels): %.3f. Dynamatic's best form is the rolled C on %d kernels." % (
              len(gb), gmean(gb), len(gm), gmean(gm), nroll))
    if a.tsv:
        with open(a.tsv, "w") as f:
            f.write("kernel\tours_form\tours_seeds\tours_ns\tdyn_form\tdyn_seeds\tdyn_ns\tratio_best\tratio_matched\n")
            for r in out:
                f.write("%s\t%s\t%d\t%.1f\t%s\t%d\t%.1f\t%.4f\t%s\n" % (r[:8] + (("%.4f" % r[8]) if r[8] else "-",)))
    return 0


if __name__ == "__main__":
    sys.exit(main())
