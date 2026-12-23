#!/usr/bin/env python3
"""auditor c4: prime(n) oracle from kernels/prime/prime.c read by hand (uint = 32-bit, i*i wraps), one line per vector."""
import sys
M = 0xFFFFFFFF
def prime(n):
    if n % 2 == 0:
        return 1 if n == 2 else 0
    i = 3
    while (i * i) & M <= n:
        if n % i == 0:
            return 0
        i = (i + 2) & M
    return 1 if n > 1 else 0
for ln in open(sys.argv[1]):
    if ln.startswith("//") or not ln.strip():
        continue
    lo, hi = (int(x, 16) for x in ln.split()[:2])
    print("%08x" % prime(lo))
