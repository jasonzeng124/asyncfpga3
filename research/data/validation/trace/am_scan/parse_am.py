#!/usr/bin/env python3
"""parse_am.py -- every rule-A'm row of a full corner_audit report (report.txt, "every constraint, worst first"), with
the role of its launch link at the mux: x / y (a DATA input link) or sel (the select link), read from the kernel's
emitted Verilog (the bd_mux / bdc_muxnN instance's x_req / y_req / ctl_req port nets; link ulink_V drives net V_req).

The if_loop_3 shape (research/data/validation/trace/if_loop_3/REPORT.md section 5) is a launch from a DATA link whose
data arrives a lap later: through that link's own acknowledge, the producer's ack-gated datapath (only bdc/compute.py's
dividers have one: tp[0] = joined | z_ack) and back into the link's latch.  A direct path from a data link's C node
through its own latch to the mux output is a few ns; the lap is the producer's whole line.  Columns 'lap?': YES when
role is x/y and data_ps exceeds LAP_PS (default 10000 ps, 4x the largest direct path seen on these 5 routes' rows),
else no.
usage: parse_am.py NAME report.txt kernel.v CORNER >> rows.tsv"""
import re, sys

NAME, REP, KV, CORNER = sys.argv[1:5]
LAP_PS = 10000
ROW = re.compile(r"^\s+A\s+([+-]\d+)\s+bridge_i\.udut\.(\S+) \[peers no common source reaches: (\d+)\] (\d+) links\s+from "
                 r"bridge_i\.udut\.(\S+?)/O6: req (\d+) \((\d+)x\)\s+data (\d+) "
                 r"\((\d+)x, ([^)]*)\)\s+guard (\d+)\s+margin (-?\d+)")
DEP = re.compile(r"depends on: (.*)")

ports = {}
txt = open(KV).read()
for m in re.finditer(r"\b(bd_mux|bdc_muxn\w+)\s*#\([^;]*?\)\s*(\w+)\s*\((.*?)\);", txt, re.S):
    inst, body = m.group(2), m.group(3)
    roles = {}
    for pm in re.finditer(r"\.(\w+?)_req\((\w+?)_req\)", body):
        roles[pm.group(2)] = pm.group(1)
    for pm in re.finditer(r"\.ctl_req\((\w+?)_req\)", body):
        roles[pm.group(1)] = "sel"
    ports[inst] = roles

lines = open(REP).read().splitlines()
for i, ln in enumerate(lines):
    m = ROW.match(ln)
    if not m:
        continue
    margin, mux, npeers, nlinks, link, req, kr, data, kd, peer, guard, m2 = m.groups()
    link = link.split(".")[0]
    val = link[len("ulink_"):] if link.startswith("ulink_") else link
    role = ports.get(mux, {}).get(val, "?")
    if role == "ctl":
        role = "sel"
    dep = ""
    if i + 1 < len(lines):
        dm = DEP.search(lines[i + 1])
        if dm:
            dep = dm.group(1)
    lap = "YES" if role not in ("sel", "?") and int(data) > LAP_PS else "no"
    print("\t".join([NAME, CORNER, mux, link, role, req, kr, data, kd, peer.split(".")[-1][:40], guard, margin, npeers,
                     nlinks, lap, dep]))
