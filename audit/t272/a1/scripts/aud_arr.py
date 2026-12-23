#!/usr/bin/env python3
"""aud_arr.py NETLIST_BAKED CLASS_TSV PRIMS NET... -- auditor: latest arrival (whole netlist, no async SR->Q) of nets / pins"""
import sys, re
sys.path.insert(0, "/tmp/bot/t272/a1/scripts"); import aud_net
cells = aud_net.parse(sys.argv[1]); cls = {l.split("\t")[0]: l.split("\t")[1] for l in open(sys.argv[2])}
DEF = {}
for m in re.finditer(r"module (\w+)\b(.*?)endmodule", open(sys.argv[3]).read(), re.S):
    d = {}
    for k, v in re.findall(r"\b(T[A-Z0-9]+)\s*=\s*(-?\d+)", m.group(2)): d.setdefault(k, int(v))
    DEF[m.group(1)] = d
drv = {}
for c in cells:
    for p, n in aud_net.outs(c).items(): drv[n] = (c, p)
CLK = [c.pins["O"] for c in cells if c.typ == "BUFGCTRL"][0]
def icd(n):
    d = 0
    while n in drv and drv[n][0].typ == "ICBUF": d += int(drv[n][0].par.get("D", "0")); n = drv[n][0].pins["I"]
    return d
def src(n):
    while n in drv and drv[n][0].typ == "ICBUF": n = drv[n][0].pins["I"]
    return n
memo = {}; sys.setrecursionlimit(1000000); INF = float("inf")
def a(n):
    d = icd(n); s = src(n)
    if s not in memo:
        memo[s] = None
        if s not in drv: v = None
        else:
            c, p = drv[s]
            if c.typ in ("PSEUDO_GND", "PSEUDO_VCC"): v = None
            elif cls.get(c.name) in ("kernel", "loop", "latch", "ram/dsp"): v = INF
            elif c.typ == "SLICE_FFX": v = icd(c.pins["CK"]) + int(c.par.get("TCKQ", "100")) if src(c.pins["CK"]) == CLK else INF
            elif c.typ == "PS7_PS7": v = icd(c.pins["MAXIGP0ACLK"]) + 100
            elif c.typ in ("SLICE_LUTX", "SELMUX2_1", "CARRY4"):
                v = None
                for ip, inet in aud_net.ins(c).items():
                    x = a(inet)
                    if x is None: continue
                    k = "T%s%s" % (ip, p); dl = int(c.par[k]) if k in c.par else DEF.get(c.typ, {}).get(k)
                    if dl is None: continue
                    v = x + dl if v is None else max(v, x + dl)
            else: v = INF
        memo[s] = v
    v = memo[s]; return None if v is None else v + d
for n in sys.argv[4:]:
    print(n, a(n))
