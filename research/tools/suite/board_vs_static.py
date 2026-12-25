#!/usr/bin/env python3
"""board_vs_static.py ROUTES.tsv VECDIR BOARDDIR... [--out TSV] [--cluster REF] -- board against the static model per shipped
route (PROGRAM 5 item 9: "board vs static per shipped route"; helper board80, BOARD-QUEUE item 80), as helper boardcmp
computed research/data/boardcmp/model_error.tsv for flow v32 (research/data/boardcmp/REPORT.md section 2).

ROUTES.tsv   research/data/suite/board/v34c/ROUTES.tsv (research/tools/suite/mk_v34_specs.py): route -> the farm task that
             judged it (results/REQ/TASK on claude/cluster: result.txt's kwin_smax_ps / kwin_meas_ps = the table's columns,
             kwin_smax.tsv / kwin_meas.tsv per batch, benchres_v1.txt's (else benchres_smax.txt's) per-batch operands,
             task.txt's BUILD, else the commit in results/REQ/status.txt).
VECDIR       the vector files the board ran (BQ_VEC_DIR: research/data/suite/board/v34c/vec).
BOARDDIR     the board's BQ_OUT (one K_sS/ per route: board.log, judge.txt, time.txt), e.g. a claude/board results/.../kernels;
             several (one per part): a route is read from the first that has its board.log.
Per route, only the calls whose INPUTS are the same on both sides count (the board's random file starts with the kernel's
own vectors, the GLS ran suite_one.sh's file at the route's BUILD; a memory call counts only when its arrays are identical
too, and the board's BENCHRES op0 / op1 must be the GLS run's): for those n calls,
  board bench        sum of the board's latmin x 12 ns (FCLK0 83.33 MHz: 12 ns a bench cycle; latmin over the board's runs)
  silicon k-only     board bench - (GLS bench at meas - GLS kernel window at meas), per call: the bench's share taken from the
                     GLS at the measured band, where its bench clock is the board's 12 ns (boardcmp's estimate; bound
                     +-12 ns per call)
  r_konly_meas       silicon k-only / the GLS kernel window at the measured band (the model error, "typical silicon")
  r_konly_smax       silicon k-only / the GLS kernel window at SLOW_MAX (the table's headline column: must be <= 1)
  r_bench_meas       board bench / GLS bench at meas (like for like, bench included)
  slower_than_smax   calls whose silicon k-only estimate exceeds their SLOW_MAX window by more than the 12 ns bound
Also per route: the verdict (judge.txt line 1), board calls, the board's mean latmin x 12 ns per call over ALL its calls, and
the table's kwin_smax_ps / kwin_meas_ps per GLS call (their call sets differ: not a ratio). Prints one line per route and
a summary (geomean and range over routes with n >= 1); --out writes the TSV.  A route with no board directory is "no board
result"; one whose calls share no input with the GLS is "no common call" (its silicon time is still in the per-call column)."""
import argparse, math, os, re, subprocess, sys

ap = argparse.ArgumentParser()
ap.add_argument("routes"); ap.add_argument("vecdir"); ap.add_argument("boarddir", nargs="+")
ap.add_argument("--out", default=None); ap.add_argument("--cluster", default="origin/claude/cluster")
a = ap.parse_args()
R = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../.."))


class Cat:
    def __init__(self):
        self.p = subprocess.Popen(["git", "-C", R, "cat-file", "--batch"], stdin=subprocess.PIPE, stdout=subprocess.PIPE)

    def show(self, ref, path):
        self.p.stdin.write(("%s:%s\n" % (ref, path)).encode()); self.p.stdin.flush()
        h = self.p.stdout.readline().decode().split()
        if len(h) < 3 or h[1] == "missing":
            return None
        b = self.p.stdout.read(int(h[2])); self.p.stdout.read(1)
        return b.decode(errors="replace")


cat = Cat()


def calls_of(text):
    """a vector file -> [tokens of each call's inputs]: v2 files ('// benchvec') split at '// call' lines, else one line per call"""
    if text is None:
        return None
    L = text.splitlines()
    if L and L[0].startswith("// benchvec"):
        out, cur = [], None
        for l in L:
            if l.startswith("// call"):
                cur = []; out.append(cur)
            elif cur is not None and l.strip() and not l.startswith("//"):
                cur.extend(l.split())
        return [tuple(c) for c in out]
    return [tuple(l.split()[:2]) for l in L if l.strip() and not l.startswith("//")]


