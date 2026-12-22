#!/usr/bin/env python3
"""fold64_carry.py VEC.hex -- for kernels/fold64's vectors, the longest carry-propagation run each 64-bit adder and the
64-bit compare actually see over every iteration of every call (event-driven GLS only exercises the run the operands
make). A run = a carry generated at bit i that ripples through bits i+1..j (propagate a_k ^ b_k = 1); its length j - i
is what sets the add's delay on a CARRY4 chain. The compare acc < x is taken as acc + ~x + 1 (propagate a_k == x_k)."""
import sys
M = (1 << 64) - 1
def longest_run(a, b, cin=0):
    best, c, run = 0, cin, (0 if not cin else 1)
    for k in range(64):
        ak, bk = (a >> k) & 1, (b >> k) & 1
        g, p = ak & bk, ak ^ bk
        if g:
            run = 1                       # a new carry starts here
        elif p and c:
            run += 1                      # it ripples on
        else:
            run = 0
        c = g | (p & c)
        best = max(best, run)
    return best
res = {"add1 acc+(x^(acc<<7))": [], "cmp acc<x": [], "add2 acc+(x>>3)": []}
calls = []
for ln in open(sys.argv[1]):
    w = ln.split()
    if len(w) < 2: continue
    lo, hi = int(w[0], 16), int(w[1], 16)
    v = (hi << 32) | lo
    x = v; acc = 0x0123456789ABCDEF; n = x & 255
    worst = {k: 0 for k in res}
    for i in range(n):
        b = x ^ ((acc << 7) & M)
        worst["add1 acc+(x^(acc<<7))"] = max(worst["add1 acc+(x^(acc<<7))"], longest_run(acc, b))
        acc = (acc + b) & M
        worst["cmp acc<x"] = max(worst["cmp acc<x"], longest_run(acc, (~x) & M, 1))
        if acc < x:
            worst["add2 acc+(x>>3)"] = max(worst["add2 acc+(x>>3)"], longest_run(acc, x >> 3))
            acc = (acc + (x >> 3)) & M
        x = x ^ (x >> 11)
    r = (acc ^ (acc >> 32)) & 0xFFFFFFFF
    calls.append((w[0], w[1], n, worst, r))
print("call (lo hi)            trips  longest carry run (bits of 64): add1 / cmp / add2   result")
for lo, hi, n, wst, r in calls:
    print("%s %s  %5d   %3d / %3d / %3d   %08x" % (lo, hi, n, *wst.values(), r))
allw = {k: max(c[3][k] for c in calls) for k in res}
print("max over all calls:", ", ".join("%s %d" % kv for kv in allw.items()))
