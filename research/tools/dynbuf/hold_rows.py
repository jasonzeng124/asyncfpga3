#!/usr/bin/env python3
"""hold_rows.py [--table FILE] [--results DIR] [--requests DIR] [--name NAME] OUTDIR -- the rows of the hold-repaired
re-route of Dynamatic's 4.2 picks (weekly review 2026-12-24 part 1c: "the same rule on both sides, or Dynamatic's
hold-repaired period"; helper dynpack 2026-12-24).  Run from the top of a checkout.

ROWS   every held-out route of every pick of --table (research/data/dynbuf/table_all.tsv, its 'pick' rows): the routes
       rows of research/data/dynbuf/routes_*.tsv and research/data/dynbuf/rolled/routes_*.tsv with the pick's kernel,
       front (the pick without '+portb'), form and a seed 2-5, whose env carries WRAP38_PORTB=1 exactly when the pick ends
       in '+portb' (pass2.py's rule: the env of the placement's p1 rows, port B added for a '+portb' pick) -- the rows table_all.tsv's held-out figure came from (routes_pick.tsv: dynbuf_picka / pickb), or will
       come from (routes_pick2.tsv: dynbuf_pick2a, pending), and an on-merges pick's seeds 2-5 (routes_om.tsv).  Exactly one
       routes row per (kernel, seed) of a pick, else exit 1 (two waves routing one held-out seed: say which one counts).
       A pick with no such row (its held-out wave not drafted yet) is listed in OUTDIR/<NAME>_notin.txt, not guessed.
       Each row keeps its source's seed, form, front, env and tables column (',gls' = the source's GLS sample: GLS at P
       and P/2 again on the repaired route).
OUT    OUTDIR/rows_<NAME>.tsv      routes-format rows (n kernel seed form front manifest env ref_sta_ps ref_edge_ps
                                   tables), mkreq.py WAVE rows' ROWS input (mkreq.py renumbers and orders them)
       OUTDIR/<NAME>_src.tsv       per (kernel, seed, form, front): the pick, portb, the source routes file and row, the
                                   source request(s) with a result of this tree's dynsta set (task = row there), and the
                                   a21 row's status / hold / hold_exact_ps / sta_so_crpr_u / sta_so_slow / fasm_md5 /
                                   npsdf_md5 read from those results ('pending' if none yet): THE CONTROL's reference
       OUTDIR/row_times_<NAME>.tsv kernel seed form front minutes why: 3 x the source task's run time (status.txt
                                   seconds, the largest over its results of this dynsta set), at least 10; a row with no
                                   finished source task gets its source request's #CLUSTER time (mkreq.py --pack sums them)
       OUTDIR/fronts_manifest.sha256  the lines of research/data/dynbuf/fronts_manifest.sha256 and rolled/'s for the rows'
                                   (front, kernel) pairs (the body re-roots them; mkreq.py checks every row has lines)
Exit 0 = written; 1 = an ambiguous or unreadable input."""
import argparse
import collections
import glob
import hashlib
import math
import os
import re
import sys

ap = argparse.ArgumentParser()
ap.add_argument("outdir")
ap.add_argument("--table", default="research/data/dynbuf/table_all.tsv")
ap.add_argument("--results", default="results", help="results/<request>/<task>/result.txt (+ status.txt): the a21 rows")
ap.add_argument("--requests", default="research/cluster/requests")
ap.add_argument("--patches", default="research/data/static/patches/dynsta")
ap.add_argument("--name", default="hold3")
a = ap.parse_args()


def die(m):
    sys.stderr.write("hold_rows.py: %s\n" % m)
    sys.exit(1)


def tsv(p):
    L = [l.rstrip("\n").split("\t") for l in open(p) if l.strip()]
    return [dict(zip(L[0], r)) for r in L[1:]]


