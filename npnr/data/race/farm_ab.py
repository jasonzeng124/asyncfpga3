"""ab.py: np_np_race_er_v20c (race check every round, flow v20) against suite13t_s5a_v19u_1..4, task by task.
Run from the repo after git fetch origin claude/cluster."""
import re, subprocess, statistics, collections, math
REF = "origin/claude/cluster"
KS = "brhash countloop fold64 horner iterative_sqrt lfsrfind nest3 nested quadrec twoloops varshift xorshift".split()
def show(p):
    r = subprocess.run(["git", "show", "%s:%s" % (REF, p)], capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else None
def res(d):
    t = show(d + "/result.txt")
    if not t: return None
    f = t.split()
    kv = dict(x.split("=", 1) for x in f if "=" in x)
    return kv
def rounds(d):
    names = subprocess.run(["git", "ls-tree", "--name-only", REF, d + "/auto/"], capture_output=True, text=True).stdout.split()
    out = []
    for n in names:
        if re.search(r"/sizer_\d+\.txt$", n):
            rs = [ln for ln in show(n).splitlines() if re.match(r"round \d+ (short|clean)", ln)]
            sec = sum(float(re.search(r"seconds ([\d.]+)", ln).group(1)) for ln in rs)
            out.append((n.rsplit("/", 1)[1], len(rs), sec, [re.sub(r" seconds [\d.]+", "", x) for x in rs[:2]]))
    return out
def phase(d, k):
    t = show(d + "/phases.txt") or ""
    m = re.search(r"^%s\s+(\d+)" % re.escape(k), t, re.M)
    return int(m.group(1)) if m else None
rows = []
tot = collections.Counter()
lat = collections.defaultdict(list)
for t in range(1, 49):
    K, S = KS[(t - 1) % 12], (t - 1) // 12 + 1
    A, B = "results/suite13t_s5a_v19u_%d/%d" % (S, KS.index(K) + 1), "results/np_np_race_er_v20c/%d" % t
    rb = res(B)
    if rb is None:
        continue
    ra = res(A) or {}
    xa, xb = rounds(A), rounds(B)
    pair = bool(xa) and bool(xb) and xa[0][0] == xb[0][0] and xa[0][3] == xb[0][3]   # sizer_0 only: later runs start from what it left
    na, nb = sum(x[1] for x in xa), sum(x[1] for x in xb)
    sa, sb = sum(x[2] for x in xa), sum(x[2] for x in xb)
    wa, wb = phase(A, "total"), phase(B, "total")
    rua, rub = phase(A, "rule"), phase(B, "rule")
    la, lb = ra.get("lat_call_sum_ns"), rb.get("lat_call_sum_ns")
    if la and lb:
        lat[K].append(float(lb) / float(la))
    print("%2d %-15s s%d %-7s/%-7s rule=%s/%s P %s/%s lat %s/%s rounds %d/%d sizer %5.0f/%5.0f s rule %s/%s wall %s/%s pair12 %s" % (
        t, K, S, ra.get("status", "?")[:7], rb.get("status", "?")[:7], ra.get("rule"), rb.get("rule"), ra.get("P"), rb.get("P"), la, lb,
        na, nb, sa, sb, rua, rub, wa, wb, "ok" if pair else "DIFF"))
    if ra.get("status") == "PASS" and rb.get("status") == "PASS":
        tot["n"] += 1; tot["na"] += na; tot["nb"] += nb; tot["sa"] += sa; tot["sb"] += sb
        tot["rua"] += rua or 0; tot["rub"] += rub or 0; tot["wa"] += wa or 0; tot["wb"] += wb or 0
if tot["n"]:
    print("paired PASS tasks %d: rounds %d -> %d (%.3f), sizer s %.0f -> %.0f (%.3f), rule wall %.3f, task wall %.3f" % (
        tot["n"], tot["na"], tot["nb"], tot["nb"] / tot["na"], tot["sa"], tot["sb"], tot["sb"] / tot["sa"],
        tot["rub"] / max(1, tot["rua"]), tot["wb"] / max(1, tot["wa"])))
for K in KS:
    if lat[K]:
        print("%-15s call latency sum ratio over %d seeds: mean %+.2f %% (range %+.1f .. %+.1f)" % (
            K, len(lat[K]), 100 * (statistics.mean(lat[K]) - 1), 100 * (min(lat[K]) - 1), 100 * (max(lat[K]) - 1)))
