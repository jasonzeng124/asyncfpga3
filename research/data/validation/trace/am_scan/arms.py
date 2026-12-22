#!/usr/bin/env python3
"""arms.py -- every arm of every mux rule A'm measures, from rerun_ca.sh's CA_DEBUG_FOREIGN log of the control run
(corner_audit.py prints "A'm <mux> launch <link C node>: req R data D (peer) guard G margin M" for EVERY upstream link
it tries; the report keeps only the worst).  First occurrence per (mux, launch) = the evaluation at the shipped sizes.
Per mux: the binding arm (least margin), its role (x / y / inK = a data input, sel = the select; from the kernel's
Verilog), the next arm's margin, and spread = next - worst: the ps by which the mux's line is longer than its other arms
need (what a fix that put the worst arm's need on that arm's own link would leave the other arms; an ESTIMATE of a
per-crossing gain when the worst arm is rare, NOT a proposal to shorten anything).
usage: arms.py NAME foreign_ctl_<c>.txt kernel.v CORNER -> rows on stdout"""
import re, sys, collections

NAME, LOG, KV, CORNER = sys.argv[1:5]
ROW = re.compile(r"^A'm bridge_i\.udut\.(\S+) launch bridge_i\.udut\.(\S+?)/O6: req (-?\d+) data (-?\d+) \((\S+)\) "
                 r"guard (\d+) margin (-?\d+)")
ports = {}
txt = open(KV).read()
for m in re.finditer(r"\b(bd_mux|bdc_muxn\w+)\s*#\([^;]*?\)\s*(\w+)\s*\((.*?)\);", txt, re.S):
    roles = {}
    for pm in re.finditer(r"\.(\w+?)_req\((\w+?)_req\)", m.group(3)):
        roles[pm.group(2)] = "sel" if pm.group(1) == "ctl" else pm.group(1)
    ports[m.group(2)] = roles
seen = collections.OrderedDict()
for ln in open(LOG):
    m = ROW.match(ln)
    if not m:
        continue
    mux, link = m.group(1), m.group(2).split(".")[0]
    if (mux, link) in seen:
        continue
    seen[(mux, link)] = (int(m.group(3)), int(m.group(4)), int(m.group(7)))
by = collections.defaultdict(list)
for (mux, link), v in seen.items():
    val = link[len("ulink_"):] if link.startswith("ulink_") else link
    by[mux].append((v[2], link, ports.get(mux, {}).get(val, "?"), v[0], v[1]))
for mux, arms in by.items():
    arms.sort()
    w = arms[0]
    nx = arms[1] if len(arms) > 1 else None
    print("\t".join(str(x) for x in [NAME, CORNER, mux, len(arms), w[1], w[2], w[3], w[4], w[0],
                                     nx[1] if nx else "", nx[2] if nx else "", nx[0] if nx else "",
                                     (nx[0] - w[0]) if nx else "",
                                     ";".join("%s:%s:%d" % (a[2], a[1], a[0]) for a in arms)]))
