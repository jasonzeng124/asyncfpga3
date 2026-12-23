#!/usr/bin/env python3
"""gen.py SEED -- writes K.c (a random read-only kernel) and H.c (its harness) for the prefetch differential (formal
A109, 2026-12-22; research's step 4g, bdc/fe_prefetch.py).

K.c: `int K(T0 a0[d0]..[dk], [T1 a1[..], T2 a2[..]], int x, int y, unsigned p, int q)`, UB-free for every input the
harness gives. 1-3 array parameters (1-4 dimensions, extents 1..16, element int / short / unsigned char / long long /
unsigned), 1-3 constructs, each a counted search loop with an early exit on the loaded element:
    for (IT l = C0; l < N; l++) { [pre] if (F(a[i0]..[l])) EXIT; [post] }
  - IT int / unsigned / long long (and short / unsigned char: refused shapes); N <= dk (often N = dk: the last row's
    prefetch would then read one past the array if unguarded); C0 in 0..N-1, sometimes C0 >= N (zero-trip);
  - the row: constants, `p % d`, `(unsigned)q % d`, or the indices of 1-3 enclosing loops over the leading dimensions
    (ns_search's nest);
  - F: ==, !=, >, a masked compare, an unsigned sum compare; sometimes two loads (refused: L4);
  - EXIT: return l; return a reload of the element (E1's reload); r = f(l, reload); break; found = 1; break; break;
  - pre / post: pure accumulator updates (in H / in T).
H.c: places each array in its own mmap'd region so that it ENDS on a PROT_NONE page (GUARD=end, default) or STARTS
right after one (GUARD=start): any load past either end of the array faults. Then T calls (argv: SEED T), each with
the arrays refilled (small alphabets so x often matches; extremes sometimes; x drawn from an array 3 calls in 5),
printing K's result. Expected values come from the C build of the same K.c, never from a run's output."""
import random
import sys

S = int(sys.argv[1])
R = random.Random(S)
ETYPES = ["int", "int", "short", "unsigned char", "long long", "unsigned"]
uid = [0]

arrays = []
for ai in range(R.choice([1, 1, 2, 2, 3])):
    nd = R.choice([1, 1, 2, 2, 3, 4])
    while True:
        dims = [R.choice([1, 2, 3, 4, 5, 5, 7, 8, 16]) for _ in range(nd - 1)] + [R.choice([2, 3, 4, 5, 5, 7, 8, 16, 16])]
        tot = 1
        for d in dims:
            tot *= d
        if tot <= 2048:
            break
    arrays.append(("a%d" % ai, R.choice(ETYPES), dims))


def row_expr(dims, outer):
    """Loop-invariant leading indices (all but the last)."""
    out = []
    for k, d in enumerate(dims[:-1]):
        if k < len(outer):
            out.append(outer[k])
        else:
            out.append(R.choice(["%d" % R.randrange(d), "(p %% %du)" % d, "((unsigned)q %% %du)" % d]))
    return out


def construct(lines, ind):
    uid[0] += 1
    u = uid[0]
    name, et, dims = R.choice(arrays)
    dk = dims[-1]
    # enclosing loops over leading dims (ns_search's shape)
    nout = R.choice([0, 0, 1, 2, 3]) if len(dims) > 1 else 0
    nout = min(nout, len(dims) - 1)
    outer = []
    for k in range(nout):
        v = "o%d_%d" % (u, k)
        lines.append("%sfor (int %s = 0; %s < %d; %s++) {" % (ind, v, v, dims[k], v))
        outer.append(v)
        ind += "  "
    rows = row_expr(dims, outer)
    it = R.choice(["int", "int", "int", "unsigned", "long long", "short", "unsigned char"])
    N = dk if R.random() < 0.5 else R.randint(1, dk)
    C0 = 0 if R.random() < 0.6 else (R.randrange(N) if R.random() < 0.85 else R.randint(N, N + 2))
    l = "l%d" % u
    el = "%s%s[%s]" % (name, "".join("[%s]" % r for r in rows), l)
    cast = "(long long)" if et in ("long long",) else "(int)"
    F = R.choice([
        "%s == x" % el, "%s == x" % el, "%s != x" % el, "%s%s > x" % (cast, el),
        "(%s & 7) == (x & 7)" % el, "(unsigned)%s + (unsigned)y == (unsigned)x" % el])
    if R.random() < 0.1:      # a second load in the loop: refused (L4)
        n2, et2, d2 = R.choice(arrays)
        F = "(%s) && %s%s == y" % (F, n2, "".join("[0]" for _ in d2))
    pre = R.choice(["", "", "s += (unsigned)%s;" % l, "s ^= (unsigned)%s * 3u;" % l])
    post = R.choice(["", "", "", "s += 5u;", "s ^= (unsigned)%s;" % l])
    ex = R.choice(["return (int)%s;" % l,
                   "return (int)((unsigned)%s + 1u);" % el,
                   "{ r = (unsigned)%s * 3u + (unsigned)%s; break; }" % (l, el),
                   "{ found = 1; break; }",
                   "break;",
                   "{ r += (unsigned)%s; break; }" % el])
    lines.append("%sfor (%s %s = %d; %s < %d; %s++) {" % (ind, it, l, C0, l, N, l))
    if pre:
        lines.append("%s  %s" % (ind, pre))
    lines.append("%s  if (%s) %s" % (ind, F, ex))
    if post:
        lines.append("%s  %s" % (ind, post))
    lines.append("%s}" % ind)
    for k in range(nout):
        ind = ind[:-2]
        lines.append("%s}" % ind)


