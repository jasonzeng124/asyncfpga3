#!/usr/bin/env python3
"""repeats.py -- the same bits (sdf + trimmed fasm) run in more than one board session / item: ratio of the board's
latency sums over the common calls (same batch, op0, op1), later / earlier. Session-to-session repeatability."""
import csv, collections, math, statistics as st
B = "/tmp/bot/tmp/boardcmp/"
board = [r for r in csv.DictReader(open(B + "board_routes.tsv"), delimiter="\t") if r["sdf"] != "NA" and r["fasm"] != "NA"]
bc = collections.defaultdict(dict)
for r in csv.DictReader(open(B + "board_calls.tsv"), delimiter="\t"):
    if r["completed"] not in ("0", "NA"):
        bc[r["dir"]][r["batch"]] = (int(r["latmin"]), r["op0"], r["op1"])
g = collections.defaultdict(list)
for r in board: g[(r["sdf"], r["fasm"])].append(r)
out = open(B + "repeats.tsv", "w")
out.write("sdf\tfasm\tname_a\tdir_a\tname_b\tdir_b\tn_common\tsum_a_ns\tsum_b_ns\tb_over_a\tcalls_differ\n")
rs = []; same_item = []
for k, v in g.items():
    if len(v) < 2: continue
    v = sorted(v, key=lambda r: r["dir"])
    a = v[0]
    for b in v[1:]:
        A, Bc = bc[a["dir"]], bc[b["dir"]]
        com = [i for i in A if i in Bc and A[i][1:] == Bc[i][1:]]
        if not com: continue
        sa = sum(A[i][0] for i in com) * 12; sb = sum(Bc[i][0] for i in com) * 12
        nd = sum(A[i][0] != Bc[i][0] for i in com)
        out.write("\t".join([k[0], k[1], a["name"], a["dir"], b["name"], b["dir"], str(len(com)), str(sa), str(sb), "%.4f" % (sb / sa), "%d" % nd]) + "\n")
        (same_item if a["item"] == b["item"] else rs).append(sb / sa)
for lab, x in (("different items/sessions", rs), ("same item", same_item)):
    if x:
        l = [math.log(y) for y in x]
        print(f"{lab}: n={len(x)} geomean {math.exp(st.mean(l)):.4f} range {min(x):.4f}..{max(x):.4f} sd(log) {st.pstdev(l):.4f}")
