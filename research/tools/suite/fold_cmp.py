#!/usr/bin/env python3
"""fold_cmp.py -- fold_v28a (flow v28 candidate: v27 + whatif's split fold + search on a folded stride-S graph) against
suite_v27, same task numbers (research/cluster/requests/fold_v28a.sh).  Reads both requests' result.txt and auto/log.txt
(+ u4/auto/log.txt) from origin/claude/cluster (git archive, one pattern at a time).  Prints one row per task, the
kernel means, and fold_v28a.sh's five predictions with their outcome.  Writes nothing."""
import math, os, re, subprocess, sys, tempfile
from collections import defaultdict

REPO = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "..", ".."))
REQ = os.path.join(REPO, "research", "cluster", "requests", "fold_v28a.sh")


def arr(name, path):
    return re.search(r"^%s=\(([^)]*)\)" % name, open(path).read(), re.M).group(1).split()


def fetch(n):
    t = tempfile.mkdtemp(prefix="foldcmp_")
    subprocess.run(["git", "-C", REPO, "fetch", "-q", "origin", "claude/cluster"], stderr=subprocess.DEVNULL)
    for f in ("result.txt", "auto/log.txt", "u4/auto/log.txt"):
        a = subprocess.run(["git", "-C", REPO, "archive", "origin/claude/cluster", "--", "results/%s/*/%s" % (n, f)],
                           capture_output=True)
        if a.returncode == 0:
            subprocess.run(["tar", "-x", "-C", t], input=a.stdout)
    return os.path.join(t, "results", n)


def row(d, t):
    p = os.path.join(d, str(t), "result.txt")
    if not os.path.exists(p):
        return None
    kv = dict(re.findall(r"(\w+)=(\S+)", open(p).read().split("\n")[0]))
    folds, picks = [], []
    for sub in ("auto", os.path.join("u4", "auto")):
        lg = os.path.join(d, str(t), sub, "log.txt")
        if not os.path.exists(lg):
            continue
        for ln in open(lg):
            m = re.search(r"^search: fold: stride (\d+) -> 1; P (\d+) ps per iteration, folded period (\d+) ps;.*dropped (\d+)", ln)
            if m:
                folds.append(("u4" if "u4" in sub else "x2", int(m.group(1)), int(m.group(2)), int(m.group(3)), int(m.group(4))))
            elif ln.startswith("search: ") and "Error" in ln and "fold" not in ln:
                folds.append(("u4" if "u4" in sub else "x2", 0, 0, 0, -1))        # the fold raised: fell back
            m = re.search(r"^search on \S+: .*chosen: (.*?) -> ", ln)
            if m and m.group(1).strip() != "-":
                picks.append(("u4" if "u4" in sub else "x2", m.group(1).strip()))
    return kv, folds, picks


def clean(kv):
    return kv.get("status") == "PASS" and kv.get("draws") == "4/4" and kv.get("rule") == "clean" and kv.get("bits") == "EQUIVALENT"


spec = re.search(r"#CLUSTER array=(\S+)", open(REQ).read()).group(1)
tasks = []
for part in spec.split(","):
    a, _, b = part.partition("-")
    tasks += list(range(int(a), int(b or a) + 1))
KS, SS = arr("KS", REQ), arr("SS", REQ)
F, V = fetch("fold_v28a"), fetch("suite_v27")
n_clean = n_missing = 0
p2_ok, p2_bad, p3_bad, p4_bad, shipped = [], [], [], [], []
lat = defaultdict(lambda: ([], []))
print("%-14s %s %-7s %-9s %-9s %-7s %s" % ("kernel", "s", "form", "fold lat", "v27 lat", "ratio", "folds / picks / route"))
for t in tasks:
    k, s = KS[t - 1], SS[t - 1]
    a, b = row(F, t), row(V, t)
    if a is None or b is None:
        n_missing += 1
        print("%-14s %s MISSING (%s)" % (k, s, "fold" if a is None else "v27"))
        continue
    (kf, folds, picks), (kv, _, _) = a, b
    n_clean += clean(kf)
    la, lb = float(kf.get("lat_call_sum_ns", "nan")), float(kv.get("lat_call_sum_ns", "nan"))
    lat[k][0].append(la); lat[k][1].append(lb)
    same = kf.get("sdf") == kv.get("sdf")
    if not folds:
        (p2_ok if same and la == lb else p2_bad).append("%s s%s" % (k, s))
    for form, S, P, fp, dr in folds:
        if dr < 0 or dr > 0 or (abs(fp - P) > 0.01 * P and not (k == "branchloop" and fp <= 1.16 * P)):
            p3_bad.append("%s s%s %s (S %d, P %d, folded %d, dropped %d)" % (k, s, form, S, P, fp, dr))
    if int(kf.get("P", 0)) > int(kv.get("P", 0)) and kf.get("form") == kv.get("form"):
        p4_bad.append("%s s%s P %s vs %s" % (k, s, kf.get("P"), kv.get("P")))
    if not same:
        shipped.append("%s s%s" % (k, s))
    print("%-14s %s %-7s %-9.0f %-9.0f %-7.3f %s / %s / %s" % (
        k, s, kf.get("form", "?"), la, lb, la / lb,
        " ".join("%s:S%d %d/%d d%d" % f for f in folds) or "stride 1", len(picks), "SAME" if same else "NEW sdf"))
print()
print("kernel means (lat_call_sum_ns, fold / v27):")
worst = []
for k in sorted(lat):
    a, b = lat[k]
    if len(a) == 4:
        r = (sum(a) / 4) / (sum(b) / 4)
        worst.append((r, k))
        print("  %-14s %8.0f %8.0f %.3f" % (k, sum(a) / 4, sum(b) / 4, r))
print()
print("(1) PASS 4/4 rule-clean EQUIVALENT: %d / %d (%d missing) (predicted 28 / 28)" % (n_clean, len(tasks), n_missing))
print("(2) stride-1 tasks identical to suite_v27: %d, not: %s" % (len(p2_ok), p2_bad or "none"))
print("(3) folds off (fallback, dropped arcs, or > 1 %% from P; branchloop <= +16 %% allowed): %s" % (p3_bad or "none"))
print("(4) shipped P above suite_v27's (same form): %s; searched routes shipped (new sdf): %d %s" %
      (p4_bad or "none", len(shipped), shipped))
mm = [r for r, k in worst if k == "memsum"]
print("(5) memsum mean %s (predicted <= 0.95); kernels above +2 %%: %s" %
      ("%.3f" % mm[0] if mm else "-", [("%s %.3f" % (k, r)) for r, k in worst if r > 1.02] or "none"))
