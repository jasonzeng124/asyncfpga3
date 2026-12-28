#!/usr/bin/env python3
"""v26_cmp.py [OUT_DIR ...] -- suite_v26 (flow v26 on the 38 headline kernels x seeds 1-4) against v25's headline rows.

Reads OUT_DIR/T/result.txt from the first OUT_DIR that has task T (default $SHARED/../req/suite_v26/out and
.../suite_v26b/out and .../suite_v26br/out: the request was split, tasks 1-72 and 73-152, and 124 rerun; a task still running is MISSING), the C-element
return gate's lines in OUT_DIR/T/auto/log.txt and OUT_DIR/T/u4/auto/log.txt, and research/data/headline38/ours_v25.tsv
(lat_ship: v25's shipped route's GLS call sum at the measured band).  Prints one row per kernel and the header's
four predictions with their outcome so far.  Writes nothing."""
import math, os, re, sys
from collections import defaultdict

REPO = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "..", ".."))


def outdir(n):
    """The farm's out dir of request n, or, once the farm has removed it (smax_dyn's was gone by 12-10 17:55 UTC, and
    a missing dir reads as MISSING rows with no warning), the files this script reads from what the farm pushed to
    origin/claude/cluster (results/n/T/)."""
    d = os.path.join(os.environ.get("SHARED", ""), "..", "req", n, "out")
    if os.path.isdir(d):
        return d
    import subprocess, tempfile
    t = tempfile.mkdtemp(prefix="v26cmp_")
    subprocess.run(["git", "-C", REPO, "fetch", "-q", "origin", "claude/cluster"], stderr=subprocess.DEVNULL)
    # one archive per pattern: git archive fails as a whole when any pathspec matches nothing (suite_v26br has no u4/)
    for f in ("result.txt", "auto/log.txt", "u4/auto/log.txt"):
        a = subprocess.run(["git", "-C", REPO, "archive", "origin/claude/cluster", "--", "results/%s/*/%s" % (n, f)],
                           capture_output=True)
        if a.returncode == 0:
            subprocess.run(["tar", "-x", "-C", t], input=a.stdout)
    print("%s: no farm out dir, read origin/claude/cluster results/%s" % (n, n), file=sys.stderr)
    return os.path.join(t, "results", n)


# suite_v26br: suite_v26b's task 124 again (node failure, 12-10); a task is read from the first dir that has it
OUTDS = sys.argv[1:] or [outdir(n) for n in ("suite_v26", "suite_v26b", "suite_v26br")]
REQ = os.path.join(REPO, "research", "cluster", "requests", "suite_v26.sh")
X4K = {"countloop", "xorshift", "twoloops", "quadrec"}
CHANGED = {"fold64", "horner", "if_loop_1", "image_resize", "quadrec", "share_test_2", "twoloops", "varshift",
           "video_filter", "xorshift", "countloop"}


def arr(name):
    t = open(REQ).read()
    return re.search(r"^%s=\(([^)]*)\)" % name, t, re.M).group(1).split()


KS, SS = arr("KS"), [int(s) for s in arr("SS")]
v25 = defaultdict(list)
with open(os.path.join(REPO, "research", "data", "headline38", "ours_v25.tsv")) as f:
    hdr = f.readline().rstrip("\n").split("\t")
    for l in f:
        d = dict(zip(hdr, l.rstrip("\n").split("\t")))
        if d.get("lat_ship", "NA") not in ("NA", ""):
            v25[d["kernel"]].append(float(d["lat_ship"]))

# like for like: v25's own suite lines (research/tools/suite/v25_suite_rows.py, every one matched to its spec by sdf).
# lat_ship (above) is ouredge's GLS of the rebuilt spec at the measured band, a different measurement: the header's
# prediction (4) named it before this was seen (journal 12-10 13:5x), so both are printed.
v25s = defaultdict(list)
v25sdf = {}
with open(os.path.join(REPO, "research", "data", "suite_v26", "v25_suite_rows.tsv")) as f:
    h2 = f.readline().rstrip("\n").split("\t")
    for l in f:
        d = dict(zip(h2, l.rstrip("\n").split("\t")))
        v25sdf[(d["kernel"], int(d["seed"]))] = d["spec"]
        if d["sdf_match"] == "yes" and d["lat_call_sum_ns"] != "NA":
            v25s[d["kernel"]].append(float(d["lat_call_sum_ns"]))
