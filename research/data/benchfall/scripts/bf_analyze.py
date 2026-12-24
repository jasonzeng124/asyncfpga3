#!/usr/bin/env python3
"""bf_analyze.py GLSDIR... -- helper benchfall: per route (GLSDIR = /tmp/bot/tmp/bf/gls/NAME), per corner, per batch
(run 1 of each vector, kwin_sum.py's rule), the kernel window with the normal bench (base), the ideal bench (ideal),
the NEG (hold50), and the probe's request-fall times; prints a TSV row per (route, corner, batch) and a summary per
(route, corner).  Columns (ps): win_base win_probe win_ideal d_ideal(=ideal-base) win_hold d_hold reqf_rel iack_rel
done_rel clr ctree lastack slack_est(=hold's (done - reqf) chain: done_base - (reqf_base + chain))."""
import os, re, sys


def calls(log):
    """[(batch, [KWIN dicts]), ...] and {call: BFALL dict}"""
    out, pend, bf = [], [], {}
    if not os.path.exists(log):
        return None, None
    for l in open(log, errors="replace"):
        if l.startswith("KWIN "):
            pend.append(dict((k, int(v)) for k, v in re.findall(r"(\w+)=(\d+)", l)))
        elif l.startswith("BFALL call="):
            d = dict(re.findall(r"([\w:]+)=(-?\d+)", l))
            bf[int(d["call"])] = {k: int(v) for k, v in d.items()}
        elif l.startswith("BENCHRES "):
            j = int(re.search(r"batch=(\d+)", l).group(1))
            out.append((j, pend)); pend = []
    return out, bf


def run1(b):
    """{batch: KWIN dict of run 1}"""
    return {j: w[0] for j, w in b} if b else {}


rows, summ = [], []
for G in sys.argv[1:]:
    name = os.path.basename(G.rstrip("/"))
    for c in ("smax", "meas"):
        R = {}
        for m in ("base", "probe", "ideal", "hold50"):
            b, bf = calls(os.path.join(G, "%s_%s" % (c, m), "run.log"))
            R[m] = (run1(b), bf or {}) if b is not None else None
        if not R.get("base") or not R["base"][0]:
            continue
        S = {"base": 0, "probe": 0, "ideal": 0, "hold50": 0}
        n = nlate = 0
        dmin = dmax = None
        for j in sorted(R["base"][0]):
            kb = R["base"][0][j]
            row = {"route": name, "corner": c, "batch": j, "call": kb["call"], "win_base": kb["win"]}
            for m in ("probe", "ideal", "hold50"):
                if R.get(m) and j in R[m][0]:
                    row["win_" + m] = R[m][0][j]["win"]; S[m] += R[m][0][j]["win"]
            S["base"] += kb["win"]
            p = R.get("probe")
            src = "probe"
            if not (p and kb["call"] in p[1]) and R.get("ideal") and kb["call"] in R["ideal"][1] \
                    and R["ideal"][1][kb["call"]].get("clrpath", -1) >= 0:
                p, src = R["ideal"], "ideal"     # no probe run: the ideal run's BFALL line (acks and iack precede the force;
                #                                  the normal bench's fall = iack + clrpath, the clear path read on the SR pin)
            if p and kb["call"] in p[1]:
                f = p[1][kb["call"]]
                if src == "probe":
                    row.update(reqf_rel=f["reqf"] - f["reqr"], clr=f["clr"])
                else:
                    row.update(reqf_rel=f["iack"] - f["reqr"] + f["clrpath"], clr=f["clrpath"])
                row.update(iack_rel=f["iack"] - f["reqr"], done_rel=kb["win"], fsrc=src)
                acks = {k[4:]: v - f["reqr"] for k, v in f.items() if k.startswith("ack:") and v > 0}
                if acks:
                    la = max(acks, key=acks.get)
                    row["lastack"] = "%s@%d" % (la, acks[la])
                    row["ctree"] = row["iack_rel"] - acks[la]
                    row["acks"] = ",".join("%s@%d" % (k, v) for k, v in sorted(acks.items(), key=lambda x: x[1]))
                if row["reqf_rel"] < kb["win"]:
                    nlate += 1
            if "win_ideal" in row:
                row["d_ideal"] = row["win_ideal"] - row["win_base"]
                dmin = row["d_ideal"] if dmin is None else min(dmin, row["d_ideal"])
                dmax = row["d_ideal"] if dmax is None else max(dmax, row["d_ideal"])
            if "win_hold50" in row:
                row["d_hold"] = row["win_hold50"] - row["win_base"]
            if "win_hold50" in row and R.get("hold50") and kb["call"] in R["hold50"][1] and "reqf_rel" in row:
                fh = R["hold50"][1][kb["call"]]
                chain = row["win_hold50"] - (fh["reqf"] - fh["reqr"])      # reqf -> done in the NEG run
                row["slack_est"] = row["win_base"] - (row["reqf_rel"] + chain)
            n += 1
            rows.append(row)
        summ.append((name, c, n, S, nlate, dmin, dmax))
cols = ["route", "corner", "batch", "call", "win_base", "win_probe", "win_ideal", "d_ideal", "win_hold50", "d_hold",
        "reqf_rel", "iack_rel", "done_rel", "clr", "ctree", "lastack", "slack_est", "fsrc", "acks"]
print("\t".join(cols))
for r in rows:
    print("\t".join(str(r.get(k, "-")) for k in cols))
print("# summary: route corner nbatch sum_base sum_probe sum_ideal (ideal-base) sum_hold50 (hold-base) calls_reqf_before_done d_ideal_min..max")
for name, c, n, S, nlate, dmin, dmax in summ:
    print("# %s %s n=%d base=%d probe=%s ideal=%s (%+d ps, %+.3f%%) hold50=%s (%+d ps) reqf<done %d/%d d_ideal %s..%s" % (
        name, c, n, S["base"], S["probe"] or "-", S["ideal"] or "-", S["ideal"] - S["base"] if S["ideal"] else 0,
        100.0 * (S["ideal"] - S["base"]) / S["base"] if S["ideal"] else 0, S["hold50"] or "-",
        S["hold50"] - S["base"] if S["hold50"] else 0, nlate, n, dmin, dmax))
