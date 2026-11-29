#!/usr/bin/env python3
"""summarize.py (audit T205): last monitor readings of a GLS log -- per RAM: clock min high / low / period and the
setup side (last pin change before a clock rise, minus prjxray's setup check: ADDR 566, DI 737, WE 532 ps -- the SDF's
constant triples); the thinnest steers; latch / steer violations; BENCHRES count.
    python3 -I summarize.py GLS_LOG"""
import re
import sys

L = open(sys.argv[1]).read().splitlines()
su = {"ADDR": 566, "DI": 737, "WE": 532}
clk, setup, steer = {}, {}, {}
for l in L:
    if l.startswith("RAMCLKMON"):
        w = l.split(); clk[w[3]] = dict(x.split("=") for x in w[4:] if "=" in x)
    elif l.startswith("RAMSETUPMON"):
        w = l.split(); setup[w[3]] = {k.split("_")[0]: int(v) for k, v in (x.split("=") for x in w[4:] if "=" in x and x.split("=")[1].lstrip("-").isdigit())}
    elif l.startswith("STEERMON t="):
        m = re.search(r"udut\.(\S+) rises=(\d+) min_rise_margin_ps=(-?\d+) violations=(\d+)", l)
        if m:
            steer[m.group(1)] = (int(m.group(3)), int(m.group(2)), int(m.group(4)))
print("BENCHRES lines %d; HANG %d; STEERMON VIOLATION lines %d; LATCHMON with violations %d" % (
    sum(l.startswith("BENCHRES") for l in L), sum("HANG" in l for l in L), sum("STEERMON VIOLATION" in l for l in L),
    sum(1 for l in L if l.startswith("LATCHMON") and re.search(r"violations=[1-9]", l))))
for r in sorted(clk):
    c = clk[r]
    s = setup.get(r, {})
    print("%-22s rises %6s  clock min high %6s  min low %6s  min period %6s ps | setup slack %s" % (
        r, c["rises"], c["min_high_ps"], c["min_low_ps"], c["min_period_ps"],
        ", ".join("%s %+d" % (g, s[g] - su[g]) for g in sorted(s) if s[g] < 10 ** 8)))
th = sorted(steer.items(), key=lambda kv: kv[1][0])[:4]
print("thinnest steers (min rise margin ps, rises, violations): " + "; ".join("%s %d (%d, %d)" % (k, *v) for k, v in th))