psf = sorted(f for f in os.listdir(a.patches) if f.endswith(".patch"))
PMD5 = hashlib.md5(b"".join(open(os.path.join(a.patches, f), "rb").read() for f in psf)).hexdigest()[:12]
picks = [r for r in tsv(a.table) if r.get("row") == "pick"]
RF = sorted(glob.glob("research/data/dynbuf/routes_*.tsv") + glob.glob("research/data/dynbuf/rolled/routes_*.tsv"))
byk = collections.defaultdict(list)   # (kernel, front) -> [(routes file, row fields)]
p1env = collections.defaultdict(set)  # (kernel, front) -> envs of its p1 rows (pass2.py's p2_by_wrapper rule)
for f in RF:
    w = os.path.basename(f)[len("routes_"):-len(".tsv")]
    for l in open(f):
        x = l.rstrip("\n").split("\t")
        if not l.startswith("#") and len(x) >= 10 and x[0].isdigit():
            byk[(x[1], x[4])].append((f, x))
            if not (w.startswith("pick") or w.startswith("pb") or w.endswith("pb")):
                p1env[(x[1], x[4])].add(x[6])


def with_portb(env):
    """mkreq.py WAVE pick's env of a port-B pick"""
    if "WRAP38_PORTB=1" in env:
        return env
    return "WRAP38_PORTB=1" if env in ("-", "") else env + ",WRAP38_PORTB=1" if env == "VAL" else None
rows, notin = [], []
for p in picks:
    k, pk = p["kernel"], p["pick"]
    if pk in ("-", ""):
        notin.append("%s\tno pick (status %s)" % (k, p.get("status", "-")))
        continue
    fr, pb = pk.replace("+portb", ""), pk.endswith("+portb")
    d = p1env.get((k, fr), set())
    if len(d) != 1:
        die("%s %s: its placement has %d p1 envs (%s): the pick's wrapper cannot be told" % (k, pk, len(d), " / ".join(sorted(d))))
    env = with_portb(next(iter(d))) if pb else next(iter(d))   # the pick's wrapper: port B added, or its own wave's env
    got = collections.defaultdict(list)
    for f, x in byk[(k, fr)]:
        if x[2] in ("2", "3", "4", "5") and x[3] == p["form"] and x[6] == env:
            got[x[2]].append((f, x))
    if not got:
        notin.append("%s\t%s: no held-out routes row (n_pick %s): its held-out wave is not drafted" % (k, pk, p.get("n_pick")))
        continue
    for s in sorted(got):
        if len(got[s]) > 1:
            die("%s %s seed %s has %d routes rows (%s): which one counts?" % (k, pk, s, len(got[s]),
                ", ".join("%s:%s" % (f, x[0]) for f, x in got[s])))
        f, x = got[s][0]
        rows.append(dict(k=k, s=s, form=x[3], fr=fr, env=x[6], tb=x[9], pick=pk, pb=pb, src=f, srow=int(x[0])))
    if len(got) != 4:
        notin.append("%s\t%s: %d of 4 held-out seeds have a routes row (%s)" % (k, pk, len(got), ",".join(sorted(got))))

# the a21 results of the source rows: every request whose RT= is the source routes file (task = row: unpacked waves)
rq_of = collections.defaultdict(list)
for q in sorted(glob.glob(os.path.join(a.requests, "*.sh"))):
    m = re.search(r"^RT=([^;\s]+)", open(q).read(), re.M)
    if m:
        rq_of[m.group(1)].append(os.path.basename(q)[:-3])
COLS = ("status", "hold", "hold_exact_ps", "sta_so_crpr_u", "sta_so_slow", "fasm_md5", "npsdf_md5")


def kv(p):
    t = open(p).read().strip()
    return dict(re.findall(r"(\w+)=(\S+)", t.splitlines()[-1] if t else ""))


secs, ctime = {}, {}
for q in sorted({n for r in rows for n in rq_of.get(r["src"], [])}):
    sp = os.path.join(a.results, q, "status.txt")
    if os.path.exists(sp):
        for l in open(sp):
            x = l.split()
            if len(x) == 5 and x[0].isdigit() and x[4].isdigit():
                secs[(q, int(x[0]))] = int(x[4])
    m = re.search(r"^#CLUSTER .*time=(\d+)", open(os.path.join(a.requests, q + ".sh")).read(), re.M)
    ctime[q] = int(m.group(1)) if m else 60
