#!/usr/bin/env python3
"""mkvec_complexdiv.py OUT.hex -- complexdiv's bench vectors (2 calls of 1000 elements), through research/tools/suite/
memvec.py (the layout from build/frontend/complexdiv's handshake signature).  Expected values are NOT made here:
research/tools/suite/oracle_mem.sh computes them from Dynamatic's C (ORACLE_UBCHECK=1 checks every call is UB-free).
The kernel takes the |b_r| >= |b_i| branch on abs() (llvm.abs, the intrinsic step 4i rewrites), so the vectors are
dense in ties and near-ties of |b_r| and |b_i| with every sign combination; a wrong abs (e.g. ones' complement) moves
an element to the other branch, whose answer differs when |b_r| != |b_i| (b_r = 4, b_i = -5: 1 / 9 vs 0 / -5 forms).
Excluded: b_r = b_i = 0 (a divide by zero) and INT_MIN (abs(INT_MIN) is UB in C); |values| < 2^29 keeps every product
and sum inside int (r is -1, 0 or 1 on both branches).
Call 0: b_r, b_i in [-40, 40] (ties in about 1 of 40), a_r, a_i in [-100000, 100000].
Call 1: every 4th element a forced tie |b_r| = |b_i| (signs rotating), the rest b in [-4096, 4096], a in [-2^28, 2^28]
        (quotients up to ~2^16: few zero answers); elements 0..9 hold b_r = 0 / b_i = 0 / +-1 / 4096 / 2^28 cases."""
import os, random, subprocess, sys
R = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", ".."))
rng = random.Random(1222)
def call0():
    br, bi = [], []
    while len(br) < 1000:
        x, y = rng.randint(-40, 40), rng.randint(-40, 40)
        if x == 0 and y == 0:
            continue
        br.append(x); bi.append(y)
    ar = [rng.randint(-100000, 100000) for _ in range(1000)]
    ai = [rng.randint(-100000, 100000) for _ in range(1000)]
    return ai, ar, bi, br
def call1():
    M, B = 1 << 28, 4096
    br, bi = [], []
    fixed = [(0, 7), (7, 0), (0, -B), (-B, 0), (1, -1), (-1, 1), (B, -B), (-B, B - 1), (M, -M), (-M, M - 1)]
    for i in range(1000):
        if i < len(fixed):
            x, y = fixed[i]
        elif i % 4 == 0:
            m = rng.randint(1, B); s = (i // 4) % 4
            x, y = (m if s & 1 else -m), (m if s & 2 else -m)
        else:
            x, y = rng.randint(-B, B), rng.randint(-B, B)
            if x == 0 and y == 0:
                x = 3
        br.append(x); bi.append(y)
    ar = [rng.randint(-M, M) for _ in range(1000)]
    ai = [rng.randint(-M, M) for _ in range(1000)]
    return ai, ar, bi, br
spec = []
for ai, ar, bi, br in (call0(), call1()):
    L = lambda v: "list:" + ",".join(str(x) for x in v)
    spec.append(";a_i=%s;a_r=%s;b_i=%s;b_r=%s;c_i=const:0x5a5a5a5a;c_r=const:0x3c3c3c3c" % (L(ai), L(ar), L(bi), L(br)))
cmd = [sys.executable, os.path.join(R, "research/tools/suite/memvec.py"), "complexdiv", "-o", sys.argv[1]]
for s in spec:
    cmd += ["--call", s]
subprocess.run(cmd, check=True)
