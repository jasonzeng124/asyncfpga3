#!/usr/bin/env python3
"""cone_mon.py NETLIST NET DEPTH T0 T1 OUT.v -- a monitor printing every change, in [T0, T1] ps, of the nets in the
fan-in cone of NET (top-level net name) to DEPTH cells, walking back through ICBUFs and cells (outputs = n*/P*/... nets
a cell drives). For finding where two simulators first diverge."""
import re, sys
nl, net0, depth, t0, t1, out = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4]), int(sys.argv[5]), sys.argv[6]
drv = {}      # net -> (inst, type, [input nets])
inst_re = re.compile(r"^\s*(\w+)\s*(?:#\((.*?)\))?\s+(\w+)\s*\((.*)\);\s*$")
OUTP = re.compile(r"^(O|O5|O6|Q|P\d+|PCOUT\d+|ACOUT\d+|BCOUT\d+|CO\d|O\d|DOADO\d+|DOPADOP\d+|Y|OUT)$")
for l in open(nl):
    m = inst_re.match(l)
    if not m or m.group(1) in ("module", "assign", "wire", "reg"):
        continue
    conns = re.findall(r"\.(\w+)\(([^()]*)\)", m.group(4))
    ins = [n.strip() for p, n in conns if not OUTP.match(p) and re.match(r"^[\w\[\]]+$", n.strip())]
    for p, n in conns:
        if OUTP.match(p) and n.strip():
            drv[n.strip()] = (m.group(3), m.group(1), ins)
seen, front = {net0}, [net0]
for d in range(depth):
    nf = []
    for n in front:
        if n in drv:
            for i in drv[n][2]:
                if i not in seen and not i.startswith("1'"):
                    seen.add(i); nf.append(i)
    front = nf
nets = sorted(seen)
L = ["`timescale 1ps/1ps", "module conemon;"]
for n in nets:
    L.append('  always @(tb_ps.dut.%s) if ($time >= %d && $time <= %d) $display("CM %%0t %s %%b", $time, tb_ps.dut.%s);' % (n, t0, t1, n, n))
L.append("endmodule")
open(out, "w").write("\n".join(L) + "\n")
print("cone_mon: %d nets, %d drivers known" % (len(nets), len(drv)))
