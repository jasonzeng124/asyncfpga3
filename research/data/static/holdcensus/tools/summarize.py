#!/usr/bin/env python3
"""summarize.py ROW... -> holdcensus.tsv (header + site type + direct flag) on stdout; stats to stderr"""
import json, os, sys, statistics, collections
H = "/tmp/bot/tmp/sta/hc/out"
tg = json.load(open(os.path.expanduser("~/dev2/lib/xray/prjxray-db/zynq7/xc7z010/tilegrid.json")))
site = {}
for tn, v in tg.items():
    for s, st in v.get("sites", {}).items():
        site[s] = st
COLS = ("row kernel seed class slack_ps launch_cell_pin launch_type launch_bel launch_src launch_q_net capture_cell_pin "
        "capture_type capture_bel capture_src capture_d_net capture_q_net launch_clk_fmin clk_q_fmin path_fmin "
        "capture_clk_fmax crpr_credit hold_ps").split()
print("\t".join(COLS + ["capture_site", "d_is_launch_q"]))
rows = []
for r in sys.argv[1:]:
    p = os.path.join(H, r, "pairs.tsv")
    if not os.path.exists(p):
        continue
    for ln in open(p):
        f = ln.rstrip("\n").split("\t")
        if len(f) != len(COLS):
            sys.exit("bad line in %s: %s" % (p, ln[:100]))
        st = site.get(f[12].split("/")[0], "?")
        d = "1" if f[14] == f[9] else "0"
        print("\t".join(f + [st, d]))
        rows.append(dict(zip(COLS, f), site=st, direct=d))
E = lambda *a: print(*a, file=sys.stderr)
E("rows with pairs: %d; pairs: %d" % (len({x["row"] for x in rows}), len(rows)))
for c in sorted({x["class"] for x in rows}):
    s = sorted(float(x["slack_ps"]) for x in rows if x["class"] == c)
    E("  %-16s %4d pairs, rows %2d, slack min %.0f median %.0f max %.0f" % (c, len(s), len({x["row"] for x in rows if x["class"] == c}), s[0], statistics.median(s), s[-1]))
E("by capture type/site/hold:", dict(collections.Counter((x["capture_type"].split("_")[0], x["site"], x["hold_ps"]) for x in rows)))
E("capture Q/D net family:", dict(collections.Counter(("res[]" if x["capture_q_net"].startswith("res[") else
    "output_dw" if x["capture_d_net"].startswith("output_dw") else "dut.*" if x["capture_q_net"].startswith("dut.") else x["capture_q_net"][:20]) for x in rows)))
E("D = launch Q (no logic):", sum(x["direct"] == "1" for x in rows), "of", len(rows))
lo = {"262.0": 51, "241.0": 47, "225.0": 44}
E("pass at db group low end (262-51, 241-47, 225-44; BRAM n/a):",
  sum(1 for x in rows if x["hold_ps"] in lo and float(x["slack_ps"]) + lo[x["hold_ps"]] >= 0), "of",
  sum(1 for x in rows if x["hold_ps"] in lo), "FF pairs")
w = {}
for x in rows:
    if x["row"] not in w or float(x["slack_ps"]) < float(w[x["row"]]["slack_ps"]):
        w[x["row"]] = x
E("worst pair per row:", " ".join("%s:%s:%s:%s" % (r, w[r]["kernel"], w[r]["class"], w[r]["slack_ps"]) for r in sorted(w, key=int)))
pat = collections.Counter((x["slack_ps"], x["path_fmin"], x["hold_ps"], x["credit"] if "credit" in x else x["crpr_credit"]) for x in rows)
E("most common (slack, path, hold, credit):", pat.most_common(6))
