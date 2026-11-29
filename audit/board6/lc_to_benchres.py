#!/usr/bin/env python3
"""lc_to_benchres.py (audit): turn a loop_cost raw log's FIXED-mode section ('op0=A op1=B, N=n' then 'odata=R sig=S')
into one BENCHRES-form line for t195/scalar_check.py (own oracle; the signature fold over the N runs is checked too).
    lc_to_benchres.py RAW.log > OUT.log"""
import re, sys
t = open(sys.argv[1]).read()
m = re.search(r"FIXED-mode repeatability: op0=(\d+) op1=(\d+), N=(\d+)", t)
r = re.search(r"completed=(\d+) latmin=(\d+) latmax=(\d+) cyc\s+prepcyc=\d+\s+odata=(\d+) sig=0x([0-9a-f]+)", t)
if not (m and r):
    sys.exit("no FIXED-mode section in " + sys.argv[1])
a, b, n = (int(x) for x in m.groups())
print("BENCHRES batch=0 fclk_ps=12000 mode=0 op0=%08x op1=%08x n=%d completed=%s cycles=0 prepcyc=0 latmin=%s latmax=%s "
      "sig=%s odata=%08x mism_st=2 ill=00000000 ill_tr=0:0->0 ill_rtz=0 ill_cycles=0 fsm=00000f00 t=0 DONE" % (a & 0xFFFFFFFF, b & 0xFFFFFFFF, n, r.group(1), r.group(2), r.group(3), r.group(5),
                                         int(r.group(4)) & 0xFFFFFFFF))
