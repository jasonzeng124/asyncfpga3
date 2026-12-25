#!/usr/bin/env python3
"""trace_gen.py -- cov34's GLS trace module (test equipment; appended to a PS_MON_GEN monitor file by a wrapper).

    trace_lines(routed_json, cells, t0, t1, depth=2) -> Verilog lines of `module trace` (run in the GLS work directory:
    names.map, netlist_baked.v)

For each routed cell given (a LUT), every value change in [t0, t1] ps of: its output net, each of its input pins (the
ICBUF output at the pin), and -- depth 2 -- every input pin of the LUT driving each of those inputs (through its ICBUF), is
written to trace.log as
    TR t=<ps> <label>=<value>
labels: <cell>/<pin> for the given cells' pins, <cell>/OUT for their outputs, d<k>:<decoded inst>/<pin> for the drivers'
pins (k = which input of the given cell it drives).  A cell or wire that cannot be found is an error (exit 2)."""
import json
import re
import sys


def trace_lines(rj, want, t0, t1, depth=2):
    cells = list(json.load(open(rj))["modules"].values())[0]["cells"]
    orig2gen = {}
    for l in open("names.map"):
        p = l.split(None, 1)
        if len(p) == 2 and not l.startswith("#"):
            orig2gen.setdefault(p[1].strip(), p[0])
    txt = open("netlist_baked.v").read()
    inst, drv, icb = {}, {}, {}
    for mm in re.finditer(r"^\s*(\w+)\s*(?:#\((?:[^()]|\([^()]*\))*\))?\s*(\w+)\s*\(([^;]*)\);", txt, re.M):
        typ, name, body = mm.groups()
        pins = dict(re.findall(r"\.(\w+)\((\w+)\)", body))
        if typ == "ICBUF":
            icb[pins.get("O")] = pins.get("I")
            continue
        inst[name] = (typ, pins)
        for p, w in pins.items():
            if re.fullmatch(r"O[56]?|Q|O", p):
                drv[w] = (name, p)
    sig = []

    def add(label, w):
        if w and re.fullmatch(r"\w+", w):
            sig.append((label, w))

    for k in want:
        if k not in cells:
            sys.exit("trace_gen: no cell %s" % k)
        bel = cells[k]["attributes"].get("NEXTPNR_BEL", "")
        g = orig2gen.get(bel) or orig2gen.get(re.sub(r"5LUT$", "6LUT", bel))
        if g not in inst:
            sys.exit("trace_gen: %s (bel %s) not in the decoded netlist" % (k, bel))
        typ, pins = inst[g]
        short = k.split(".")[-1][-12:]
        for p in sorted(pins):
            w = pins[p]
            if re.fullmatch(r"A[1-6]", p):
                add("%s/%s" % (short, p), w)
                src = icb.get(w)
                if depth >= 2 and src in drv:
                    dn, dp = drv[src]
                    dt, dpins = inst[dn]
                    if dt.startswith("SLICE_LUT"):
                        for q in sorted(dpins):
                            if re.fullmatch(r"A[1-6]", q):
                                add("d%s:%s/%s" % (p, dn, q), dpins[q])
            elif re.fullmatch(r"O[56]", p):
                add("%s/OUT%s" % (short, p[1]), w)
    L = ["module trace_cov34;", "    integer tr_fd; initial tr_fd = $fopen(\"trace.log\", \"w\");"]
    seen = set()
    for i, (label, w) in enumerate(sig):
        if (label, w) in seen:
            continue
        seen.add((label, w))
        L.append("    always @(tb_ps.dut.%s) if ($time >= %d && $time <= %d) $fdisplay(tr_fd, \"TR t=%%0d %s=%%b\", $time, tb_ps.dut.%s);"
                 % (w, t0, t1, label, w))
    L.append("endmodule")
    print("trace_gen: %d signal(s) of %d cell(s), window %d..%d ps" % (len(seen), len(want), t0, t1))
    return L
