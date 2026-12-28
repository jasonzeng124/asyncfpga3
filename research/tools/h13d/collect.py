#!/usr/bin/env python3
"""collect.py OUTDIR -- helper h13d: the per kernel x seed tables from every s13d_storage.py json (eg/*.s13d.json,
eg_h13b/*.s13d.json), plus per-kernel means / ranges, the loop's share of the kernel window (farm kwin_meas, flow-column
P, h13a's loop iterations / the form's unroll) and the predicted kernel-window gain per row.
  OUTDIR/seeds.tsv     kernel seed base_P and each row's period, gain, binding class, iterations in flight
  OUTDIR/binding.tsv   kernel seed row: the critical cycle after the edits, by instance (type, rise/fall ps), its flips,
                       its composition by cell category
  OUTDIR/kernels.tsv   kernel n mean / min / max of each row's gain; kernel-window gain from the mean
"""
import sys, os, json, glob, re, statistics as st, subprocess

B = "/tmp/bot/tmp/s13d"
ROWS = ["flow", "pair_b1000", "pair_b0", "pair_all0", "fifo_all0", "split_b1000", "split_all0", "new_all0", "sat_all0",
        "p1_w1000", "p1_w0", "p1clk_w1000", "p1clk_w0", "p1_split_all0", "p2", "p2_split_all0", "p12_split_all0", "store_best", "nonport_best", "new_best"]
PORT_ROWS = ("p1_w1000", "p1_w0", "p1clk_w1000", "p1clk_w0", "p1_split_all0", "p2", "p2_split_all0", "p12_split_all0")
# derived rows (per seed, the lowest period among): store_best = every storage row (buildable or not: the greedy search
# is not monotone across rows); nonport_best = store_best and the NEW-emission rows (recurrence split, pipeline split);
# new_best = nonport_best and the memory-port combined rows (P1 / P2 + split + storage bound)
DERIVED = {"store_best": ["pair_b1000", "pair_b0", "pair_all0", "fifo_all0"],
           "nonport_best": ["pair_b1000", "pair_b0", "pair_all0", "fifo_all0", "split_b1000", "split_all0", "new_all0"],
           "new_best": ["pair_b1000", "pair_b0", "pair_all0", "fifo_all0", "split_b1000", "split_all0", "new_all0",
                        "p1_split_all0", "p2_split_all0", "p12_split_all0"]}
UNROLL = {"share_test_2": 2}       # x2 forms whose kernel.v holds two iterations per loop pass (two store-value regions)


def farm_line(k, s):
    for l in open(B + "/mine.txt"):
        f = l.split()
        if f[0] == k and f[1] == "x2" and f[2] == "s%s" % s:
            return subprocess.run(["git", "-C", "/tmp/bot/tmp/wt_s13d", "show", "origin/claude/cluster:results/%s/result.txt" % f[3]],
                                  capture_output=True, text=True).stdout.splitlines()[0]
    return ""


def fu_pick(k):
    """h13a's Fu_pick (iterations Dynamatic's pick holds in flight) for the kernel's loop(s): the largest"""
    v = None
    for l in open("/tmp/bot/tmp/wt_s13d/research/data/h13a/data/hold.tsv"):
        f = l.rstrip("\n").split("\t")
        if f[0] == k: v = max(v or 0.0, float(f[9]))
    return v


def iters(k):
    n = 0
    for l in open("/tmp/bot/tmp/wt_s13d/research/data/h13a/data/hold.tsv"):
        f = l.split("\t")
        if f[0] == k: n += int(f[2])
    return n


