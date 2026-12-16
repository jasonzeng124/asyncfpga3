#!/usr/bin/env python3
"""start_sizes.py BENCH_V OUT -- the start sizes for nextpnr's in-place line sizing: every kernel line's macro of the
generated bench (`define BD_SZ_BRIDGE_I_UDUT_* <emit.py's estimate>, cells/hw/gen_bench.py) scaled by its kind's median
shipped / estimate on flow v16 (npnr/data/sizing/est_vs_final_v16.txt: operators 0.26, ack lines 0.17, 2-input mux and
merge lines 0.42, a pipe's inner stages 0.33, links 1.0; memory setup / clock-to-out lines unscaled, as the flow
starts them), rounded up and at least 2 (a line found with one element cannot be lengthened in place: its kind is not
visible); 0 stays 0 (no line)."""
import math, re, sys

SCALE = {"UACK": 0.17, "SDELAY": 0.33, "MEM": 1.0, "LINK": 1.0, "MUX/MERGE": 0.42, "OP": 0.26}


def kind(k):
    if k.endswith("_UACK"):
        return "UACK"
    if k.endswith("_SDELAY"):
        return "SDELAY"
    if re.search(r"_UMEM\d+_", k):
        return "MEM"
    if "_ULINK_" in k:
        return "LINK"
    if re.search(r"_UMUX\d|_UCONTROL_MERGE", k):
        return "MUX/MERGE"
    return "OP"


src, out = sys.argv[1:3]
seen, rows = set(), []
for ln in open(src):
    m = re.match(r"\s*`define\s+(BD_SZ_BRIDGE_I_UDUT_\S+)\s+(\d+)", ln)
    if m and m.group(1) not in seen:
        seen.add(m.group(1))
        e = int(m.group(2))
        rows.append((m.group(1), e, 0 if e == 0 else max(2, math.ceil(SCALE[kind(m.group(1))] * e))))
with open(out, "w") as f:
    f.write("// start_sizes.py: emit's estimate x the kind's v16 median, >= 2 (nextpnr's in-place line sizing)\n")
    for k, e, s in rows:
        f.write("`define %s %d   // est %d\n" % (k, s, e))
print("%d lines, estimate %d -> start %d elements" % (len(rows), sum(r[1] for r in rows), sum(r[2] for r in rows)))
