#!/usr/bin/env python3
"""mk_parts.py [--board REF] [--max-h H] -- item 80's board parts (helper board80): PART<n>.plan, one route per line
(attach.sh turns each into PART<n>.txt, less any route that did not ship), and est.tsv (one row per route: the estimate
and where it came from).  Run from the repo root of a checkout with research/data/suite/board/v34c/.

Per-route board time, in seconds, from programming to the last call (board_suite.sh's time.txt):
  - kernels the board has run with THESE vector files (items 79 / 79b / 79c, nruns 64; v34c/vec reuses v32s234/vec byte for
    byte for them): the LARGEST time.txt among that kernel's PASS routes on REF (claude/board results/*item79*); a route's
    time is JTAG-bound (est_board.py's access count), so another route of the same kernel and file takes about as long;
  - the other kernels: research/data/boardtool/est_board.py's accesses per route x the largest ms per access the board
    has measured in the same band (items 79-79c: (time - 15 s) / accesses): 3.8 ms with no array words, 8.0 ms up to
    1000 array words per call (largest measured there 6.7, sumi3_mem's 10.7 at 1000 words aside), 11.4 ms above 1000;
    plus 20 s (programming and catching CPU0).
Parts: part 1 is every route of the kernels with <= 404 array words per call (the light ones: most kernels, so a broken
form or tool shows up first); the rest are packed by kernel, largest first, into parts of at most --max-h hours (default
10.5: the item's stop is 14 h, and items 79b / 79c ran 1.0-1.4x their estimates).  A kernel's routes stay together unless
the kernel alone exceeds --max-h."""
import argparse, collections, csv, os, re, subprocess, sys

ap = argparse.ArgumentParser()
ap.add_argument("--board", default="origin/claude/board"); ap.add_argument("--max-h", type=float, default=10.5)
a = ap.parse_args()
D = "research/data/suite/board/v34c"
rows = [r for r in csv.DictReader(open(D + "/ROUTES.tsv"), delimiter="\t") if r["verdict"] == "SPEC"]
est = subprocess.run([sys.executable, "research/data/boardtool/est_board.py", D + "/src", D + "/vec"], capture_output=True,
                     text=True, check=True).stdout
jt, wd = {}, {}
for l in est.splitlines():
    x = l.split()
    if len(x) == 6 and x[0] not in ("kernel", "TOTAL"):
        jt[x[0]], wd[x[0]] = int(x[4]), int(x[3])
# the board's measured times: PASS routes of items 79 / 79b / 79c
ls = subprocess.run(["git", "ls-tree", "-r", "--name-only", a.board, "results/"], capture_output=True, text=True, check=True).stdout
meas = collections.defaultdict(list)
for f in ls.splitlines():
    m = re.match(r"results/([^/]*item79[^/]*)/(?:.*/)?(\w+?)_s(\d+)/time\.txt$", f)
    if not m:
        continue
    j = subprocess.run(["git", "show", "%s:%s" % (a.board, f[:-len("time.txt")] + "judge.txt")], capture_output=True, text=True).stdout
    if not j.startswith("PASS"):
        continue
    t = subprocess.run(["git", "show", "%s:%s" % (a.board, f)], capture_output=True, text=True).stdout
    s = re.search(r": (\d+) s from programming", t)
    if s:
        meas[m.group(2)].append((int(s.group(1)), "%s/%s_s%s" % (m.group(1), m.group(2), m.group(3))))
E = {}
for r in rows:
    k = r["kernel"]
    if meas.get(k):
        t, src = max(meas[k])
        E[r["#route"]] = (t, "measured: max of %d PASS route(s), %s" % (len(meas[k]), src))
    else:
        ms = 3.8 if wd[k] == 0 else (8.0 if wd[k] <= 1000 else 11.4)
        E[r["#route"]] = (round(jt[k] * ms / 1000.0 + 20), "est: %d accesses x %.1f ms + 20 s" % (jt[k], ms))
light = [r for r in rows if wd[r["kernel"]] <= 404]
heavy = collections.defaultdict(list)
for r in rows:
    if wd[r["kernel"]] > 404:
        heavy[r["kernel"]].append(r)
parts = [sorted(light, key=lambda r: (wd[r["kernel"]], r["#route"]))]
cap = a.max_h * 3600
# first-fit decreasing over the heavy kernels (a kernel larger than the cap is split into route chunks first)
chunks = []
for k, rs in heavy.items():
    rs = sorted(rs, key=lambda r: r["#route"]); cur = []
    for r in rs:
        if cur and sum(E[x["#route"]][0] for x in cur) + E[r["#route"]][0] > cap:
            chunks.append(cur); cur = []
        cur.append(r)
    chunks.append(cur)
chunks.sort(key=lambda c: -sum(E[x["#route"]][0] for x in c))
hp = []
for c in chunks:
    s = sum(E[x["#route"]][0] for x in c)
    for p in hp:
        if sum(E[x["#route"]][0] for x in p) + s <= cap:
            p.extend(c); break
    else:
        hp.append(list(c))
parts += hp
for old in os.listdir(D):   # a plan from an earlier run with more parts must not survive
    if re.fullmatch(r"PART\d+\.plan", old):
        os.remove(os.path.join(D, old))
with open(D + "/est.tsv", "w") as f:
    f.write("#route\tkernel\tform\tarray_words_per_call\tjtag_accesses\test_s\tpart\thow\n")
    for i, p in enumerate(parts, 1):
        for r in p:
            f.write("%s\t%s\t%s\t%d\t%d\t%d\t%d\t%s\n" % (r["#route"], r["kernel"], r["form"], wd[r["kernel"]], jt[r["kernel"]],
                                                     E[r["#route"]][0], i, E[r["#route"]][1]))
for i, p in enumerate(parts, 1):
    s = sum(E[r["#route"]][0] for r in p); ks = sorted(set(r["kernel"] for r in p))
    fm = collections.Counter(r["form"] for r in p)
    with open("%s/PART%d.plan" % (D, i), "w") as f:
        f.write("# item 80 part %d: %d routes of %d kernels (%s), est %.1f h (mk_parts.py: est.tsv)\n"
                % (i, len(p), len(ks), " ".join("%s %d" % kv for kv in sorted(fm.items())), s / 3600.0))
        for r in p:
            f.write(r["#route"] + "\n")
    print("PART%d: %3d routes, %2d kernels, est %5.1f h  %s" % (i, len(p), len(ks), s / 3600.0,
                                                           " ".join(ks) if len(ks) <= 12 else "(%s ... %s)" % (ks[0], ks[-1])))
print("total: %d routes, est %.1f h" % (len(rows), sum(v[0] for v in E.values()) / 3600.0))
