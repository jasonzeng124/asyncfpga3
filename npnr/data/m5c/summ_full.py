#!/usr/bin/env python3
"""summ_full.py FILE... -- one line per (round, corner, build) of full_cmp.sh outputs: runs matched, runs with a checked
row differing per kind (base / sens / scaled), sizes.vh and negative_sized.tsv verdicts, C++ CPU; then the merges."""
import re, sys
for p in sys.argv[1:]:
    cur = None
    for ln in open(p):
        m = re.match(r"== (\S+) (slow|fast) (\S+) rc=(\d+) ([\d.]+) s wall ([\d.]+) user ([\d.]+) sys", ln)
        if m:
            if cur: print(cur)
            cur = "%-16s %-4s %-6s cpu %6.1f s" % (m.group(1), m.group(2), m.group(3), float(m.group(6)) + float(m.group(7)))
            continue
        if ln.startswith("== ") and (" merged " in ln or "dip gate" in ln):
            if cur: print(cur); cur = None
            print("   " + ln.strip()[3:])
            continue
        if cur is None:
            continue
        m = re.match(r"runs: python (\d+), c\+\+ (\d+), matched (\d+)", ln)
        if m: cur += " | runs py %s c++ %s matched %s" % m.groups()
        m = re.match(r"by run kind.*?: (.*)", ln)
        if m:
            d = dict((k, (int(n), int(b))) for k, n, b in re.findall(r"(\w+) (\d+) run\(s\), (\d+) with", m.group(1)))
            cur += " | differing: " + ", ".join("%s %d/%d" % (k, d[k][1], d[k][0]) for k in ("base", "sens", "scaled") if k in d)
        if ln.startswith("sizes.vh"): cur += " | sizes " + ln.split()[1]
        if ln.startswith("negative_sized"): cur += " | neg " + ln.split()[1].rstrip(":")
    if cur: print(cur)
