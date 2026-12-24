#!/usr/bin/env python3
"""Can the board run separate the two wire models?  Feed pulse_judge.py a "board" table made by each GLS model.

    python3 cells/hw/pulse_width/pulse_selfcheck.py GLSDIR PREDICTED.tsv OUTDIR

GLSDIR: pulse_gls.py's WORK (gls_transp.tsv, gls_inertl.tsv); PREDICTED.tsv: pulse_predict.py's table of the same
route.  For each model M a measured table is written exactly as pulse_measure.py would from the board -- the width
w = (P_RB - P_RA) / 2 from M's own ring periods (the calibration, done in M), f = flop toggles per launch edge in M's
PULSE phase -- and judged against the predictions.  A judge that separates the models must say TRANSPORT-LIKE for
the transport GLS and INERTIAL-LIKE for the inertial one.  NEGATIVE CONTROLS (must fail to give a verdict): the
transport table with f permuted across cells (seeded), and with f inverted (1 - f); the judge must say NEITHER or
NO SEPARATION for both.
Exit 0 only if all four come out as required.
"""
import csv
import io
import pathlib
import random
import sys
import contextlib

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import pulse_judge                                         # noqa: E402

KINDS = ["W", "L1", "L2", "L8", "C4", "C16", "RM", "RF"]


def table(gd, model):
    rows = {}
    for r in csv.DictReader(open(gd / ("gls_%s.tsv" % model)), delimiter="\t"):
        rows[(int(r["g"]), int(r["b"]), r["phase"])] = r
    out = []
    for (g, b, ph), r in sorted(rows.items()):
        if ph != "PULSE":
            continue
        pra, prb = int(rows[(g, b, "RA")]["ring_ps"]), int(rows[(g, b, "RB")]["ring_ps"])
        out.append(dict(g=g, b=b, kind=KINDS[(g + b) % 8], p_ra=float(pra), p_rb=float(prb), w=(prb - pra) / 2,
                        sigma_w=1.0, f=int(r["tq_toggles"]) / int(r["nl"]), f_spread=0.0))
    return out


def write(rows, p):
    cols = ["g", "b", "kind", "p_ra", "p_rb", "w", "sigma_w", "f", "f_spread"]
    with open(p, "w") as f:
        f.write("\t".join(cols) + "\n")
        for r in rows:
            f.write("\t".join(("%.2f" % r[c]) if isinstance(r[c], float) else str(r[c]) for c in cols) + "\n")


def run(name, rows, predp, out):
    p = out / ("selfcheck_%s.tsv" % name)
    write(rows, p)
    buf = io.StringIO()
    with contextlib.redirect_stdout(buf):
        rc = pulse_judge.judge(p, predp)
    txt = buf.getvalue()
    (out / ("selfcheck_%s.txt" % name)).write_text(txt)
    verdict = [ln for ln in txt.splitlines() if ln.startswith("===")]
    agree = [ln for ln in txt.splitlines() if ln.startswith("AGREE")]
    print("%-22s %s | %s" % (name, agree[0] if agree else "-", verdict[0] if verdict else "-"))
    return txt


def main():
    gd, predp, out = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2]), pathlib.Path(sys.argv[3])
    out.mkdir(parents=True, exist_ok=True)
    t = run("transport_gls", table(gd, "transp"), predp, out)
    i = run("inertial_gls", table(gd, "inertl"), predp, out)
    shuf = table(gd, "transp")
    fs = [r["f"] for r in shuf]
    random.Random(1).shuffle(fs)
    for r, f in zip(shuf, fs):
        r["f"] = f
    n = run("negctl_shuffled_f", shuf, predp, out)
    inv = table(gd, "transp")
    for r in inv:
        r["f"] = 1.0 - r["f"]
    v = run("negctl_inverted_f", inv, predp, out)
    ok = ("TRANSPORT-LIKE" in t and "INERTIAL-LIKE" in i
          and all("TRANSPORT-LIKE" not in x and "INERTIAL-LIKE" not in x for x in (n, v)))
    print("SELFCHECK %s" % ("PASS" if ok else "FAIL"))
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
