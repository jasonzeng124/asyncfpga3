#!/usr/bin/env python3
"""race7.py [-j N] [--only SUBSTR] BINDIR -- M7 item 4's check: M6's race corpus (data/m6/corpus.py: every round dir with
a race.txt in runs/{cyc,cyc4,m5,rcsz}, 93 rounds) re-run with M7's race_cli_compat / race_cli from BINDIR (RACE_THREADS=2:
the Monte Carlo runs on 2 threads; arcs.tsv parsed by M7's reader), each in a fresh copy made as corpus.py makes it
(runs/m7/race/<id>/{cc,cf}), and compared byte for byte with M6's own runs of the same round (runs/m6/corpus/<id>/{cc,cf},
M6's final binaries; M6's cc equals research's Python on 93 / 93): race.txt, racek.txt, race_pad.txt, specs/*,
ca/rule/{sizes.vh,negative_sized.tsv}, race_lines.txt.  Writes runs/m7/race/result.tsv and prints a summary."""
import concurrent.futures as cf
import os
import sys

H = os.path.expanduser("~/dev2/proj/afpga-npnr")
sys.path.insert(0, os.path.join(H, "repo/npnr/data/m6"))
import corpus as C  # noqa: E402  (M6's helpers: rounds, prior_lines, setup, compare, timed)

M6 = os.path.join(H, "runs/m6/corpus")
OUT = os.path.join(H, "runs/m7/race")
BIN = None


def one(src):
    rid = os.path.relpath(src, C.RUNS).replace("/", "__")
    w = os.path.join(OUT, rid)
    os.makedirs(w, exist_ok=True)
    prior = C.prior_lines(src)
    row = {"id": rid}
    for v, exe in (("cc", "race_cli_compat"), ("cf", "race_cli")):
        st, rd = C.setup(src, w, v, prior)
        rc, wall, cpu = C.timed([os.path.join(BIN, exe), "check", rd], os.path.join(w, v + ".time"),
                                os.path.join(w, v + ".log"))
        ost = os.path.join(M6, rid, v)
        ord_ = os.path.join(ost, os.path.basename(src))
        diff = C.compare(ost, ord_, st, rd)
        e, u, s = open(os.path.join(M6, rid, v + ".time")).read().split()[-3:]
        row[v] = ",".join(diff) or "SAME"
        row[v + "_rc"], row[v + "_wall"], row[v + "_m6wall"] = rc, wall, float(e)
    return row


def main():
    global BIN
    a = sys.argv[1:]
    j, only = 2, None
    if "-j" in a:
        j = int(a.pop(a.index("-j") + 1))
        a.remove("-j")
    if "--only" in a:
        only = a.pop(a.index("--only") + 1)
        a.remove("--only")
    BIN = os.path.abspath(a[0])
    C.ENV["RACE_THREADS"] = "2"
    rs = [r for r in C.rounds() if (not only or only in r)
          and os.path.isdir(os.path.join(M6, os.path.relpath(r, C.RUNS).replace("/", "__"), "cc"))]
    print("%d rounds" % len(rs), flush=True)
    rows = []
    with cf.ThreadPoolExecutor(j) as ex:
        for row in ex.map(one, rs):
            rows.append(row)
            print("%-70s cc %s (%.2fs, M6 %.2fs)  cf %s (%.2fs, M6 %.2fs)" % (
                row["id"][:70], row["cc"], row["cc_wall"], row["cc_m6wall"], row["cf"], row["cf_wall"],
                row["cf_m6wall"]), flush=True)
    keys = ["id", "cc", "cf", "cc_rc", "cf_rc", "cc_wall", "cc_m6wall", "cf_wall", "cf_m6wall"]
    with open(os.path.join(OUT, "result.tsv"), "w") as f:
        f.write("\t".join(keys) + "\n")
        for r in rows:
            f.write("\t".join(str(r[k]) for k in keys) + "\n")
    n = len(rows)
    tw = lambda k: sum(r[k] for r in rows)
    print("rounds %d; compat SAME as M6 %d; flow SAME as M6 %d; wall cc %.1fs (M6 %.1fs), cf %.1fs (M6 %.1fs)" % (
        n, sum(r["cc"] == "SAME" for r in rows), sum(r["cf"] == "SAME" for r in rows), tw("cc_wall"),
        tw("cc_m6wall"), tw("cf_wall"), tw("cf_m6wall")))


if __name__ == "__main__":
    main()
