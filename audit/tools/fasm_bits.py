#!/usr/bin/env python3
"""Canonical single-bit feature set of a FASM file (audit's own; no prjxray import).
'X[hi:lo] = N'b..' / N'h.. / N'd..' -> X[i] for every set bit; 'X[i]' and bare 'X' kept; '= 0' dropped.
usage: fasm_bits.py A.fasm B.fasm   -> counts of features only in A / only in B (first few listed)"""
import re, sys
R = re.compile(r"^\s*([^\s\[=#]+)(?:\[(\d+)(?::(\d+))?\])?\s*(?:=\s*(\d+)'([bhd])([0-9a-fA-F_xX]+))?\s*(?:#.*)?$")
def bits(path):
    s = set()
    for ln in open(path):
        ln = ln.split('#')[0].strip()
        if not ln:
            continue
        m = R.match(ln)
        if not m:
            raise SystemExit("unparsed: " + ln)
        name, hi, lo, w, base, val = m.groups()
        if val is None:
            s.add(name if hi is None else "%s[%s]" % (name, hi))
            continue
        v = int(val.replace('_', ''), {'b': 2, 'h': 16, 'd': 10}[base])
        lo_i = int(lo) if lo is not None else (int(hi) if hi is not None else 0)
        for i in range(int(w)):
            if (v >> i) & 1:
                s.add("%s[%d]" % (name, lo_i + i) if hi is not None else (name if int(w) == 1 else "%s[%d]" % (name, i)))
    return s
a, b = bits(sys.argv[1]), bits(sys.argv[2])
print("features: A %d, B %d; only in A %d, only in B %d" % (len(a), len(b), len(a - b), len(b - a)))
for x in sorted(a - b)[:8]: print("  A only:", x)
for x in sorted(b - a)[:8]: print("  B only:", x)
