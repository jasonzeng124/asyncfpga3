#!/usr/bin/env python3
"""v27_cmp.py [V27_OUT_DIR] -- suite_v27 (flow v27: bd_c2n_split as the link C-element) against suite_v26, like for like.

Both are the same 152 tasks (38 headline kernels x seeds 1-4, the same lists, env and step); only the code differs.  Reads
T/result.txt and the C-element return gate's lines in T/auto/log.txt and T/u4/auto/log.txt from each request's farm out
dir, or, once the farm has removed it, from origin/claude/cluster results/NAME/T (v26_cmp.outdir).  v26 = suite_v26
(tasks 1-72), suite_v26b (73-152), suite_v26br (124 again).  Prints one row per kernel and suite_v27.sh's five
predictions with their outcome so far (a task still running is MISSING).  Writes nothing."""
import math, os, re, statistics, sys
from collections import defaultdict

REPO = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "..", ".."))
X4K = {"countloop", "xorshift", "twoloops", "quadrec"}


def outdir(n):
    """The farm's out dir of request n, else what the farm pushed to origin/claude/cluster (results/n/T/), as v26_cmp.py."""
    d = os.path.join(os.environ.get("SHARED", ""), "..", "req", n, "out")
    if os.path.isdir(d):
        return d
    import subprocess, tempfile
    t = tempfile.mkdtemp(prefix="v27cmp_")
    subprocess.run(["git", "-C", REPO, "fetch", "-q", "origin", "claude/cluster"], stderr=subprocess.DEVNULL)
    for f in ("result.txt", "auto/log.txt", "u4/auto/log.txt"):     # one archive per pattern (v26_cmp.py's fix)
        a = subprocess.run(["git", "-C", REPO, "archive", "origin/claude/cluster", "--", "results/%s/*/%s" % (n, f)],
                           capture_output=True)
        if a.returncode == 0:
            subprocess.run(["tar", "-x", "-C", t], input=a.stdout)
    print("%s: no farm out dir, read origin/claude/cluster results/%s" % (n, n), file=sys.stderr)
    return os.path.join(t, "results", n)


def arr(name):
    t = open(os.path.join(REPO, "research", "cluster", "requests", "suite_v27.sh")).read()
    return re.search(r"^%s=\(([^)]*)\)" % name, t, re.M).group(1).split()


KS, SS = arr("KS"), [int(x) for x in arr("SS")]

V27 = sys.argv[1:2] or [outdir("suite_v27")]
V26 = [outdir(n) for n in ("suite_v26", "suite_v26b", "suite_v26br")]


def task(dirs, t):
    """-> (result dict, [(gate verdict, guarded) ...] over every build, the shipped form's own gate list)"""
    d = next((x for x in dirs if os.path.exists(os.path.join(x, str(t), "result.txt"))), None)
    if d is None:
        return {"status": "MISSING"}, [], []
    line = open(os.path.join(d, str(t), "result.txt")).read().strip().split("\n")[0]
    kv = dict(re.findall(r"(\w+)=(\S+)", line))
    seq, ship = [], []
    for sub in ("auto", os.path.join("u4", "auto")):
        lg = os.path.join(d, str(t), sub, "log.txt")
        g1 = []
        if os.path.exists(lg):
            for gl in open(lg):
                m = re.search(r"CERET_GATE (ok|NEG)\b.*?worst_guarded=(-?\d+)", gl)
                if m:
                    g1.append((m.group(1), int(m.group(2))))
        seq += g1
        if ("u4" in sub) == (kv.get("form") == "x4"):
            ship = g1
    return kv, seq, ship


def clean(kv):
    return kv.get("status") == "PASS" and kv.get("draws") == "4/4" and kv.get("rule") == "clean" \
        and kv.get("bits") == "EQUIVALENT"


st = defaultdict(int)
lat = {27: defaultdict(list), 26: defaultdict(list)}
gate = {27: [0, 0, []], 26: [0, 0, []]}
luts, x4_ok, x4_other, rows = [], 0, 0, defaultdict(list)
for t, (k, s) in enumerate(zip(KS, SS), 1):
    per = {}
    for v, dirs in ((27, V27), (26, V26)):
        kv, seq, ship = task(dirs, t)
        per[v] = kv
        gate[v][0] += len(seq)
        gate[v][1] += sum(1 for g in seq if g[0] == "NEG")
        if ship and ship[-1][0] == "NEG":
            gate[v][2].append("%s s%d (%d)" % (k, s, ship[-1][1]))
        if clean(kv) and "lat_call_sum_ns" in kv:
            lat[v][k].append(float(kv["lat_call_sum_ns"]))
        if v == 27:
            rows[k].append((s, "".join("N" if g[0] == "NEG" else "." for g in seq) or "-"))
    a, b = per[27], per[26]
    st["PASS-clean" if clean(a) else a.get("status", "MISSING")] += 1
    if clean(a):
        if k in X4K:
            x4_ok += a.get("form") == "x4"
        else:
            x4_other += a.get("form") == "x4"
    if clean(a) and clean(b) and a.get("luts", "").isdigit() and b.get("luts", "").isdigit():
        luts.append(int(a["luts"]) / int(b["luts"]))

gm = lambda v: math.exp(sum(math.log(x) for x in v) / len(v)) if v else float("nan")
print("status over %d tasks: %s" % (len(KS), dict(st)))
print("%-20s %9s %9s %7s  v27 gate (per seed)" % ("kernel", "v27 mean", "v26 mean", "ratio"))
ratios = []
for k in sorted(rows):
    a, b = lat[27][k], lat[26][k]
    r = (sum(a) / len(a)) / (sum(b) / len(b)) if len(a) == 4 and len(b) == 4 else None
    if r:
        ratios.append((r, k))
    print("%-20s %9s %9s %7s  %s" % (k, "%.0f" % (sum(a) / len(a)) if a else "-", "%.0f" % (sum(b) / len(b)) if b else "-",
                                     "%.3f" % r if r else "-", " ".join(x[1] for x in sorted(rows[k]))))
print()
print("(1) PASS 4/4 rule-clean EQUIVALENT: %d / %d (predicted >= 148)" % (st["PASS-clean"], len(KS)))
print("(2) x4 on the 4 x4 kernels: %d / 16 (predicted >= 14); x4 elsewhere: %d (predicted <= 2)" % (x4_ok, x4_other))
for v in (27, 26):
    f, n, fin = gate[v]
    print("(3) v%d gate: %d fresh builds, %d refused (%.1f %%); final route NEG on %d task(s) %s" %
          (v, f, n, 100.0 * n / max(f, 1), len(fin), fin))
print("    predicted for v27: refusals <= 5 %, final NEG <= 1 task")
rv = [r for r, _ in ratios]
print("(4) like for like v27 / v26 (complete kernels): geomean %.3f over %d (predicted 0.98-1.02); range %s; outside "
      "+-6 %%: %s" % (gm(rv), len(rv), "%.3f (%s) .. %.3f (%s)" % (min(ratios)[0], min(ratios)[1], max(ratios)[0],
      max(ratios)[1]) if ratios else "-", [("%s %.3f" % (k, r)) for r, k in ratios if abs(r - 1) > 0.06] or "none"))
print("(5) luts v27 / v26 same task: median %s over %d (predicted +1 .. +3 %%)" %
      ("%+.1f %%" % (100 * (statistics.median(luts) - 1)) if luts else "-", len(luts)))
