#!/usr/bin/env python3
"""Compare the BENCHMEM lines (ps7_bench.v +MEMDUMP=1: memory contents read back after each batch) of an RTL run.log with
my oracle's expected arrays (call=C mem=M data=...). Prints per-call lines and a final verdict line."""
import re, sys
log, exp = sys.argv[1], sys.argv[2]
want = {}
for l in open(exp):
    m = re.match(r'call=(\d+) mem=(\d+) data=(\S+)', l)
    if m: want[(int(m.group(1)), int(m.group(2)))] = [int(x, 16) for x in m.group(3).split(',')]
got = {}; raw = []
for l in open(log, errors='replace'):
    if 'BENCHMEM' in l:
        raw.append(l.strip())
        b = re.search(r'batch=(\d+)', l); mm = re.search(r'mem=(\d+)', l)
        d = re.search(r'data=(\S+)', l)
        if b and mm and d:
            got[(int(b.group(1)), int(mm.group(1)))] = [int(x, 16) for x in d.group(1).split(',') if x]
if not raw: print("NO BENCHMEM LINES"); print("VERDICT NONE"); sys.exit()
if not got: print("unparsed BENCHMEM format, first line:", raw[0][:200]); print("VERDICT UNPARSED"); sys.exit()
bad = 0
for key in sorted(want):
    g = got.get(key); ok = g is not None and g[:len(want[key])] == want[key]
    bad += not ok
    print(f"call={key[0]} mem={key[1]} {'OK' if ok else 'WRONG'} want={','.join('%08x' % x for x in want[key])} got={','.join('%08x' % x for x in g) if g else None}")
print(f"VERDICT {'PASS' if bad == 0 else 'FAIL'} {len(want) - bad}/{len(want)} arrays")