def benchres(text):
    out = {}
    for l in (text or "").splitlines():
        if l.startswith("BENCHRES"):
            g = dict(re.findall(r"(\w+)=(\S+)", l))
            if "batch" in g:
                out[int(g["batch"])] = g
    return out


def kwtsv(text):
    out = {}
    for l in (text or "").splitlines():
        if l.startswith("#") or not l.strip():
            continue
        x = l.split("\t")
        if len(x) >= 8:
            out[int(x[0])] = (int(x[3]), int(x[6]))   # (kernel window of run 1, ps; latmin x fclk, ns)
    return out


CASE = re.search(r"^case \$K in$.*?^esac$", open(os.path.join(R, "research/tools/suite/suite_one.sh")).read(), re.S | re.M).group(0)


def gls_vec(k):
    o = subprocess.run(["bash", "-c", 'K=$1; R=$2; V=""; OR=""; PV=""\n' + CASE + '\necho "$V"', "x", k, R],
                       capture_output=True, text=True).stdout.strip()
    return o


H = ["route", "form", "source", "verdict", "n_board", "n_common", "board_mean_call_ns", "kwin_smax_per_gls_call_ns",
     "kwin_meas_per_gls_call_ns", "board_bench_ns", "gls_bench_meas_ns", "gls_kwin_meas_ns", "si_konly_ns", "gls_kwin_smax_ns",
     "r_konly_meas", "r_konly_meas_lo", "r_konly_meas_hi", "r_konly_smax", "r_bench_meas", "slower_than_smax", "note"]
rows = []
for l in open(a.routes):
    if l.startswith("#") or not l.strip():
        continue
    f = l.rstrip("\n").split("\t")
    route, K, S, F, src, verdict = f[0], f[1], f[2], f[3], f[4], f[13]
    if verdict != "SPEC":
        continue
    row = dict(route=route, form=F, source=src)
    bd = next((os.path.join(b, route) for b in a.boarddir if os.path.exists(os.path.join(b, route, "board.log"))),
              os.path.join(a.boarddir[0], route))
    if not os.path.exists(os.path.join(bd, "board.log")):
        row.update(verdict="no board result"); rows.append(row); continue
    j = open(os.path.join(bd, "judge.txt")).read().strip().splitlines() if os.path.exists(os.path.join(bd, "judge.txt")) else ["NA"]
    row["verdict"] = (j[0] if j else "NA")[:60]
    bb = {i: g for i, g in benchres(open(os.path.join(bd, "board.log"), errors="replace").read()).items() if g.get("completed", "0") != "0"}
    row["n_board"] = str(len(bb))
    if bb:
        row["board_mean_call_ns"] = "%.1f" % (sum(int(g["latmin"]) * 12 for g in bb.values()) / len(bb))
    T = "results/" + src
    res = cat.show(a.cluster, T + "/result.txt") or ""
    d = dict(re.findall(r"(?:^| )([a-z_0-9]+)=([^ ]*)", res.splitlines()[0] if res else ""))
    mm, ss = kwtsv(cat.show(a.cluster, T + "/kwin_meas.tsv")), kwtsv(cat.show(a.cluster, T + "/kwin_smax.tsv"))
    if mm and d.get("kwin_meas_ps", "NA").isdigit():
        row["kwin_meas_per_gls_call_ns"] = "%.1f" % (int(d["kwin_meas_ps"]) / 1000 / len(mm))
    if ss and d.get("kwin_smax_ps", "NA").isdigit():
        row["kwin_smax_per_gls_call_ns"] = "%.1f" % (int(d["kwin_smax_ps"]) / 1000 / len(ss))
    gb = benchres(cat.show(a.cluster, T + "/benchres_v1.txt") or cat.show(a.cluster, T + "/benchres_smax.txt"))
    task = cat.show(a.cluster, T + "/task.txt") or ""
    m = re.search(r"flow v34 refresh at ([0-9a-f]+);", task)
    if not m:   # another request kind (e.g. kwin_ship): the commit its status.txt names
        m = re.search(r"^commit\s+([0-9a-f]{40})", cat.show(a.cluster, "results/%s/status.txt" % src.split("/")[0]) or "", re.M)
    V = gls_vec(K)
    gv = calls_of(cat.show(m.group(1), V)) if m and V else None
    bv = calls_of(open(os.path.join(a.vecdir, K + ".hex")).read()) if os.path.exists(os.path.join(a.vecdir, K + ".hex")) else None
    notes = []
    if gv is None or bv is None:
        notes.append("no vector file (GLS %s, board %s)" % (V if gv is not None else "missing", "ok" if bv is not None else "missing"))
    com = []
    for i in sorted(bb):
        if i not in mm or i not in ss or gv is None or bv is None or i >= len(gv) or i >= len(bv) or gv[i] != bv[i]:
            continue
        if i in gb and (gb[i].get("op0"), gb[i].get("op1")) != (bb[i].get("op0"), bb[i].get("op1")):
            notes.append("call %d: same file inputs, other op0/op1 (skipped)" % i); continue
        com.append(i)
    row["n_common"] = str(len(com))
    if not com:
        row["note"] = "; ".join(notes + ["no common call"]); rows.append(row); continue
    n = len(com)
    bs = sum(int(bb[i]["latmin"]) * 12 for i in com); gm = sum(mm[i][1] for i in com); gk = sum(mm[i][0] for i in com) / 1000.0
    gsk = sum(ss[i][0] for i in com) / 1000.0
    si = bs - (gm - gk)
    slow = sum(1 for i in com if int(bb[i]["latmin"]) * 12 - (mm[i][1] - mm[i][0] / 1000.0) > ss[i][0] / 1000.0 + 12)
    row.update(board_bench_ns=str(bs), gls_bench_meas_ns=str(gm), gls_kwin_meas_ns="%.3f" % gk, si_konly_ns="%.3f" % si,
               gls_kwin_smax_ns="%.3f" % gsk, r_konly_meas="%.4f" % (si / gk), r_konly_meas_lo="%.4f" % ((si - 12 * n) / gk),
               r_konly_meas_hi="%.4f" % ((si + 12 * n) / gk), r_konly_smax="%.4f" % (si / gsk), r_bench_meas="%.4f" % (bs / gm),
               slower_than_smax="%d/%d" % (slow, n), note="; ".join(notes) or "-")
    rows.append(row)
