#!/usr/bin/env python3
"""pick_wide.py > col_wide.hex -- a collatz vector file whose trajectories reach the HIGH bits of the 32-bit datapath,
for the question "is the GLS edge on the suite's vectors (research/data/eventgraph/gate/col18.hex, every n <= 0xffff)
short only because their data never sensitizes the long carry paths STA charges?".

Only CHOOSES arguments (deterministic: random.Random(20261202)); the expected answers come from the C
(research/tools/dynsil/oracle.sh) and the cycle counts from research/tools/suite/dynamatic_est.py, never from this
model. Kept: n whose trajectory (C semantics, 32-bit signed, n >> 1 on even, 3n + 1 on odd) reaches 1 within MAXSTEP
steps without leaving [1, 2^31) -- a call that overflows loops forever in the C too. Chosen: 4 n of the form 2^k - 1
(the longest carry chain through 3n + 1 at the first step) and 12 random n whose trajectory peaks are spread over
[2^24, 2^31), 3 per octave band [2^24, 2^27), [2^27, 2^29), [2^29, 2^30), [2^30, 2^31). Two words per line (the
bench's format; the second word unused)."""
import random

MAXSTEP = 700


def traj(n):
    peak, s = n, 0
    while n != 1:
        if s > MAXSTEP:
            return None
        n = n >> 1 if n % 2 == 0 else 3 * n + 1
        if n >= 1 << 31 or n < 1:
            return None
        peak = max(peak, n)
        s += 1
    return peak, s


def main():
    rng = random.Random(20261202)
    out = []
    for k in range(31, 1, -1):
        t = traj((1 << k) - 1)
        if t and len([1 for _ in out]) < 4:
            out.append(((1 << k) - 1, t))
    bands = [(1 << 24, 1 << 27), (1 << 27, 1 << 29), (1 << 29, 1 << 30), (1 << 30, 1 << 31)]
    for lo, hi in bands:
        got = 0
        while got < 3:
            n = rng.randrange(1 << 16, 715827882)
            t = traj(n)
            if t and lo <= t[0] < hi and all(n != o[0] for o in out):
                out.append((n, t))
                got += 1
    for n, (peak, s) in out:
        print("%08x 00000000" % n)
    import sys
    for n, (peak, s) in out:
        sys.stderr.write("n=%#010x peak=%#010x steps(model)=%d\n" % (n, peak, s))


if __name__ == "__main__":
    main()