rows = defaultdict(list)
gate = {"fresh": 0, "neg": 0, "tasks_neg_final": []}
status = defaultdict(int)
same = []
for t, (k, s) in enumerate(zip(KS, SS), 1):
    OUTD = next((d for d in OUTDS if os.path.exists(os.path.join(d, str(t), "result.txt"))), OUTDS[0])
    p = os.path.join(OUTD, str(t), "result.txt")
    line = open(p).read().strip().split("\n")[0] if os.path.exists(p) else ""
    kv = dict(re.findall(r"(\w+)=(\S+)", line))
    st = kv.get("status", "MISSING")
    clean = st == "PASS" and kv.get("draws") == "4/4" and kv.get("rule") == "clean" and kv.get("bits") == "EQUIVALENT"
    status["PASS-clean" if clean else st] += 1
    seq, ship = [], []
    for lg in (os.path.join(OUTD, str(t), "auto", "log.txt"), os.path.join(OUTD, str(t), "u4", "auto", "log.txt")):
        g1 = []
        if os.path.exists(lg):
            for gl in open(lg):
                m = re.search(r"CERET_GATE (ok|NEG)\b.*?worst_guarded=(-?\d+)", gl)
                if m:
                    g1.append((m.group(1), int(m.group(2))))
        seq += g1
        # the shipped form's own log decides "final route NEG" (lfsrfind s4: x2 shipped, its x4 builds refused 3 times)
        if ("u4" in lg) == (kv.get("form") == "x4"):
            ship = g1
    gate["fresh"] += len(seq)
    gate["neg"] += sum(1 for g in seq if g[0] == "NEG")
    if ship and ship[-1][0] == "NEG":
        gate["tasks_neg_final"].append("%s s%d (%d)" % (k, s, ship[-1][1]))
    sp = v25sdf.get((k, s))
    if clean and sp and re.search(r"^SDF=%s$" % re.escape(kv.get("sdf", "-")), open(os.path.join(REPO, sp)).read(), re.M):
        same.append("%s s%d" % (k, s))
    lat = float(kv["lat_call_sum_ns"]) if clean and "lat_call_sum_ns" in kv else None
    rows[k].append((s, st if not clean else "PASS", kv.get("form", "?"), lat, "".join("N" if g[0] == "NEG" else "." for g in seq)))

print("status over %d tasks: %s" % (len(KS), dict(status)))
print("%-20s %-4s %-14s %-6s %9s %9s %7s %9s %7s  gate" % ("kernel", "chg", "status", "forms", "v26 mean", "v25 suite", "ratio", "v25 ship", "ratio"))
ratios, ratios_u, ratios_c, x4_ok, x4_other = [], [], [], 0, 0
sr, sr_u, sr_c = [], [], []
for k in sorted(rows):
    r = rows[k]
    sts = ",".join(sorted(set(x[1] for x in r)))
    forms = "".join(x[2][-1] if x[2] != "?" else "?" for x in sorted(r))
    if k in X4K:
        x4_ok += sum(1 for x in r if x[2] == "x4")
    else:
        x4_other += sum(1 for x in r if x[2] == "x4")
    lats = [x[3] for x in r if x[3] is not None]
    m26 = sum(lats) / len(lats) if lats else None
    m25 = sum(v25[k]) / len(v25[k]) if v25.get(k) else None
    rat = m26 / m25 if (m26 and m25) else None
    ms = sum(v25s[k]) / len(v25s[k]) if v25s.get(k) else None
    rs = m26 / ms if (m26 and ms) else None
    if rat and len(lats) == 4:
        ratios.append(rat); (ratios_c if k in CHANGED else ratios_u).append(rat)
        sr.append(rs); (sr_c if k in CHANGED else sr_u).append(rs)
    print("%-20s %-4s %-14s %-6s %9s %9s %7s %9s %7s  %s" % (k, "yes" if k in CHANGED else "", sts[:14], forms,
          "%.0f" % m26 if m26 else "-", "%.0f" % ms if ms else "-", "%.3f" % rs if rs else "-",
          "%.0f" % m25 if m25 else "-", "%.3f" % rat if rat else "-", " ".join(x[4] or "-" for x in sorted(r))))
gm = lambda v: math.exp(sum(math.log(x) for x in v) / len(v)) if v else float("nan")
print()
print("(1) PASS 4/4 rule-clean EQUIVALENT: %d / %d (predicted >= 148)" % (status["PASS-clean"], len(KS)))
print("(2) x4 on the 4 v25 x4 kernels: %d / 16 (predicted >= 14); x4 elsewhere: %d (predicted <= 2)" % (x4_ok, x4_other))
print("(3) gate: %d fresh builds, %d refused (%.0f %%; predicted 5-35 %%); final route NEG on %d task(s) %s (predicted <= 3)"
      % (gate["fresh"], gate["neg"], 100.0 * gate["neg"] / max(gate["fresh"], 1), len(gate["tasks_neg_final"]),
         gate["tasks_neg_final"]))
print("routes byte-identical to v25's (same sdf): %d of %d PASS tasks" % (len(same), status["PASS-clean"]))
rng = lambda v: "%.3f-%.3f" % (min(v), max(v)) if v else "-"
print("(4') like for like, v26 / v25 suite line: geomean %.3f over %d; unchanged %.3f over %d, range %s; changed %.3f over %d, range %s"
      % (gm(sr), len(sr), gm(sr_u), len(sr_u), rng(sr_u), gm(sr_c), len(sr_c), rng(sr_c)))
print("(4) call sum v26 / v25 per kernel (complete kernels only): geomean %.3f over %d (predicted 0.97-1.02); unchanged "
      "netlists %.3f over %d, range %s (predicted each 0.94-1.06); changed %.3f over %d, range %s (predicted each 0.92-1.05)"
      % (gm(ratios), len(ratios), gm(ratios_u), len(ratios_u),
         "%.3f-%.3f" % (min(ratios_u), max(ratios_u)) if ratios_u else "-", gm(ratios_c), len(ratios_c),
         "%.3f-%.3f" % (min(ratios_c), max(ratios_c)) if ratios_c else "-"))
