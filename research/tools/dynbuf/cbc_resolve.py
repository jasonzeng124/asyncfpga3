#!/usr/bin/env python3
"""cbc_resolve.py ARMS_ALL MILP_OUT SCOPE OUT_TSV [--picks TABLE] [--top N] -- the task table of a CBC re-solve at a
longer time limit (audit T272 A4-6d: dynbuf_milp ran CBC with Dynamatic's 300 CPU s per MILP; 752 of the 1619 ok MILP
arms have at least one MILP stopped on that limit, so their placements are incumbents, not optima). The same body as
dynbuf_milp (mkbody.sh, a longer MILP_TIMEOUT, its own milp_out dir: the 300 s arms are never overwritten).

Which arms (only 'ok' MILP arms of ARMS_ALL with a time-limited MILP, cbc column ...T<n>, are ever chosen; an arm whose
MILPs all reached optimality would return the same objective):
  default    every time-limited arm of the kernel/fronts that have NO ok arm solved to optimality (every MILP 'O'),
             plus the --top N (10) time-limited arms of the other kernel/fronts with the largest |gap| CBC reported to its
             own bound (the 'Gap:' line of the arm's CBC logs in MILP_OUT/<kf>/<arm>.tar.gz; max over its MILPs)
  --picks T  pick.py table T (any row=pick whose pick is front_milp/<front>__<arm>): every time-limited arm of each
             picked kernel/front, both algorithms (a longer solve can move which arm is best, not only the picked one)
OUT_TSV: dynbuf_milp's task columns (n kf kernel form front fixroot algo cps), ONE CP per task (cores=1: front_milp.sh,
CBC and the estimator are single-threaded), sorted by the arm's worst case, longest first: n_T x TIMEOUT + the rest of
its 300 s run (milp_wall_s - 300 x n_T, then wall_s - milp_wall_s). stdout: arms, time-limited MILPs, worst-case CPU h.
--timeout S (3600) only sizes that worst case; the request's MILP_TIMEOUT sets the limit."""
import argparse, os, re, sys, tarfile

ap = argparse.ArgumentParser()
ap.add_argument("arms_all"); ap.add_argument("milp_out"); ap.add_argument("scope"); ap.add_argument("out_tsv")
ap.add_argument("--picks"); ap.add_argument("--top", type=int, default=10); ap.add_argument("--timeout", type=float, default=3600)
A = ap.parse_args()


def tsv(path):
    L = [l.rstrip("\n").split("\t") for l in open(path) if l.strip()]
    h = L[0]; h[0] = h[0].lstrip("# ")
    return [dict(zip(h, r)) for r in L[1:] if not r[0].startswith("#")]


def ncode(cbc, c):
    return sum(int(x) for x in re.findall(c + r"(\d+)", cbc))


scope = {r["kf"]: r for r in tsv(A.scope)}
arms = {}
for r in tsv(A.arms_all):
    if r["status"] != "ok" or r["algo"] in ("on-merges", "-"):
        continue
    arms[("%s@%s" % (r["kernel"], r["front"]), r["arm"])] = r
tl = {a: r for a, r in arms.items() if ncode(r["cbc"], "T") > 0}


def gap(kf, arm):
    p = os.path.join(A.milp_out, kf, arm + ".tar.gz")
    g = []
    with tarfile.open(p) as t:
        for m in t.getmembers():
            if "cbc_output" in m.name and m.name.endswith(".log"):
                s = t.extractfile(m).read().decode(errors="replace")
                if re.search(r"Result - Stopped on time", s):
                    x = re.search(r"Gap:\s+(\S+)", s)
                    g.append(abs(float(x.group(1))) if x else float("inf"))
    if not g:
        sys.exit("cbc_resolve: %s says T but %s has no time-limited CBC log" % (arm, p))
    return max(g)


if A.picks:
    kfs = set()
    for r in tsv(A.picks):
        if r.get("row", "pick") != "pick":
            continue
        m = re.match(r"front_milp/(.+)__(fpga20|fpl22)_\S+$", r["pick"])
        if m:
            kfs.add("%s@%s" % (r["kernel"], m.group(1)))
    sel = sorted(a for a in tl if a[0] in kfs)
    why = "every time-limited ok arm of the %d kernel/fronts picked in %s" % (len(kfs), A.picks)
else:
    allopt = {}
    for (kf, arm), r in arms.items():
        allopt[kf] = allopt.get(kf, False) or ncode(r["cbc"], "T") == 0 and ncode(r["cbc"], "O") > 0
    noopt = sorted(kf for kf, v in allopt.items() if not v)
    rest = sorted(((gap(*a), a) for a in tl if a[0] not in noopt), key=lambda x: (-x[0], x[1]))
    sel = sorted(a for a in tl if a[0] in noopt) + [a for _, a in rest[:A.top]]
    why = ("every time-limited ok arm of the %d kernel/fronts with no ok arm solved to optimality (%s) + the %d "
           "time-limited arms of the others with the largest |gap| to CBC's bound (%s)"
           % (len(noopt), " ".join(noopt), min(A.top, len(rest)), " ".join("%s/%s %.2f" % (a[0], a[1], g) for g, a in rest[:A.top])))
missing = sorted(set(a[0] for a in sel) - set(scope))
if missing:
    sys.exit("cbc_resolve: kernel/fronts not in %s: %s" % (A.scope, " ".join(missing)))
rows = []
for kf, arm in sel:
    r = arms[(kf, arm)]; s = scope[kf]
    nT = ncode(r["cbc"], "T"); mw = float(r["milp_wall_s"]); w = float(r["wall_s"])
    wc = nT * A.timeout + max(0.0, mw - 300 * nT) + max(0.0, w - mw)
    fx = s["fixroot"]
    if "/helpers/dynbuf2/fixhist/" in fx:   # as mk_milp_tasks.py: the staged copy
        fx = "SHARED:milp_in/fixhist/" + kf
    rows.append((-wc, kf, arm, s["kernel"], s["form"], s["front"], fx, r["algo"], r["CP"], nT))
rows.sort()
with open(A.out_tsv, "w") as fo:
    fo.write("# n\tkf\tkernel\tform\tfront\tfixroot\talgo\tcps (cbc_resolve.py: %s; ONE CP per task, longest worst case "
             "first)\n" % why)
    for i, r in enumerate(rows, 1):
        fo.write("\t".join(map(str, (i, r[1], r[3], r[4], r[5], r[6], r[7], r[8]))) + "\n")
nT = sum(r[9] for r in rows)
print("%d arms (tasks), %d time-limited MILPs, worst case %.1f CPU h at %g s, longest task %.0f s"
      % (len(rows), nT, -sum(r[0] for r in rows) / 3600, A.timeout, -rows[0][0] if rows else 0))