def main():
    out = sys.argv[1]; os.makedirs(out, exist_ok=True)
    js = sorted(glob.glob(B + "/eg/*.s13d.json") + glob.glob(B + "/eg_h13b/*.s13d.json"))
    seeds, bind, per = [], [], {}
    for j in js:
        d = json.load(open(j))
        m = re.match(r"(.*)_s(\d+)\.s13d\.json$", os.path.basename(j)); k, s = m.group(1), int(m.group(2))
        rows = {r["row"]: r for r in d["rows"]}
        jp = B + "/port/%s_s%d.json" % (k, s)               # s13d_port.py's memory-port rows, when it ran
        if os.path.exists(jp):
            for r in json.load(open(jp))["rows"]:
                if r["row"] in PORT_ROWS: rows[r["row"]] = r
        jn = j.replace(".s13d.json", ".s13d_new.json")      # s13d_new.py's new_all0 row, when it ran
        if os.path.exists(jn):
            for r in json.load(open(jn))["rows"]:
                if r["row"] == "new_all0": rows["new_all0"] = r
        # no fused region on the recurrence's pass (fused_on_ring empty, no split error): the split rows are the storage rows
        if not d.get("fused_on_ring") and not d.get("split_errors"):
            for sn, pn in (("split_b1000", "pair_b1000"), ("split_all0", "fifo_all0")):
                if sn not in rows and pn in rows:
                    rows[sn] = dict(rows[pn], row=sn)
        line = farm_line(k, s)
        km = re.search(r"kwin_meas_ps=(\d+)", line); fP = re.search(r" P=(\d+)", line)
        it = iters(k) / UNROLL.get(k, 1)
        # a stride-2 graph (lane2_run.sh: iterations that alternate) holds two loop passes per period
        stride = max(1, int(round(d["P_graph"] / float(fP.group(1))))) if fP else 1
        f = min(1.0, it * d["P_graph"] / stride / float(km.group(1))) if km and it else None
        rec = dict(kernel=k, seed=s, P_graph=d["P_graph"], P_meas=d["P_meas"], P_farm=int(fP.group(1)) if fP else None,
                   check=d["check_pass"], stride=stride, farm_search=d.get("farm_check", {}).get("ok"), f_loop=f,
                   fused=";".join("%s:%s|%s:%d" % (i, ",".join(r), ",".join(o), n) for i, r, o, n in d.get("fused_on_ring", [])))
        for dn, src in DERIVED.items():
            cand = [rows[x] for x in src if x in rows]
            if cand:
                best = min(cand, key=lambda r: r["period"]); rows[dn] = dict(best, row=dn, knobs=["from " + best["row"]] + list(best["knobs"]))
        b = rows["base"]
        sfu = lambda x: x * stride if x else x
        rec.update(base_floorR=b["floorR"], base_2P=b["twophase"], base_Fu=sfu(b["fu"]), base_cls=b["cls"])
        for rn in ROWS:
            r = rows.get(rn)
            if not r: continue
            rec[rn] = r["period"]; rec[rn + "_gain"] = r["gain"]; rec[rn + "_Fu"] = sfu(r["fu"]); rec[rn + "_cls"] = r["cls"]
            rec[rn + "_knobs"] = " ".join(r["knobs"])
            bind.append(dict(kernel=k, seed=s, row=rn, period=r["period"], tokens=r["tokens"], cls=r["cls"],
                             cycle=", ".join("%s(%s) %d/%d" % (x[0], x[1].replace("bdc_", "").replace("bd_", ""), x[2], x[3]) for x in r["cycle"]),
                             flips="; ".join(r["flips"]), comp=", ".join("%s %d" % kv for kv in r.get("comp", {}).items()),
                             floorR=r["floorR"], twophase=r["twophase"], edits=" ".join(r["edits"])))
        bind.append(dict(kernel=k, seed=s, row="base", period=b["period"], tokens=b["tokens"], cls=b["cls"],
                         cycle=", ".join("%s(%s) %d/%d" % (x[0], x[1].replace("bdc_", "").replace("bd_", ""), x[2], x[3]) for x in b["cycle"]),
                         flips="; ".join(b["flips"]), comp=", ".join("%s %d" % kv for kv in b.get("comp", {}).items()),
                         floorR=b["floorR"], twophase=b["twophase"], edits=""))
        seeds.append(rec)
        if rec["check"]:            # a graph that fails eventgraph's own CHECK is listed, never averaged
            per.setdefault(k, []).append(rec)
    cols = ["kernel", "seed", "P_farm", "P_meas", "P_graph", "stride", "check", "farm_search", "f_loop", "base_floorR", "base_2P",
            "base_Fu", "base_cls"] + [x for rn in ROWS for x in (rn, rn + "_gain", rn + "_Fu", rn + "_cls")] + \
           [rn + "_knobs" for rn in ROWS] + ["fused"]
    with open(out + "/seeds.tsv", "w") as fo:
        fo.write("\t".join(cols) + "\n")
        for r in sorted(seeds, key=lambda r: (r["kernel"], r["seed"])):
            fo.write("\t".join(fmt(r.get(c)) for c in cols) + "\n")
    bc = ["kernel", "seed", "row", "period", "tokens", "cls", "floorR", "twophase", "comp", "flips", "cycle", "edits"]
    with open(out + "/binding.tsv", "w") as fo:
        fo.write("\t".join(bc) + "\n")
        for r in sorted(bind, key=lambda r: (r["kernel"], r["seed"], r["row"])):
            fo.write("\t".join(fmt(r.get(c)) for c in bc) + "\n")
    kc = ["kernel", "n", "base_P_mean", "floorR_mean", "f_loop", "Fu_pick", "base_Fu_mean"] + [x for rn in ROWS for x in (rn + "_gain_mean", rn + "_gain_min",
                                                                      rn + "_gain_max", rn + "_kwin_gain", rn + "_Fu_mean")]
    with open(out + "/kernels.tsv", "w") as fo:
        fo.write("\t".join(kc) + "\n")
        for k in sorted(per):
            rs = per[k]; rec = dict(kernel=k, n=len(rs), base_P_mean=st.mean(r["P_graph"] for r in rs),
                                    floorR_mean=st.mean(r["base_floorR"] for r in rs), Fu_pick=fu_pick(k),
                                    base_Fu_mean=st.mean(r["base_Fu"] for r in rs if r["base_Fu"]))
            fl = [r["f_loop"] for r in rs if r["f_loop"]]; f = st.mean(fl) if fl else 1.0; rec["f_loop"] = f
            for rn in ROWS:
                g = [r[rn + "_gain"] for r in rs if rn + "_gain" in r]
                if not g: continue
                gm = st.mean(g)
                rec.update({rn + "_gain_mean": gm, rn + "_gain_min": min(g), rn + "_gain_max": max(g),
                            rn + "_kwin_gain": 1.0 / ((1 - f) + f / gm),
                            rn + "_Fu_mean": st.mean(r[rn + "_Fu"] for r in rs if r.get(rn + "_Fu"))})
            fo.write("\t".join(fmt(rec.get(c)) for c in kc) + "\n")
    # geomean over kernels of the per-kernel mean gain and of the kernel-window gain, per row
    with open(out + "/geomean.tsv", "w") as fo:
        fo.write("row\tn_kernels\tgain_geomean\tkwin_gain_geomean\tkernels\n")
        for rn in ROWS:
            ks = [k for k in sorted(per) if any(rn + "_gain" in r for r in per[k])]
            if not ks: continue
            gm, kw = [], []
            for k in ks:
                rs = per[k]; g = st.mean(r[rn + "_gain"] for r in rs if rn + "_gain" in r)
                fl = [r["f_loop"] for r in rs if r["f_loop"]]; f = st.mean(fl) if fl else 1.0
                gm.append(g); kw.append(1.0 / ((1 - f) + f / g))
            fo.write("%s\t%d\t%.3f\t%.3f\t%s\n" % (rn, len(ks), st.geometric_mean(gm), st.geometric_mean(kw), ",".join(ks)))
    print("seeds %d, kernels %d -> %s" % (len(seeds), len(per), out))


def fmt(x):
    if x is None: return "NA"
    if isinstance(x, float): return "%.3f" % x if abs(x) < 100 else "%.0f" % x
    return str(x)


if __name__ == "__main__":
    main()
