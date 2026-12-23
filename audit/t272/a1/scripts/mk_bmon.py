#!/usr/bin/env python3
"""mk_bmon.py NETLIST_BAKED CLASS_TSV OUT.v -- auditor: a monitor printing every change of every net crossing the
kernel boundary (kernel cell outputs read outside the kernel; non-kernel nets read by kernel cells), as
'BMON <time> <net> <value>'.  Same file for the whole netlist and any split (the boundary is gate level in both)."""
import sys
sys.path.insert(0, "/tmp/bot/t272/a1/scripts")
import aud_net
cells = aud_net.parse(sys.argv[1])
cls = {l.split("\t")[0]: l.split("\t")[1] for l in open(sys.argv[2])}
drv = {}
for c in cells:
    for p, n in aud_net.outs(c).items():
        drv[n] = c
def src(n):
    while n in drv and drv[n].typ == "ICBUF":
        n = drv[n].pins["I"]
    return n
K = {c.name for c in cells if cls.get(c.name) == "kernel"}
mon = set()
for c in cells:
    if c.typ == "ICBUF":
        continue
    for p, n in aud_net.ins(c).items():
        s = src(n)
        if s not in drv:
            continue
        d = drv[s].name
        if (c.name in K) != (d in K):
            mon.add(s)
mon = sorted(mon, key=lambda x: int(x[1:]))
with open(sys.argv[3], "w") as f:
    f.write("// auditor boundary monitor: %d nets\nmodule aud_bmon;\n" % len(mon))
    for n in mon:
        f.write("  always @(tb_ps.dut.%s) $display(\"BMON %%0t %s %%b\", $time, tb_ps.dut.%s);\n" % (n, n, n))
    f.write("endmodule\n")
print("boundary nets", len(mon), "kernel cells", len(K))