if a.out:
    with open(a.out, "w") as fo:
        fo.write("\t".join(H) + "\n")
        for r in rows:
            fo.write("\t".join(r.get(h, "NA") for h in H) + "\n")
for r in rows:
    print("%-24s %-4s %-26s n %s/%s  k-only/meas %s [%s-%s]  k-only/SLOW_MAX %s  bench/meas %s  slower-than-SLOW_MAX %s  %s"
          % (r["route"], r["form"], r.get("verdict", "NA")[:26], r.get("n_common", "-"), r.get("n_board", "-"), r.get("r_konly_meas", "NA"),
             r.get("r_konly_meas_lo", "NA"), r.get("r_konly_meas_hi", "NA"), r.get("r_konly_smax", "NA"), r.get("r_bench_meas", "NA"),
             r.get("slower_than_smax", "NA"), r.get("note", "")))


def gsum(key):
    v = [float(r[key]) for r in rows if r.get(key) not in (None, "NA")]
    if not v:
        return "none"
    return "%.3f (%d routes, range %.3f-%.3f)" % (math.exp(sum(math.log(x) for x in v) / len(v)), len(v), min(v), max(v))


nb = sum(1 for r in rows if r.get("verdict") != "no board result")
print("board_vs_static: %d routes, %d with a board result, %d with common calls; k-only / meas %s; k-only / SLOW_MAX %s; "
      "bench / meas %s; routes with a call slower than SLOW_MAX: %d"
      % (len(rows), nb, sum(1 for r in rows if r.get("n_common", "0") not in ("0", None)), gsum("r_konly_meas"), gsum("r_konly_smax"),
         gsum("r_bench_meas"), sum(1 for r in rows if r.get("slower_than_smax", "0/0").split("/")[0] not in ("0", "NA"))))
