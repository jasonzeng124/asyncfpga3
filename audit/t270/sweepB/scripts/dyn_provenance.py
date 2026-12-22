#!/usr/bin/env python3
"""Earliest source TSV of each Dynamatic row in a headline dyn TSV (match on the whole row less sim_wall_s), and of each
of our rows (ours TSV: the 'part' column names the request)."""
import csv, sys, collections
H = sys.argv[1]; target = sys.argv[2]
srcs = ["dyn.tsv", "dynedge38_v22s.tsv", "dynedge38_v22pb.tsv", "dyn_v20.tsv", "dyn_v22.tsv", "dynedge38_st2.tsv", "dynedge38_u4s.tsv",
        "dynedge38_u4b.tsv", "dyn_p8.tsv", "dyn_u8m.tsv"]
def key(r): return (r["kernel"], r["seed"], r["status"], r["sta_ps"], r["edge_ps"], r["cycles"], r["nextpnr_ps"])
first = {}
for s in srcs:
    try:
        for r in csv.DictReader(open(H + "/" + s), delimiter="\t"):
            first.setdefault(key(r), s)
    except FileNotFoundError:
        print("missing", s)
c = collections.Counter(); unk = []
for r in csv.DictReader(open(H + "/" + target), delimiter="\t"):
    if r["status"] != "OK": continue
    s = first.get(key(r), "?"); c[s] += 1
    if s == "?": unk.append((r["kernel"], r["seed"]))
print(target, dict(c)); print("unmatched:", unk[:20])
