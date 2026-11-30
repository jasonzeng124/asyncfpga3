#!/usr/bin/env python3
"""T229 (audit, own code): per-call verdicts of a collatz64 bench log (BENCHRES lines) against the C (64-bit n =
op0 | op1 << 32; steps until n == 1; the 32-bit return). Prints calls right, transactions completed / issued, and every
completed transaction whose value differs from the C's.
usage: c64_steps.py LOG"""
import re, sys
def steps(n):
    s = 0
    while n != 1:
        n = n >> 1 if n % 2 == 0 else (3 * n + 1) & ((1 << 64) - 1)
        s += 1
    return s & 0xffffffff
right = comp = iss = 0; wrong = []; calls = 0
for l in open(sys.argv[1]):
    m = re.search(r'BENCHRES batch=(\d+) .*op0=([0-9a-f]+) op1=([0-9a-f]+) n=(\d+) completed=(\d+) .*odata=([0-9a-f]+) .* (DONE|HANG)', l)
    if not m: continue
    calls += 1; b, o0, o1, n, c, od, st = m.groups(); n, c = int(n), int(c)
    exp = steps(int(o0, 16) | (int(o1, 16) << 32)); comp += c; iss += n
    if c > 0 and int(od, 16) != exp: wrong.append("call %s: got 0x%s, C 0x%x (completed %d of %d)" % (b, od, exp, c, n))
    if st == 'DONE' and c == n and int(od, 16) == exp: right += 1
print("calls %d, right %d; transactions completed %d / %d; wrong values: %s" % (calls, right, comp, iss, "; ".join(wrong) if wrong else "none"))
