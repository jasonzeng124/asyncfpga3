#!/usr/bin/env python3
"""mkmon.py NETS_MAP OUT.v TSTOP_PS MAXN NAME... -- a monitor printing every change of the named routed-json nets
(tb_ps.dut.<wire> via nets.map) as 'MON t name value', up to MAXN lines per net, until TSTOP_PS."""
import sys
nm, out, tstop, maxn = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4])
names = sys.argv[5:]
m = {}
for l in open(nm):
    if l.startswith("#"): continue
    w, n = l.split(None, 1); m.setdefault(n.strip(), w)
L = ["module hang_mon;"]
for i, n in enumerate(names):
    if n not in m: sys.stderr.write("mkmon: no net %s\n" % n); continue
    w = m[n]
    L += ["  integer c%d = 0;" % i,
          "  always @(tb_ps.dut.%s) if ($time < %d && c%d < %d) begin c%d = c%d + 1; $display(\"MON %%0t %s %%b\", $time, tb_ps.dut.%s); end" % (w, tstop, i, maxn, i, i, n, w)]
L.append("endmodule")
open(out, "w").write("\n".join(L) + "\n")
