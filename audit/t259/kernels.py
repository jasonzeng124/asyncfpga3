# T259 (on call 2026-12-08): the audit's own test kernels for BDC_MEM_XBLOCK and BDC_STORE_LOOPTOKEN_MC.
# Each: C body, scalar args (in order, after the arrays), arrays (name, N), returns int or void, calls.
# A call: (scalars tuple, {array: list or None (random fill from the call's seed)}).
# FMC = force-mc fixture (deps kept, BDC_MEM_XBLOCK selects the controller); plain = bdc/frontend.sh's own output.
import random

N = 8

K = {}

# 1. a load after the loop at an address steered out of the loop (i + m): nothing but the token orders it after the
#    loop's last store (no control-triggered constant on the address path)
K["au_xr"] = dict(fmc=True, ret="int", arrays=["a"], scalars=["n", "m"], body="""
int au_xr(inout_int_t a[N], in_int_t n, in_int_t m) {
  int i;
  for (i = 0; i < n; i++) a[i] = i * 3 + m;
  return a[i + m];
}""", calls=[((8, -1), {}), ((1, -1), {}), ((5, -1), {}), ((3, -2), {}), ((8, -3), {}), ((2, -1), {}), ((7, -1), {})])

# 1b. the same with a slow stored value (a chain of multiplies), so that the load's address is ready long before the
#     last store's data: without the token the load can claim the port first
K["au_xr3"] = dict(fmc=True, ret="int", arrays=["a"], scalars=["n", "m"], body="""
int au_xr3(inout_int_t a[N], in_int_t n, in_int_t m) {
  int i;
  for (i = 0; i < n; i++) a[i] = ((i * m + 3) * (i + m)) * (m - i) + 7;
  return a[i + m];
}""", calls=[((8, -1), {}), ((1, -1), {}), ((5, -1), {}), ((3, -2), {}), ((8, -3), {}), ((2, -1), {}), ((7, -1), {})])

# 1c. a do-while: its exit block has ONE predecessor, so the exit load's address (i + m) comes through the data
#     cond_br alone -- no control_merge index, no control-triggered constant: only the token orders it
K["au_dw"] = dict(fmc=True, ret="int", arrays=["a"], scalars=["n", "m"], body="""
int au_dw(inout_int_t a[N], in_int_t n, in_int_t m) {
  int i = 0;
  do { a[i] = ((i * m + 3) * (i + m)) * (m - i) + 7; i++; } while (i < n);
  return a[i + m];
}""", calls=[((8, -1), {}), ((1, -1), {}), ((5, -1), {}), ((3, -2), {}), ((8, -3), {}), ((2, -1), {}), ((7, -1), {})])

# 1d. a then-block (one predecessor) loading what its predecessor block just stored, address t (no constant)
K["au_it"] = dict(fmc=True, ret="int", arrays=["a", "b"], scalars=["n"], body="""
int au_it(inout_int_t a[N], in_int_t b[N], in_int_t n) {
  int x = 0;
  for (int i = 0; i < n; i++) {
    int t = b[i];
    a[i] = ((t * x + 3) * (t - x)) * (x + 5) + 1;
    if (t > 0) x = x + a[t];
  }
  return x;
}""", calls=[((8,), {"b": [-1, 1, 2, 3, 4, 5, 6, 7]}), ((8,), {"b": [0, 1, -2, 3, -4, 5, -6, 7]}),
              ((8,), {"b": [1, 1, 2, 2, 4, 4, 6, 7]}), ((5,), {"b": [0, 1, 2, 3, 4, 0, 0, 0]}),
              ((8,), {"b": [7, 1, 2, 3, 4, 5, 6, 7]})])

# 2. in-place loop, then a load at a loop-invariant argument address
K["au_xr2"] = dict(fmc=True, ret="int", arrays=["a"], scalars=["n", "k"], body="""
int au_xr2(inout_int_t a[N], in_int_t n, in_int_t k) {
  for (int i = 0; i < n; i++) a[i] = a[i] + k + i;
  return a[k];
}""", calls=[((8, 7), {}), ((4, 3), {}), ((1, 0), {}), ((8, 0), {}), ((6, 5), {}), ((3, 2), {})])

