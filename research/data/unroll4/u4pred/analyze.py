"""analyze.py: O/D decomposition of the 48 x2 routes' shipped critical cycles, the a-priori x4/x2 prediction,
and the comparison with suite13t_s5a_v21u4 (x4) -- see REPORT.md.  Reads data/ (extracted from origin/claude/cluster
by extract.sh), the fixtures in /tmp/bot/repo, and research/data/unroll4/pred_rtl500.txt (baseline only)."""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import classify

HERE = os.path.dirname(os.path.abspath(__file__))
DATA = os.path.join(HERE, "data")
KERNELS = ["brhash", "countloop", "fold64", "horner", "iterative_sqrt", "lfsrfind", "nest3", "nested", "quadrec",
           "twoloops", "varshift", "xorshift"]
SEEDS = [1, 2, 3, 4]
# README's table, "mean (clean)" column (percent); nest3 never clean.
README_MEAN = {"brhash": -14.9, "countloop": -32.3, "fold64": -3.8, "horner": -4.9, "iterative_sqrt": -2.4,
               "lfsrfind": -6.5, "nested": -4.0, "quadrec": -21.2, "twoloops": -30.2, "varshift": 4.6,
               "xorshift": -35.7}
BIG = {"xorshift", "countloop", "twoloops", "quadrec", "brhash"}   # each <= -14 %


def result(form, k, s):
    d = os.path.join(DATA, form, "%s_s%d" % (k, s))
    r = open(os.path.join(d, "result.txt")).read().split("\n")[0]
    kv = dict(re.findall(r'(\w+)=(\S+)', r))
    return d, kv


def route(form, k, s, variant):
    d, kv = result(form, k, s)
    it = kv["it"]
    cyc = os.path.join(d, "cyc_%s.txt" % it)
    out = dict(lat=int(kv["lat_call_sum_ns"]), rule=kv["rule"], it=it, P=kv["P"])
    r = classify.decompose(form, k, cyc, variant) if kv["P"] != "NA" else None
    if r:
        sc = r["P"] / r["total"]         # quadrec x2 s2's listed cycle sums to 2P
        out.update(O=r["O"] * sc, D=r["D"] * sc, Pn=r["P"], unknown=r["unknown"], nunits=len(r["rows"]),
                   oshare=r["O"] / r["total"])
    return out


def spearman(x, y):
    def ranks(v):
        idx = sorted(range(len(v)), key=lambda i: v[i])
        rk = [0.0] * len(v)
        i = 0
        while i < len(v):
            j = i
            while j + 1 < len(v) and v[idx[j + 1]] == v[idx[i]]:
                j += 1
            for t in range(i, j + 1):
                rk[idx[t]] = (i + j) / 2.0 + 1
            i = j + 1
        return rk
    rx, ry = ranks(x), ranks(y)
    mx, my = sum(rx) / len(rx), sum(ry) / len(ry)
    cov = sum((a - mx) * (b - my) for a, b in zip(rx, ry))
    vx = sum((a - mx) ** 2 for a in rx) ** .5
    vy = sum((b - my) ** 2 for b in ry) ** .5
    return cov / (vx * vy)


def perm_p(x, y, n=20000):
    """one-sided permutation p for Spearman >= observed (exact enumeration if small)."""
    import itertools
    import random
    obs = spearman(x, y)
    if len(x) <= 8:
        cnt = tot = 0
        for p in itertools.permutations(y):
            tot += 1
            if spearman(x, list(p)) >= obs - 1e-12:
                cnt += 1
        return cnt / tot
    random.seed(1)
    cnt = 0
    yy = list(y)
    for _ in range(n):
        random.shuffle(yy)
        if spearman(x, yy) >= obs - 1e-12:
            cnt += 1
    return cnt / n


