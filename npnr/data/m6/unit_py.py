#!/usr/bin/env python3
"""unit_py.py rng K | fsum N | stats N -- the CPython side of race_cli's unit checks (hex floats)"""
import random, sys, statistics as st
mode = sys.argv[1]; k = int(sys.argv[2])
if mode == "rng":
    r = random.Random(12345)
    for _ in range(k): print(r.random().hex())
    g = random.Random(12345)
    for _ in range(k): print(g.gauss(0, 1).hex())
elif mode == "fsum":   # writes the inputs to fsum_in.txt, the expected outputs to stdout
    r = random.Random(7)
    with open("fsum_in.txt", "w") as f:
        for _ in range(k):
            n = r.randint(1, 40)
            xs = [1 + 0.126 * r.gauss(0, 1) for _ in range(n)]
            if r.random() < 0.1:
                xs = [r.choice([1e16, -1e16, 1.0, 1e-16, 3.0, -2.5]) * r.random() for _ in range(n)]
            f.write(" ".join(x.hex() for x in xs) + "\n")
            print((sum(xs) / len(xs)).hex())
elif mode == "stats":
    r = random.Random(11)
    with open("stats_in.txt", "w") as f:
        for i in range(k):
            n = r.choice([1, 2, 3, 10, 1000, 20000])
            mu = r.choice([0, 5, 300, 747, -50, 1e-9, 1e6]); sd = r.choice([0, 1e-3, 1, 59, 86, 1e5])
            xs = [mu + sd * r.gauss(0, 1) for _ in range(n)]
            if i % 7 == 0:
                xs = [float(int(x)) for x in xs]
            if i % 13 == 0 and n > 2:   # z exactly at 4.5: mean 4.5 sd   (x = 0 and 9 sd... two points a, b: mean (a+b)/2, sd |a-b|/2)
                xs = [0.0] * (n // 2) + [9.0] * (n // 2)
            f.write(" ".join(x.hex() for x in xs) + "\n")
            m, s = st.mean(xs), st.pstdev(xs)
            from fractions import Fraction as Fr
            em = sum(Fr(x) for x in xs) / len(xs); ev = sum((Fr(x) - em) ** 2 for x in xs) / len(xs)
            # sign of mean - 4.5 sd, exactly
            a = em; zsd2 = Fr(81, 4) * ev
            c = (-1 if a < 0 else (0 if a * a == zsd2 else (-1 if a * a < zsd2 else 1))) if not (a < 0) else -1
            if a >= 0: c = -1 if a * a < zsd2 else (0 if a * a == zsd2 else 1)
            # floor(mean - 4.5 sd): search
            import math
            fl = math.floor(m - 4.5 * s)
            def ge(mm):   # mean - mm >= 4.5 sd
                A = em - mm
                return A >= 0 and A * A >= zsd2
            while not ge(fl): fl -= 1
            while ge(fl + 1): fl += 1
            print(m.hex(), s.hex(), c, fl)