# 3. zero-trip loops: a writing loop, then a reading loop, either may run zero times
K["au_zt"] = dict(fmc=True, ret="int", arrays=["a"], scalars=["n", "m"], body="""
int au_zt(inout_int_t a[N], in_int_t n, in_int_t m) {
  int s = 0;
  for (int i = 0; i < n; i++) a[i] = a[i] * 2 + 1;
  for (int j = 0; j < m; j++) s = s + a[j];
  return s;
}""", calls=[((0, 0), {}), ((0, 8), {}), ((8, 0), {}), ((3, 5), {}), ((5, 3), {}), ((8, 8), {}), ((1, 1), {})])

# 4. a diamond inside a loop: store on one side, load on the other, load in the join block
K["au_dm"] = dict(fmc=True, ret="int", arrays=["a", "b"], scalars=["n"], body="""
int au_dm(inout_int_t a[N], in_int_t b[N], in_int_t n) {
  int x = 0;
  for (int i = 0; i < n; i++) {
    int t = b[i];
    if (t > 0) a[t & 7] = i + x;
    else x = x + a[(0 - t) & 7];
    x = x + a[i];
  }
  return x;
}""", calls=[((8,), {"b": [3, -3, 1, -1, 2, -2, 7, -7]}), ((8,), {"b": [1, 2, 3, 4, 5, 6, 7, 1]}),
              ((8,), {"b": [0, -1, -2, -3, -4, -5, -6, -7]}), ((5,), {}), ((8,), {}), ((8,), {})])

# 5. two controllers, both with cross-block deps, accesses of both in the same blocks
K["au_2c"] = dict(fmc=True, ret="void", arrays=["a", "b"], scalars=["n"], body="""
void au_2c(inout_int_t a[N], inout_int_t b[N], in_int_t n) {
  for (int i = 0; i < n; i++) { int t = a[i]; b[i] = t + b[i]; a[i] = b[i] - 1; }
  for (int i = 1; i < n; i++) { a[i] = a[i - 1] + b[i]; b[i - 1] = a[i] * 2; }
  a[0] = b[n - 1];
}""", calls=[((8,), {}), ((1,), {}), ((5,), {}), ((2,), {}), ((8,), {})])

# 6. a loop with two exits (break), accesses after the loop at the exit index
K["au_br"] = dict(fmc=True, ret="int", arrays=["a"], scalars=["key", "n"], body="""
int au_br(inout_int_t a[N], in_int_t key, in_int_t n) {
  int i;
  for (i = 0; i < n; i++) {
    if (a[i] == key) break;
    a[i] = a[i] + 1;
  }
  a[i & 7] = key + 100;
  return a[(i + 7) & 7];
}""", calls=[((5, 8), {"a": [0, 1, 2, 3, 4, 5, 6, 7]}), ((99, 8), {"a": [0, 1, 2, 3, 4, 5, 6, 7]}),
              ((0, 8), {"a": [0, 1, 2, 3, 4, 5, 6, 7]}), ((3, 4), {"a": [3, 3, 3, 3, 3, 3, 3, 3]}),
              ((7, 0), {}), ((2, 8), {"a": [1, 1, 1, 1, 1, 1, 1, 2]})])

# 7. a store, a loop with no access of the array, a load of the stored word
K["au_el"] = dict(fmc=True, ret="int", arrays=["a"], scalars=["v", "n"], body="""
int au_el(inout_int_t a[N], in_int_t v, in_int_t n) {
  a[v] = n + v;
  int s = 0;
  for (int i = 0; i < n; i++) s = (s ^ v) + i;
  return s + a[v];
}""", calls=[((3, 5), {}), ((0, 0), {}), ((7, 1), {}), ((5, 8), {}), ((1, 2), {})])

# 8. nested loops, inner may run zero times, outer reads what inner wrote
K["au_nl"] = dict(fmc=True, ret="void", arrays=["a"], scalars=["n", "m"], body="""
void au_nl(inout_int_t a[N], in_int_t n, in_int_t m) {
  for (int i = 0; i < n; i++) {
    for (int j = 0; j < m; j++) a[j] = a[j] + i + 1;
    a[i] = a[i] * 2 + a[(i + 1) & 7];
  }
}""", calls=[((4, 3), {}), ((3, 0), {}), ((0, 5), {}), ((8, 8), {}), ((2, 1), {})])

