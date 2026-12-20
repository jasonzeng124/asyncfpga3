# T266: copy of audit/t262/kernels.py (its KF now from audit/t266/p8fz/fuzz2_kernels.py, fuzz8.py's scalar while-loop kernels)
# T262 (on call 2026-12-13, BDC_TRIP_FUSE): the audit's own kernels -- hand shapes aimed at _fusion_deadlocks' blind
# spots (memory ordering inside a fused trip, an exit test from the trip, casts at the trip's edges) and fuzz2.py's
# random kernels.  Format as audit/t259/kernels.py.
import random

N = 8
K = {}


def H(name, body, calls, arrays=("a",), fmc=True):
    K[name] = dict(fmc=fmc, ret="int", arrays=list(arrays), scalars=["n", "m", "p"], body=body, calls=calls)


C5 = [((6, 3, 77), {}), ((8, -5, -123456), {}), ((0, 2, 5), {}), ((3, 40, 0x7fff1234), {}), ((7, 1, -1), {})]
# h1: a store then a load of the same array in one trip, the stored value and the loaded one both in the trip's chain
H("tfh_sl", """
int tfh_sl(inout_int_t a[N], in_int_t n, in_int_t m, in_int_t p) {
  int x = p;
  for (int i = 0; i < n; i++) { int t = (x ^ i) + m; a[i & 7] = t; int u = a[(i + 1) & 7]; x = (t + u) ^ (t >> 1); }
  return x;
}""", C5)
# h2: the same, the load's address from the trip's own value
H("tfh_sl2", """
int tfh_sl2(inout_int_t a[N], in_int_t n, in_int_t m, in_int_t p) {
  int x = p;
  for (int i = 0; i < n; i++) { int t = (x ^ i) + m; a[t & 7] = i; int u = a[(t + 1) & 7]; x = (t - u) ^ (t << 1); }
  return x;
}""", C5)
# h3: a load whose address comes from the trip and whose data returns to it, twice per trip
H("tfh_ld", """
int tfh_ld(inout_int_t a[N], in_int_t n, in_int_t m, in_int_t p) {
  int x = p;
  for (int i = 0; i < n; i++) { x = (x ^ i) + a[(x + m) & 7]; x = (x >> 1) - a[(x ^ 3) & 7]; }
  return x;
}""", C5)
# h4: a data-dependent loop (predicated K = 4) with a store and a load per trip, its exit test from the trip
H("tfh_wsl", """
int tfh_wsl(inout_int_t a[N], in_int_t n, in_int_t m, in_int_t p) {
  int x = p | 1; int k = 0;
  while ((x & 1) == 1 && k < n + 9) { a[k & 7] = x; x = (x >> 1) + a[(k + 3) & 7] + m; k++; }
  return x + k;
}""", C5)
# h5: two arrays, store a / load b / store b / load a in one trip
H("tfh_2a", """
int tfh_2a(inout_int_t a[N], inout_int_t b[N], in_int_t n, in_int_t m, in_int_t p) {
  int x = p;
  for (int i = 0; i < n; i++) { int t = x + i; a[t & 7] = t ^ m; int u = b[(t + 2) & 7]; b[(u + i) & 7] = u - t; x = t + a[(u ^ 1) & 7]; }
  return x;
}""", C5, arrays=("a", "b"))
# h6: casts at the exit test (unsigned char loop variable, extsi of a short, extui of a compare)
H("tfh_cast", """
int tfh_cast(in_int_t n, in_int_t m, in_int_t p) {
  unsigned char c = (unsigned char)p; short s = (short)(p >> 8); int x = m; int k = 0;
  while (c != 0 && k < 40) { c = (unsigned char)(c * 3 + 1); s = (short)(s + (signed char)c); x = x + s + (x > 5) - (s < 0); k++; }
  return x + c + k;
}""", C5, arrays=(), fmc=False)
# h7: a 64-bit trip (collatz64-like) with a 32-bit exit counter and a narrowing cast
H("tfh_64", """
int tfh_64(in_int_t n, in_int_t m, in_int_t p) {
  long long w = (long long)p * 7 + m; int k = 0;
  while (w != 1 && k < 30) { if ((w & 1) == 0) w = w >> 1; else w = 3 * w + 1; k++; }
  return (int)w + k * 1000 + (int)(w >> 32);
}""", C5, arrays=(), fmc=False)
# h8: a counted trip storing a value computed in the trip and reading back the previous trip's store
H("tfh_prev", """
int tfh_prev(inout_int_t a[N], in_int_t n, in_int_t m, in_int_t p) {
  int x = p;
  for (int i = 1; i < n; i++) { x = (x ^ a[(i - 1) & 7]) + (short)(x >> 3); a[i & 7] = x - m; }
  return x + a[0];
}""", C5)
# h9: a select-heavy counted trip with unsigned narrowing (varshift-like) and a memory sum
H("tfh_var", """
int tfh_var(inout_int_t a[N], in_int_t n, in_int_t m, in_int_t p) {
  unsigned u = (unsigned)p; int x = 0;
  for (int i = 0; i < 8; i++) { unsigned sh = (u >> (i & 3)) & 15; u = (u << (sh & 7)) | (u >> (32 - (sh & 7) - 1));
    x = x + (unsigned char)(u ^ a[i]) - (signed char)(u >> 8); a[i] = (short)(u + x); }
  return x + (int)u;
}""", C5)


def fill(seed, name):
    r = random.Random(f"{seed}:{name}")
    return [r.randint(-60, 60) for _ in range(N)]


def calls_of(k):
    spec = K[k]
    out = []
    for ci, (sc, arrs) in enumerate(spec["calls"]):
        mem = {a: (list(arrs[a]) if a in arrs else fill(f"{k}:{ci}", a)) for a in spec["arrays"]}
        out.append((list(sc), mem))
    return out


try:                                     # the random kernels (fuzz2.py), if generated
    from fuzz2_kernels import KF
    K.update(KF)
except ImportError:
    pass