def main():
    rtl = {}
    for l in open("/tmp/bot/repo/research/data/unroll4/pred_rtl500.txt"):
        f = l.split()
        if len(f) >= 7 and f[1] == "x2":
            rtl[f[0]] = float(f[6])
    rows, lit = {}, {}
    for k in KERNELS:
        for s in SEEDS:
            x2 = route("x2", k, s, "B")
            x2a = route("x2", k, s, "A")
            x4 = route("x4", k, s, "B")
            rows[(k, s)] = (x2, x2a, x4)
            lit[(k, s)] = route("x2", k, s, "L")

    def fmt(v, f="%.3f"):
        return "-" if v is None else f % v

    print("## Per route (x2 shipped critical cycle; x4 = suite13t_s5a_v21u4 same kernel/seed)")
    print("kernel s | x2 P | x2 units | O_B ns | D_B ns | O share B | O share A | pred B | pred A | lat x4/x2 | P x4/(2 P x2) | x4 O ns | x4 D ns | O4/O2 | D4/(2 D2)")
    per_k = {}
    for k in KERNELS:
        for s in SEEDS:
            x2, x2a, x4 = rows[(k, s)]
            clean = x4["rule"] == "clean"
            latr = x4["lat"] / x2["lat"]
            have = "O" in x2
            pB = 1 - x2["oshare"] / 2 if have else None
            pA = 1 - x2a["oshare"] / 2 if have else None
            pr = (x4["Pn"] / (2.0 * x2["Pn"])) if (have and "O" in x4) else None
            o4o2 = x4["O"] / x2["O"] if (have and "O" in x4 and x2["O"] > 0) else None
            d4d2 = x4["D"] / (2 * x2["D"]) if (have and "O" in x4 and x2["D"] > 0) else None
            print("%-14s %d | %s | %s | %s | %s | %s | %s | %s | %s | %.3f%s | %s | %s | %s | %s | %s" % (
                k, s, x2["P"], fmt(x2.get("nunits"), "%d"), fmt(x2.get("O") and x2["O"] / 1000, "%.1f") if have else "-",
                fmt(x2["D"] / 1000, "%.1f") if have else "-", fmt(x2.get("oshare")), fmt(x2a.get("oshare")),
                fmt(pB), fmt(pA), latr, "" if clean else " (x4 NOT CLEAN)", fmt(pr),
                fmt(x4["O"] / 1000, "%.1f") if "O" in x4 else "-", fmt(x4["D"] / 1000, "%.1f") if "O" in x4 else "-",
                fmt(o4o2, "%.2f"), fmt(d4d2, "%.2f")))
            pk = per_k.setdefault(k, dict(oB=[], oA=[], oL=[], pB=[], pA=[], pL=[], lat=[], pr=[], o4o2=[], d4d2=[],
                                          clean=[]))
            pk["lat"].append(latr)
            pk["clean"].append(clean)
            if have:
                pk["oB"].append(x2["oshare"]); pk["oA"].append(x2a["oshare"])
                pk["pB"].append(pB); pk["pA"].append(pA)
                pk["oL"].append(lit[(k, s)]["oshare"]); pk["pL"].append(1 - lit[(k, s)]["oshare"] / 2)
            if pr is not None:
                pk["pr"].append(pr)
            if o4o2 is not None:
                pk["o4o2"].append(o4o2)
            if d4d2 is not None:
                pk["d4d2"].append(d4d2)
            for u in x2.get("unknown", []) + x4.get("unknown", []):
                print("   UNKNOWN unit", k, s, u)

    mean = lambda v: sum(v) / len(v) if v else None
    print()
    print("## Per kernel (mean over seeds 1-4)")
    print("kernel | O share B (range) | O share A [L] | pred B | pred A | measured lat ratio (README) | own mean | P ratio x4/(2 x2) | rtl500 | class")
    K = []
    for k in KERNELS:
        pk = per_k[k]
        allclean = all(pk["clean"])
        meas = 1 + README_MEAN[k] / 100 if k in README_MEAN else None
        own = mean(pk["lat"])
        print("%-14s | %s (%s-%s) | %s | %s | %s | %s | %s | %s | %.3f | %s" % (
            k, fmt(mean(pk["oB"])), fmt(min(pk["oB"]) if pk["oB"] else None, "%.2f"),
            fmt(max(pk["oB"]) if pk["oB"] else None, "%.2f"), fmt(mean(pk["oA"])) + " [%s]" % fmt(mean(pk["oL"])), fmt(mean(pk["pB"])),
            fmt(mean(pk["pA"])), fmt(meas), fmt(own) + ("" if allclean else " NOT CLEAN"), fmt(mean(pk["pr"])),
            rtl[k], "BIG" if k in BIG else ("loss" if k == "varshift" else ("n/a" if k == "nest3" else "small"))))
        if pk["oB"] and meas is not None:
            K.append(k)

    print()
    print("## Rank correlation (kernels with a cycle and a clean x4: %s)" % ",".join(K))
    meas = [1 + README_MEAN[k] / 100 for k in K]
    for name, key in (("pred B (links by producer)", "pB"), ("pred A (all links O)", "pA"),
                      ("pred L (fully literal)", "pL")):
        pred = [mean(per_k[k][key]) for k in K]
        print("Spearman(%s, measured lat ratio) = %.3f  (exact one-sided perm p = %.4f, n=%d)" % (
            name, spearman(pred, meas), perm_p(pred, meas), len(K)))
    pr = [mean(per_k[k]["pr"]) for k in K]
    print("Spearman(pred B, measured P ratio x4/(2 x2)) = %.3f" % spearman([mean(per_k[k]["pB"]) for k in K], pr))
    print("Spearman(measured P ratio, measured lat ratio) = %.3f" % spearman(pr, meas))
    print("baseline Spearman(rtl500, measured lat ratio) on the same %d = %.3f; on all 11 clean = %.3f" % (
        len(K), spearman([rtl[k] for k in K], meas),
        spearman([rtl[k] for k in README_MEAN], [1 + README_MEAN[k] / 100 for k in README_MEAN])))
    # per route
    xs, ys = [], []
    for k in K:
        for s in SEEDS:
            x2, x2a, x4 = rows[(k, s)]
            xs.append(1 - x2["oshare"] / 2); ys.append(x4["lat"] / x2["lat"])
    print("per-route Spearman(pred B, lat ratio), %d routes = %.3f (perm p = %.4f)" % (len(xs), spearman(xs, ys), perm_p(xs, ys)))

    print()
    print("## Threshold separation on O share (B), big winners vs rest, among %s" % ",".join(K))
    for key in ("oB", "oA", "oL"):
        big = [(mean(per_k[k][key]), k) for k in K if k in BIG]
        rest = [(mean(per_k[k][key]), k) for k in K if k not in BIG]
        lo_big, hi_rest = min(big), max(rest)
        print("%s kernel means: big min %.3f (%s), rest max %.3f (%s): %s, gap %.3f" % (
            key, lo_big[0], lo_big[1], hi_rest[0], hi_rest[1],
            "SEPARATES" if lo_big[0] > hi_rest[0] else "does NOT separate", lo_big[0] - hi_rest[0]))
        rb = [(o, k, s) for k in K if k in BIG for s, o in zip(SEEDS, per_k[k][key])]
        rr = [(o, k, s) for k in K if k not in BIG for s, o in zip(SEEDS, per_k[k][key])]
        print("%s per route: big min %.3f %s, rest max %.3f %s: %s, gap %.3f" % (
            key, min(rb)[0], min(rb)[1:], max(rr)[0], max(rr)[1:],
            "SEPARATES" if min(rb)[0] > max(rr)[0] else "does NOT separate", min(rb)[0] - max(rr)[0]))

    print()
    print("## O constancy (x4 critical cycle vs x2 critical cycle, same kernel and seed)")
    print("ring: 'ctl' = no body op on the cycle (D share < 0.05), 'data' = body ops on it")
    print("kernel s | x2 ring | x4 ring | O2 ns | O4 ns | O4/O2 | D2 ns | D4 ns | D4/(2 D2) | same ring?")
    for k in K:
        for s in SEEDS:
            x2, x2a, x4 = rows[(k, s)]
            r2 = "ctl" if x2["D"] < 0.05 * (x2["O"] + x2["D"]) else "data"
            r4 = "ctl" if x4["D"] < 0.05 * (x4["O"] + x4["D"]) else "data"
            print("%-10s %d | %s | %s | %.1f | %.1f | %.2f | %.1f | %.1f | %s | %s" % (
                k, s, r2, r4, x2["O"] / 1000, x4["O"] / 1000, x4["O"] / x2["O"], x2["D"] / 1000, x4["D"] / 1000,
                "%.2f" % (x4["D"] / (2 * x2["D"])) if x2["D"] > 0 else "-", "same" if r2 == r4 else "SWITCH"))


if __name__ == "__main__":
    main()
