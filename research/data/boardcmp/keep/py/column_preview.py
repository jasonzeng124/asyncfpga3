#!/usr/bin/env python3
"""column_preview.py -- what the proposed model-error column would print today, per kernel of the table (helper boardcmp)."""
import csv, collections, math, statistics as st
B = "/tmp/bot/tmp/boardcmp/"
kt = list(csv.DictReader(open(B + "kt/kernel_table.tsv"), delimiter="\t"))
me = list(csv.DictReader(open(B + "out/model_error.tsv"), delimiter="\t"))
same = {"digitsum": "digitdiv"}
pick = collections.defaultdict(lambda: collections.defaultdict(list)); other = collections.defaultdict(lambda: collections.defaultdict(list))
for r in me:
    if r["row_type"] != "route" or r["side"] != "ours": continue
    k = same.get(r["kernel"], r["kernel"]); b = r["basis"].split(":")[0]
    if r["table_state"].startswith("PICK") and b in ("konly_meas", "konly_smax"):
        pick[k][b].append(float(r["ratio"]))
    elif b in ("konly_meas", "edge_meas", "M16 item63 v16", "M14 item62 v14s234") and not (b == "edge_meas" and r["item"] == "75"):
        other[k]["meas"].append(float(r["ratio"]))
gm = lambda v: math.exp(st.mean(math.log(x) for x in v))
f = lambda v: ("%.3f (%d)%s" % (gm(v), len(v), "*" if len(v) == 1 else "") + ("" if len(v) == 1 else " [%.3f-%.3f]" % (min(v), max(v)))) if v else "-"
print("| kernel | set | status | ours form | ME ours meas (picks) | ME ours SLOW_MAX (picks) | other routes of the kernel, meas (older flows/forms; not the figure) | ME Dynamatic |")
print("|---|---|---|---|---|---|---|---|")
for t in kt:
    if t["status"] == "NO-ROUTE": continue
    k = t["kernel"]
    dyn = "older 6e5d x2 routes only (item 64): edge/STA meas 0.719 (4) [0.669-0.759], SLOW_MAX 0.395 (4) [0.368-0.416]" if k == "collatz" else "-"
    print(f"| {k} | {t['set']} | {t['status']} | {t['ours_form']} | {f(pick[k]['konly_meas'])} | {f(pick[k]['konly_smax'])} | {f(other[k]['meas'])} | {dyn} |")
