#!/usr/bin/env python3
"""recount.py -- the 474 D-only hold-FAIL rows under each re-judgement.
Rows with hold_same_ps < 0 (397): settled by argument from hold.txt (worst-by-same endpoint fails exact; its class
LUT/O6 in-site or Q->D bypass with hold 225; DS187 shift <= -1 ps under reading A and B). Rows with same >= 0 (77):
settled by rebuild (out/recount78.tsv + out/pins/<tag>.tsv). CQ fix (REG_INIT_FF clk->Q for AFF..DFF launches, +13 /
+16 ps): rows with hold_exact <= -17 cannot clear; the 36 others are rebuilt (35 of the 77 + omb/252).
FF_INIT-consistent variant (all flops FF_INIT: hold 262 -> 241 on SLICEM AFF..DFF, 241 -> 225 on SLICEL AFF..DFF,
clk->Q as now): per failing pin slack + (old hold - new hold); rebuilt rows only (+ the bound for the rest)."""
import csv, re, collections, os
H = "/tmp/bot/t272/h/"
rows = [r for r in csv.DictReader(open(H + "out/rows_all.tsv"), delimiter="\t")
        if r["fail_pins"] not in ("none", "-") and "DI" not in r["fail_pins"]]
rc = {r["tag"]: r for r in csv.DictReader(open(H + "out/recount78.tsv"), delimiter="\t")}
res = "/tmp/bot/t272/cl/results/"
cnt = collections.Counter()
detail = []
for r in rows:
    w, n = r["row"].split("/")
    tag = w.replace("dynbuf_", "") + "_" + n
    kv = dict(re.findall(r"(\S+?)=(\S*)", open(res + r["row"] + "/result.txt").read()))
    same, ex = float(kv["hold_same_ps"]), float(kv["hold_exact_ps"])
    pins_f = H + "out/pins/%s.tsv" % tag
    built = os.path.isfile(pins_f) and (tag in rc and rc[tag].get("same_route") == "True" or tag in (
        "f20d_563", "f20d_593", "f20c_312", "f20a_1", "f20a_20", "f20d_619", "f22c_312", "f22b_73", "f22b_125", "f22b_101",
        "f22b_91", "omb_101"))
    A = B = CQ = FI = "?"
    how = "argument" if same < 0 else ("rebuild" if built else "MISSING")
    if built:
        P = [p for p in csv.DictReader(open(pins_f), delimiter="\t") if p["class"] != "non-FF"]
        A = "FAIL" if any(p["slack_ds187"] != "-" and float(p["slack_ds187"]) < 0 for p in P) else (
            "UNDECIDED" if any(p["slack_ds187"] == "-" for p in P) else "PASS")
        B = "FAIL" if any(p["slack_ds187_B"] != "-" and float(p["slack_ds187_B"]) < 0 for p in P) else (
            "UNDECIDED" if any(p["slack_ds187_B"] == "-" for p in P) else "PASS")
        CQ = "FAIL" if any(float(p["slack_exact_cqfix"]) < 0 for p in P) else "PASS"
        def fi(p):
            h = float(p["hold_used"]); bel = p["bel"].split("/")[1]
            new = h
            if not bel.endswith("5FF"):
                new = 241.0 if p["site_type"] == "SLICEM" else 225.0
            return float(p["slack_exact"]) + h - new
        FI = "FAIL" if any(fi(p) < 0 for p in P) else "PASS"
    if same < 0:
        A = B = "FAIL"
    if ex <= -17:
        CQ = "FAIL"
    if ex <= -22:
        FI = "FAIL"
    cnt[("dyn_sta", "FAIL")] += 1
    for k, v in (("DS187_A", A), ("DS187_B", B), ("cqfix", CQ), ("ffinit", FI)):
        cnt[(k, v)] += 1
    cnt[("how", how)] += 1
    detail.append((r["row"], r["kernel"], r["form"], ex, same, how, A, B, CQ, FI))
with open(H + "out/recount474.tsv", "w") as f:
    f.write("row\tkernel\tform\thold_exact\thold_same\tsettled_by\tDS187_A\tDS187_B\tcqfix\tffinit\n")
    for d in detail:
        f.write("\t".join(map(str, d)) + "\n")
for k in sorted(cnt):
    print(k, cnt[k])
