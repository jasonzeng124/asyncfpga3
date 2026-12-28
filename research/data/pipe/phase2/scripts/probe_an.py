#!/usr/bin/env python3
"""probe_an.py TOPV PROBELOG -- structure (regions, links) of a pipe form and its probed handshake timing (helper pipe)."""
import re, statistics as st, sys
t = open(sys.argv[1]).read()
m0 = re.search(r"module (bdc_\w+) #", t[t.index("module bdc_"):])
mods = [m.start() for m in re.finditer(r"^module ", t, re.M)]
body = t[t.rindex("\nmodule bdc_", 0, t.index("_top (")):t.index("_top (")]
for m in re.finditer(r"bdc_fused_(\w+) #\([^;]*?\) (\w+) \((.*?)\);", body, re.S):
    c = dict(re.findall(r"\.(\w+)\((\w+)\)", m.group(3)))
    print("#  region %-8s in %s out %s" % (m.group(2), " ".join(v for k, v in c.items() if k.endswith('_req') and k != 'z_req'), c.get('z_req')))
for m in re.finditer(r"(bd_pipe|bd_link) #\(([^;]*?)\) (\w+) \((.*?)\);", body, re.S):
    c = dict(re.findall(r"\.(\w+)\(([\w']+)\)", m.group(4)))
    n = re.search(r"\.N\((\d+)\)", m.group(2))
    print("#  link %-14s N=%-2s %s -> %s" % (m.group(3), n.group(1) if n else 1, c.get('req_in'), c.get('req_out')))
for m in re.finditer(r"(bd_\w+) (?:#\([^;]*?\) )?(u\w+) \((.*?)\);", body, re.S):
    if m.group(1) in ("bd_pipe", "bd_link"):
        continue
    c = dict(re.findall(r"\.(\w+)\(([\w'{}, ]+)\)", m.group(3)))
    print("#  %s %s %s" % (m.group(1), m.group(2), " ".join("%s=%s" % (k, v) for k, v in c.items() if 'req' in k)))
out = open(sys.argv[2]).read()
rise = {int(a): int(b) for a, b in re.findall(r"STT call=(\d+) out_rise=(\d+)", out)}
t0, t1 = rise[16], rise[40]; per = (t1 - t0) / 24
ev = {}
for m in re.finditer(r"^EV (\S+) (\d+) (\S)", out, re.M):
    ev.setdefault(m.group(1), []).append((int(m.group(2)), m.group(3)))
print("period %.0f ps" % per)
rows = []
for k, e in ev.items():
    e = [x for x in e if t0 <= x[0] <= t1]
    hi, lo, off = [], [], []
    for (ta, va), (tb, vb) in zip(e, e[1:]):
        (hi if va == "1" else lo).append(tb - ta)
        if va == "1":
            off.append((ta - t0) % per)
    if hi and lo:
        rows.append((st.median(off), k, st.mean(hi), st.mean(lo), len(hi)))
for off, k, h, l, n in sorted(rows):
    print("%-14s rise@+%6.0f  high %6.0f  low %6.0f  n=%d" % (k, off, h, l, n))
