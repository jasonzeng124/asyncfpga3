#!/usr/bin/env python3
"""Own check of test_flatten_array on a v2 bench vector file (words=0 mems=2: input[512], output[512] per call) and a board
log's BENCHMEM dumps. Kernel from research/data/suite/dynsrc/test_flatten_array/test_flatten_array.c (as T182):
output[a][b][c] = input[a][B-b-1][C-c-1], A=4 B=8 C=16; input unchanged. usage: VEC LOG"""
import re, sys
A, B, C = 4, 8, 16; N = A * B * C
words = []
for ln in open(sys.argv[1]):
    ln = ln.split('//')[0].strip()
    words += [int(w, 16) for w in ln.split()]
assert len(words) % (2 * N) == 0, len(words)
calls = [(words[k:k + N], words[k + N:k + 2 * N]) for k in range(0, len(words), 2 * N)]
got = {}
for m in re.finditer(r"BENCHMEM batch=(\d+) mem=(\d+) n=(\d+) data=([0-9a-f,]+)", open(sys.argv[2]).read()):
    got[(int(m.group(1)), int(m.group(2)))] = [int(w, 16) for w in m.group(4).split(',') if w]
ok = 0
for j, (inp, out0) in enumerate(calls):
    exp_out = [0] * N
    for a in range(A):
        for b in range(B):
            for c in range(C):
                exp_out[a * 128 + b * 16 + c] = inp[a * 128 + (B - b - 1) * 16 + (C - c - 1)]
    gi, go = got.get((j, 0)), got.get((j, 1))
    bi = sum(x != y for x, y in zip(gi or [], inp)) if gi else None
    bo = sum(x != y for x, y in zip(go or [], exp_out)) if go else None
    good = gi is not None and go is not None and len(gi) == N and len(go) == N and bi == 0 and bo == 0
    ok += good
    print("call %d: input bad %s, output bad %s -> %s" % (j, bi, bo, "RIGHT" if good else "WRONG"))
print("own oracle: %d / %d calls right" % (ok, len(calls)))