body = []
for _ in range(R.choice([1, 1, 2, 3])):
    construct(body, "  ")
params = ", ".join("%s %s%s" % (et, n, "".join("[%d]" % d for d in dims)) for n, et, dims in arrays)
k = ["// gen.py %d (formal/tools-A/prefetch)" % S,
     "int K(%s, int x, int y, unsigned p, int q) {" % params,
     "  unsigned r = 0, s = 0; int found = 0;"] + body + [
     "  return (int)(r * 31u + s * 7u + (unsigned)found);", "}"]
open("K.c", "w").write("\n".join(k) + "\n")

h = ["// gen.py %d harness (formal/tools-A/prefetch)" % S,
     "#include <stdio.h>", "#include <stdlib.h>", "#include <stdint.h>", "#include <string.h>",
     "#include <sys/mman.h>",
     "int K(%s, int x, int y, unsigned p, int q);" % ", ".join("void *" for _ in arrays),
     "static uint64_t st;",
     "static uint32_t rnd(void) { st ^= st << 13; st ^= st >> 7; st ^= st << 17; return (uint32_t)st; }",
     "static void *place(size_t bytes, int start) {",
     "  size_t pg = 4096, span = ((bytes + pg - 1) / pg + 2) * pg;",
     "  char *b = mmap(0, span, PROT_READ | PROT_WRITE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);",
     "  if (b == MAP_FAILED) { perror(\"mmap\"); exit(3); }",
     "  if (start) { mprotect(b, pg, PROT_NONE); return b + pg; }",
     "  mprotect(b + span - pg, pg, PROT_NONE); return b + span - pg - bytes;",
     "}",
     "static long long ev(void) {",
     "  switch (rnd() % 6) {",
     "  case 0: return (long long)(rnd() % 5); case 1: return (long long)(rnd() % 3);",
     "  case 2: return (long long)(int32_t)rnd(); case 3: return (long long)((uint64_t)rnd() << 32 | rnd());",
     "  case 4: return (rnd() & 1) ? 2147483647 : -2147483647 - 1; default: return (long long)(rnd() % 17) - 8; }",
     "}",
     "int main(int argc, char **argv) {",
     "  st = strtoull(argv[1], 0, 10) * 2654435761ull + 88172645463325252ull;",
     "  int T = atoi(argv[2]); const char *g = getenv(\"GUARD\"); int start = g && !strcmp(g, \"start\");"]
for n, et, dims in arrays:
    tot = 1
    for d in dims:
        tot *= d
    h.append("  %s *%s = place(%d * sizeof(%s), start);" % (et, n, tot, et))
h.append("  for (int t = 0; t < T; t++) {")
h.append("    int mode = rnd() % 3;")
for n, et, dims in arrays:
    tot = 1
    for d in dims:
        tot *= d
    h.append("    for (int k = 0; k < %d; k++) %s[k] = (%s)(mode == 0 ? (long long)(rnd() %% 4) : mode == 1 ? ev() : (long long)(rnd() %% 9));" % (tot, n, et))
picks = []
for n, et, dims in arrays:
    tot = 1
    for d in dims:
        tot *= d
    picks.append("(int)%s[rnd() %% %d]" % (n, tot))
h.append("    int x; switch (rnd() %% %d) { %s default: x = (int)ev(); }" % (
    len(picks) + 2, " ".join("case %d: case %d: x = %s; break;" % (2 * i, 2 * i + 1, pk) if False else "case %d: x = %s; break;" % (i, pk) for i, pk in enumerate(picks))))
h.append("    int y = (int)ev(); unsigned p = rnd(); int q = (int)ev();")
h.append("    printf(\"%%d\\n\", K(%s, x, y, p, q));" % ", ".join(n for n, _, _ in arrays))
h.append("  }")
h.append("  return 0;")
h.append("}")
open("H.c", "w").write("\n".join(h) + "\n")
