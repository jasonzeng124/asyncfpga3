#!/usr/bin/env python3
"""mkmon_split.py NETS_MAP NETLIST_SPLIT OUT.v TSTOP_PS MAXN NAME... -- as mkmon.py, for gsplit's netlist: a net that is
gate level or driven out of the model is read as tb_ps.dut.nX; an interior net only the model holds as tb_ps.dut.m_nX."""
import re, sys
nm, nl, out, tstop, maxn = sys.argv[1], sys.argv[2], sys.argv[3], int(sys.argv[4]), int(sys.argv[5])
names = sys.argv[6:]
m = {}
for l in open(nm):
    if l.startswith("#"): continue
    w, n = l.split(None, 1); m.setdefault(n.strip(), w)
txt = open(nl).read()
L = ["module hang_mon_split;"]
for i, n in enumerate(names):
    if n not in m: sys.stderr.write("no net %s\n" % n); continue
    w = m[n]
    drv = re.search(r"assign %s = |\.\w+\(%s\)\);|\.O6?\(%s\)|\.Q\(%s\)" % ((w,) * 4), txt)
    ref = w if (drv and not re.search(r"reg m_%s\b" % w, txt)) or re.search(r"assign %s = mo_" % w, txt) else "m_" + w
    if ref.startswith("m_") and not re.search(r"reg %s\b" % ref, txt): ref = w
    L += ["  integer c%d = 0;" % i,
          "  always @(tb_ps.dut.%s) if ($time < %d && c%d < %d) begin c%d = c%d + 1; $display(\"MON %%0t %s[%s] %%b\", $time, tb_ps.dut.%s); end"
          % (ref, tstop, i, maxn, i, i, n, ref, ref)]
L.append("endmodule")
open(out, "w").write("\n".join(L) + "\n")