# 9. kmp's shape: a store before the loop, conditional stores in a later block of the loop
K["au_km"] = dict(fmc=True, ret="int", arrays=["a"], scalars=["n", "t"], body="""
int au_km(inout_int_t a[N], in_int_t n, in_int_t t) {
  a[0] = t;
  for (int i = 1; i < n; i++) {
    if (a[i - 1] > t) a[i] = a[i - 1] - 3;
    else a[i] = a[i] + a[i - 1];
  }
  return a[n - 1];
}""", calls=[((8, 10), {}), ((1, 5), {}), ((8, -50), {}), ((4, 0), {}), ((8, 100), {})])

# 10. a while loop whose condition is a load; the body overwrites what the condition read
K["au_wh"] = dict(fmc=True, ret="int", arrays=["a"], scalars=["s"], body="""
int au_wh(inout_int_t a[N], in_int_t s) {
  int i = s, c = 0;
  while (a[i] >= 0 && c < 8) { int nx = a[i] & 7; a[i] = -1 - c; i = nx; c = c + 1; }
  return c * 100 + i;
}""", calls=[((0,), {"a": [3, 5, 0, 6, 2, 1, 4, 7]}), ((2,), {"a": [1, 2, 3, 4, 5, 6, 7, 0]}),
              ((5,), {"a": [-1, 0, 0, 0, 0, 0, 0, 0]}), ((4,), {}), ((1,), {"a": [1, 1, 1, 1, 1, 1, 1, 1]})])

# 11. write-after-write and read-after-write across two loops at permuted indices
K["au_ss"] = dict(fmc=True, ret="void", arrays=["a"], scalars=["n"], body="""
void au_ss(inout_int_t a[N], in_int_t n) {
  for (int i = 0; i < n; i++) a[(i * 3) & 7] = i;
  for (int i = 0; i < n; i++) a[(i * 5) & 7] = a[(i * 3) & 7] + 10;
}""", calls=[((8,), {}), ((3,), {}), ((0,), {}), ((6,), {})])

# ---- BDC_STORE_LOOPTOKEN_MC (plain frontend: =2 needs Dynamatic's own MC marking)
# 12. three arrays written in one single-block loop (two in place, one store-only), exit to ctrlEnd
K["au_mc"] = dict(fmc=False, ret="void", arrays=["a", "b", "c"], scalars=["n", "k"], body="""
void au_mc(inout_int_t a[N], inout_int_t b[N], inout_int_t c[N], in_int_t n, in_int_t k) {
  for (int i = 0; i < n; i++) { a[i] = a[i] * k; b[i] = b[i] + k; c[i] = i * k; }
}""", calls=[((8, 3), {}), ((1, -2), {}), ((0, 5), {}), ((5, 7), {}), ((8, -1), {})])

# 13. the same in an inner loop (its exit leads into the outer loop, not to ctrlEnd)
K["au_mc2"] = dict(fmc=False, ret="void", arrays=["a", "c", "d"], scalars=["n", "m"], body="""
void au_mc2(in_int_t a[N], inout_int_t c[N], inout_int_t d[N], in_int_t n, in_int_t m) {
  for (int j = 0; j < m; j++)
    for (int i = 0; i < n; i++) { c[i] = a[i] + j; d[i] = a[i] - j; }
}""", calls=[((8, 3), {}), ((3, 0), {}), ((0, 3), {}), ((5, 2), {}), ((8, 1), {})])

# 14. the loop under an if before the return (its exit reaches a merge with another way in)
K["au_mc3"] = dict(fmc=False, ret="int", arrays=["a", "b"], scalars=["n", "k"], body="""
int au_mc3(inout_int_t a[N], inout_int_t b[N], in_int_t n, in_int_t k) {
  int s = 0;
  if (k > 0) { for (int i = 0; i < n; i++) { a[i] = a[i] + k; b[i] = k - b[i]; } s = 1; }
  return s;
}""", calls=[((8, 3), {}), ((8, -3), {}), ((0, 4), {}), ((5, 9), {}), ((8, 1), {})])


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

try:                                     # the random kernels (fuzz.py), if generated
    from fuzz_kernels import KF
    K.update(KF)
except ImportError:
    pass
