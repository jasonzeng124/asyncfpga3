#!/usr/bin/env python3
"""match_rows.py ALL_RESULTS.tsv OUT.tsv TABLE... -- for every row of each table, every collected result file whose
status line carries the same values (all of: status kernel seed edge first_fail removed lat_ship lat_edge ratio cyc_ship
cyc_edge ship_repro ke runs nextpnr). Prints rows with 0 or >1 matches."""
import csv, sys
KEYS = "status kernel seed edge first_fail removed lat_ship lat_edge ratio cyc_ship cyc_edge ship_repro ke runs nextpnr".split()
res = list(csv.DictReader(open(sys.argv[1]), delimiter="\t"))
def nseed(v):
    return str(int(v) % 1000) if v.isdigit() else v
for r in res:
    r["seed"] = nseed(r["seed"])   # a route's spec SEED may be 1000 + s (tripfuse board_cutall); the tables carry s
idx = {}
for r in res:
    idx.setdefault(tuple(r[k] for k in KEYS), []).append(r["source"])
# looser key (no runs, no nextpnr, no ratio) to diagnose near misses
LK = "kernel seed edge lat_ship lat_edge".split()
lidx = {}
for r in res:
    lidx.setdefault(tuple(r[k] for k in LK), []).append(r["source"])
out = open(sys.argv[2], "w")
out.write("table\trow\tpart\ttask\tkernel\tseed\tform\tstatus\tedge\tfirst_fail\tlat_ship\tlat_edge\truns\tship_repro\tnmatch\tmatches\tnear\n")
for t in sys.argv[3:]:
    tn = t.split("/")[-1]
    for i, r in enumerate(csv.DictReader(open(t), delimiter="\t"), 1):
        k = tuple(r.get(x, "NA") for x in KEYS)
        m = idx.get(k, [])
        near = [] if m else lidx.get(tuple(r[x] for x in LK), [])
        out.write("\t".join([tn, str(i), r["part"], r["task"], r["kernel"], r["seed"], r.get("form", "-"), r["status"], r["edge"],
                             r["first_fail"], r["lat_ship"], r["lat_edge"], r["runs"], r["ship_repro"], str(len(m)), ",".join(m),
                             ",".join(near)]) + "\n")
        if len(m) != 1:
            print(tn, i, r["part"], r["task"], r["kernel"], r["seed"], r["status"], "matches:", m, "near:", near)
