#!/usr/bin/env python3
"""replay.py BUILD_DIR [STA_JSON] -- the check that the GLS and dyn_sta.py charge a path the SAME delay: dyn_sta.py's
critical path (edge.sh's sta_meas_gls.json: arc by arc at the GLS's band) looked up arc by arc in the GLS's
netlist_baked.v (decoded from the bits; names via the nextpnr routed JSON's NEXTPNR_BEL and gls/names.map): clk->Q =
the launching SLICE_FFX's TCKQ, a net = the ICBUF D on the sink pin's wire, a cell arc = the cell's T<in><out>
parameter, setup = the capturing flop's TSU. Prints both columns and their sums. Diagnosis only."""
import json
import os
import re


def unesc(x):
    """an SDF instance name -> the routed JSON's (one level of backslash escapes removed)"""
    return re.sub(r"\\(.)", r"\1", x)
import sys


def main():
    b = sys.argv[1]
    sj = sys.argv[2] if len(sys.argv) > 2 else b + "/edge_suite/sta_meas_gls.json"
    crit = json.load(open(sj))["crit"]
    rj = b + "/gls/san_routed.json"      # gls_build.sh's sanitize_names.py copy (the names xray.sdf carries)
    if not os.path.exists(rj):
        rj = b + "/route/dynsil_top_routed.json"
    m = list(json.load(open(rj))["modules"].values())[0]
    bel = {cn: c["attributes"].get("NEXTPNR_BEL") for cn, c in m["cells"].items()}
    c_of = {}
    for ln in open(b + "/gls/names.map"):
        if not ln.startswith("#"):
            c, _, o = ln.strip().partition(" ")
            c_of[o] = c
    inst, icd = {}, {}
    for ln in open(b + "/gls/netlist_baked.v"):
        mm = re.match(r"\s*(\w+)\s+#\((.*?)\)\s+(c_\d+)\s+\((.*)\);", ln)
        if mm:
            params = dict(re.findall(r"\.(\w+)\(([^)]*)\)", mm.group(2)))
            pins = dict(re.findall(r"\.(\w+)\(([^)]*)\)", mm.group(4)))
            inst[mm.group(3)] = (mm.group(1), params, pins)
            continue
        mm = re.match(r"\s*ICBUF #\(\.D\((\d+)\)\) ic_\d+ \(\.I\(\w+\), \.O\((w\d+)\)\);", ln)
        if mm:
            icd[mm.group(2)] = int(mm.group(1))

    def cname(i):
        i = unesc(i)
        bb = bel.get(i)
        if bb is None:
            return None
        # nextpnr's BEL for a LUT is SLICE_X/A6LUT; fasm2net names the cell by the same BEL
        return c_of.get(bb)
    tot_s = tot_g = 0.0
    prev = None
    print("%9s %9s  %-6s %s" % ("dyn_sta", "GLS", "kind", "arc"))
    for i, pin, w, kind in crit:
        pin = "D" + pin if pin.isdigit() else pin        # SELMUX2_1's bare-digit data pins (gen.py's rename)
        c = cname(i)
        g = None
        if c is not None and c in inst:
            typ, params, pins = inst[c]
            if kind == "clk->Q":
                g = int(params.get("TCKQ", "nan"))
            elif kind == "net":
                wn = pins.get(pin)
                g = icd.get(wn) if wn else None
                if g is None and wn and wn.startswith("n") and w == 0.0:
                    g = 0                                    # a site-internal connection: no ICBUF, no wire
            elif kind == "setup":
                g = int(params.get("TSU", "nan"))
            elif kind == "cell" and prev is not None:
                key = "T%s%s" % (prev[1], pin)
                g = int(params[key]) if key in params else None
        tot_s += w
        tot_g += g if g is not None else float("nan")
        print("%9.1f %9s  %-6s %s/%s %s" % (w, "?" if g is None else g, kind, (c or "?"), pin, unesc(i)[-50:]))
        prev = (i, pin)
    print("sum: dyn_sta %.1f ps, GLS netlist %.1f ps" % (tot_s, tot_g))


if __name__ == "__main__":
    main()