src_rows, times = [], []
for r in rows:
    have = []
    for q in rq_of.get(r["src"], []):
        rp = os.path.join(a.results, q, str(r["srow"]), "result.txt")
        if os.path.exists(rp):
            d = kv(rp)
            if d.get("patches") == PMD5:
                if (d.get("kernel"), d.get("seed"), d.get("form"), d.get("front")) != (r["k"], r["s"], r["form"], r["fr"]):
                    die("%s: result names %s/%s/%s/%s, routes row %s of %s is %s/%s/%s/%s" % (rp, d.get("kernel"), d.get("seed"),
                        d.get("form"), d.get("front"), r["srow"], r["src"], r["k"], r["s"], r["form"], r["fr"]))
                have.append((q, d))
    # several results of one row (an original and its declared rerun): the last request name in pass2's rerun order
    # is not decided here; list them all, report the last one's columns (the comparison reads cols_p2*.tsv anyway)
    q, d = have[-1] if have else ("-", {})
    src_rows.append([r["k"], r["s"], r["form"], r["fr"], r["env"], r["pick"], "1" if r["pb"] else "0", r["src"], str(r["srow"]),
                     ",".join(x[0] for x in have) or "pending"] + [d.get(c, "pending" if not have else "-") for c in COLS])
    ss = [secs[(x[0], r["srow"])] for x in have if (x[0], r["srow"]) in secs]
    if ss:
        times.append([r["k"], r["s"], r["form"], r["fr"], str(max(10, int(math.ceil(3 * max(ss) / 60.0)))),
                      "3 x %d s (%s task %d)" % (max(ss), ",".join(x[0] for x in have), r["srow"])])
    else:
        qs = rq_of.get(r["src"], [])
        times.append([r["k"], r["s"], r["form"], r["fr"], str(max([ctime.get(x, 60) for x in qs] or [60])),
                      "no finished source task: the source request's #CLUSTER time (%s)" % ",".join(qs)])
os.makedirs(a.outdir, exist_ok=True)
N = a.name
with open(os.path.join(a.outdir, "rows_%s.tsv" % N), "w") as fo:
    fo.write("# n\tkernel\tseed\tform\tfront\tmanifest\tenv\tref_sta_ps\tref_edge_ps\ttables (hold_rows.py: the held-out "
             "routes of %s's picks, as routed on a21)\n" % a.table)
    for i, r in enumerate(rows, 1):
        fo.write("\t".join(map(str, (i, r["k"], r["s"], r["form"], r["fr"], "research/data/dynbuf/m/%s.sha256" % r["fr"].replace("/", "__"),
                                     r["env"], "-", "-", r["tb"]))) + "\n")
with open(os.path.join(a.outdir, "%s_src.tsv" % N), "w") as fo:
    fo.write("\t".join(("kernel", "seed", "form", "front", "env", "pick", "portb", "src_routes", "src_row", "src_requests")
                       + tuple("a21_" + c for c in COLS)) + "\n")
    fo.writelines("\t".join(x) + "\n" for x in src_rows)
with open(os.path.join(a.outdir, "row_times_%s.tsv" % N), "w") as fo:
    fo.write("# kernel\tseed\tform\tfront\tminutes\twhy (hold_rows.py: 3 x the a21 source task's run time, >= 10)\n")
    fo.writelines("\t".join(x) + "\n" for x in times)
with open(os.path.join(a.outdir, "%s_notin.txt" % N), "w") as fo:
    fo.write("# picks of %s with no row in this wave, and why\n" % a.table)
    fo.writelines(x + "\n" for x in notin)
want = {(r["fr"], r["k"]) for r in rows}
man = set()
for mf in ("research/data/dynbuf/fronts_manifest.sha256", "research/data/dynbuf/rolled/fronts_manifest.sha256"):
    for l in open(mf):
        p = l.rstrip("\n").split("  ", 1)
        if len(p) == 2:
            q = p[1][2:].split("/")
            for fr, k in want:
                if p[1].startswith("./%s/%s/" % (fr, k)):
                    man.add(l if l.endswith("\n") else l + "\n")
miss = sorted("%s/%s" % w for w in want if not any(l.split("  ", 1)[1].startswith("./%s/%s/" % w) for l in man))
if miss:
    die("no fronts_manifest lines for %s" % " ".join(miss))
open(os.path.join(a.outdir, "fronts_manifest.sha256"), "w").writelines(sorted(man, key=lambda l: l.split("  ", 1)[1]))
sys.stderr.write("hold_rows.py: %d rows of %d picks (%d pending: no a21 result yet); %d picks not in (%s); manifest %d lines\n" % (
    len(rows), len({r["k"] for r in rows}), sum(1 for x in src_rows if x[9] == "pending"), len(notin),
    os.path.join(a.outdir, "%s_notin.txt" % N), len(man)))
