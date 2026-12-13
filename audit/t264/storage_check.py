#!/usr/bin/env python3
"""T264: rule 1 under fusion, checked on the EMITTED netlist (not via bdc's own link_sites): every data input of every fused
region instance (bdc_fused_*: .e<k>_data(NET)) must be the data_out of a storage cell (bd_link / bd_pipe / any cell whose
port is data_out / d_data_out), unless NET is a constant (assign NET = <literal>).  Prints per file the region inputs, how
many are fed by storage, by a constant, and every other one with the instance / port that drives it.
usage: storage_check.py DUT.v..."""
import re, sys
for path in sys.argv[1:]:
    t = open(path).read()
    body = t[t.rfind("\nmodule "):] if "\nmodule " in t else t       # the kernel module is emitted last
    insts = re.findall(r"^\s*(\w+)\s*(?:#\((?:[^()]|\([^()]*\))*\))?\s*(\w+)\s*\(((?:[^;])*?)\);", body, re.M)
    drv = {}
    for mod, inst, conn in insts:
        for port, net in re.findall(r"\.(\w+)\(\s*([\w$]+)\s*\)", conn):
            drv.setdefault(net, []).append((mod, inst, port))
    consts = set(re.findall(r"assign\s+(\w+)\s*=\s*\d+'[hbd][0-9a-fA-F_xz]+\s*;", body))
    alias = dict(re.findall(r"assign\s+(\w+)\s*=\s*(\w+)\s*;", body))
    def is_const(n, k=0):                 # an assign chain that ends in a literal (bdc's source literals: not latched)
        return n in consts or (k < 20 and n in alias and is_const(alias[n], k + 1))
    n = st = cst = 0; bad = []
    for mod, inst, conn in insts:
        if not mod.startswith("bdc_fused_"): continue
        for port, net in re.findall(r"\.(e\d+_data)\(\s*([\w$]+)\s*\)", conn):
            n += 1
            ds = [d for d in drv.get(net, []) if d[1] != inst]
            if any(p in ("data_out", "d_data_out") or (m.startswith(("bd_link", "bd_pipe")) and p.startswith("data_out")) for m, _, p in ds):
                st += 1
            elif is_const(net):
                cst += 1
            else:
                bad.append("%s.%s<-%s" % (inst, port, ",".join("%s:%s.%s" % d for d in ds) or "?" ))
    print("%s region_inputs=%d storage=%d const=%d NO-STORAGE=%d %s" % (path, n, st, cst, len(bad), " ".join(bad[:6])))
