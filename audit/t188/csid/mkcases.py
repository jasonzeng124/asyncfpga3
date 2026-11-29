# T188: test inputs for quadrec (x, n as 32-bit patterns, unsigned decimal). Own script.
import random
R = random.Random(188)
M = 1 << 32
xs = [0, 1, 2, 3, 42, 0x7FFFFFFF, 0x80000000, 0xFFFFFFFF, 0xFFFFFFFE, 0x80000001, 0x6A09E667, 0xDEADBEEF]
ns = [0, 1, 2, 3, 4, 5, 8, 50, 255, 256, 257, 1000, 4096, 65537, 100000,
      M - 1, M - 5, 0x80000000, 0x80000001, M - 256]            # -1, -5, INT_MIN, INT_MIN+1, -256
cases = [(x, n) for x in xs for n in ns]
for _ in range(400):
    x = R.getrandbits(32)
    k = R.random()
    if k < 0.5:   n = R.randint(0, 300)                    # declared range (n <= 256) and a bit beyond
    elif k < 0.8: n = R.randint(-300, -1) % M              # negative n: 0 trips
    elif k < 0.95: n = R.randint(300, 20000)
    else:          n = R.getrandbits(32) | 0x80000000      # random negative 32-bit
    cases.append((x, n))
big = [(3, 1000000), (0xFFFFFFFF, 1000000), (42, 1000000)]   # long loops, Lean side ~15 s each
cases += big
with open('cases.txt', 'w') as f:
    for x, n in cases: f.write(f'{x} {n}\n')
# INT_MAX trip count: gcc only (Lean interpreter would need hours)
with open('cases_intmax.txt', 'w') as f:
    for x in [0, 3, 0x80000000, 0xFFFFFFFF]: f.write(f'{x} {0x7FFFFFFF}\n')
print(len(cases), 'cases')
