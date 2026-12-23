#!/usr/bin/env python3
"""gen_w.py SEED [MODE [NAME]] > K.c -- a random kernel whose early-exit loops have WIDE latches, for step 4h v2
(formal A110, 2026-12-22; research's on-call ask of 18:39 UTC). Same signature, harness and modes as gen.py (A107):
mode a (arrays, the IR differential), c (mode a with every GUARD counted), s (scalar K(p, q) for bdc + RTL).

UB-free C for every input harness.c gives. Each construct is a counted loop, alone or inside an outer loop:
    for (i = INIT; COND(i); i += S) { [pre] if (GUARD | LIMIT | BRK) EXIT; [post: pure statements] }
LLVM's loop rotation puts i += S and COND(i + S) in the latch T, and post (statements after the break test) lands in T
too; so T holds mul / shl / lshr / ashr / and / or / xor / select / trunc / zext / sext as well as add and icmp.
- COND families (the latch's test): i*i <= B, i*K + C < B, (i << s) < B, i + K < B, (V >> i) != B, (1u << i) <= B,
  (i ^ M) < B, (i | M) != B, (i & M) != B, (short)i < B, (signed char)i != B, (unsigned char)(i*3u) != B, a select,
  (long long)i * i < 3B, i*3 + i*i < B, and two tests joined by &&.
- post statements: s = s*31u + i; s ^= s << 7, s >>= 9; s += (i & 1) ? 3u : 5u; h = (short)(h + i); sq = i*i (signed);
  w = i << 3 (signed); u = (unsigned)i >> (i & 31).
- GUARD = i >= G (S > 0) with G the first index at which the C would leave its defined range: COND(i + S) is defined
  for every trip that does not break (i < G), and so are post(i) and i + S. On the trip that breaks at i >= G the
  MERGED loop computes T anyway: COND(G + S) / post(G) / G + S overflow there (mul / shl / add nsw: poison in LLVM;
  a shift by >= the width: poison). INIT is often G - k (k < 40), so the guard fires inside LIMIT's 40 trips.
- MODE c: every GUARD counted when it fires (one.sh's COUNT statistics; never the differential)."""
import random
import sys

R = random.Random(int(sys.argv[1]) * 7919 + 17)
MODE = sys.argv[2] if len(sys.argv) > 2 else "a"
NAME = sys.argv[3] if len(sys.argv) > 3 else "K"
W = {"int": 32, "long long": 64, "unsigned": 32}
UT = {"int": "unsigned", "long long": "unsigned long long", "unsigned": "unsigned"}
uid = [0]


def lit(v, it):
    if it == "long long":
        return "(%dLL)" % v if v >= -(2 ** 63) + 1 else "(-9223372036854775807LL - 1)"
    if it == "unsigned":
        return "%du" % v
    return "(%d)" % v if v > -(2 ** 31) else "(-2147483647 - 1)"


def ld(arr, idx):
    if MODE == "s":   # scalar: a "load" is a pure hash of the index and the inputs
        k = {"a": "p", "b": "q"}[arr]
        return "((int)(((unsigned)(%s) * 2654435761u) ^ (unsigned)%s) >> 28)" % (idx, k)
    return "%s[(%s) & 15]" % (arr, idx)


def family(it, i, B):
    """(C text of COND(i), lo, hi): COND is defined for lo <= i <= hi (the index's own type range if unlimited)."""
    w = W[it]
    MAX = 2 ** (w - 1) - 1 if it != "unsigned" else 2 ** 32 - 1
    MIN = -(2 ** (w - 1)) if it != "unsigned" else 0
    sq = int((2 ** (w - 1) - 1) ** 0.5)
    while (sq + 1) ** 2 <= 2 ** (w - 1) - 1:
        sq += 1
    while sq ** 2 > 2 ** (w - 1) - 1:
        sq -= 1
    f = R.choice(["sq", "mulk", "shl", "addk", "shr", "shl1", "xor", "or", "and", "tr16", "tr8", "tru8", "sel",
                  "sext", "mul2", "and2"])
    if it == "unsigned":   # nothing overflows (wraps, defined) but the shifts by >= 32
        if f in ("shr", "shl1"):
            pass
        elif f == "sext":
            f = "mulk"
        elif f in ("sel", "mul2", "addk"):
            f = "sq"
    if f == "sq":
        return "%s * %s <= %s" % (i, i, B), (-sq if it != "unsigned" else MIN), (sq if it != "unsigned" else MAX)
    if f == "mulk":
        K = R.choice([3, 7, 1000, 65537, 46341])
        C = R.randint(-5, 5)
        if it == "unsigned":
            return "%s * %du + %du < (unsigned)%s" % (i, K, C % 7, B), MIN, MAX
        lim = (2 ** (w - 1) - 1 - abs(C)) // K
        return "%s * %d + %s < %s" % (i, K, lit(C, it), B), -lim, lim
    if f == "shl":
        s = R.randint(1, 8)
        return "(%s << %d) < %s" % (i, s, B), 0, (MAX >> s)
    if f == "addk":
        K = R.choice([1000, 2 ** 20, 2 ** 30] + ([2 ** 62] if w == 64 else []))
        return "%s + %s < %s" % (i, lit(K, it), B), MIN, MAX - K
    if f == "shr":
        V = R.choice(["p", "q", "x", "(int)s", "n"])
        if it == "long long":
            V = "(long long)%s * 4294967296LL" % V if R.random() < 0.5 else "(long long)%s" % V
        return "(%s >> %s) != %s" % (V, i, B), 0, w - 1
    if f == "shl1":
        one = "1ull" if w == 64 else "1u"
        return "(%s << %s) <= (%s)%s" % (one, i, UT[it], B), 0, w - 1
    if f == "xor":
        return "(%s ^ %s) < %s" % (i, lit(R.choice([5, 255, 0x5a5a, 1 << 20]), it), B), MIN, MAX
    if f == "or":
        return "(%s | %s) != %s" % (i, lit(R.choice([1, 6, 0x100]), it), B), MIN, MAX
    if f == "and":
        return "(%s & %s) != %s" % (i, lit(R.choice([7, 0xff, 0xfff0]), it), B), MIN, MAX
    if f == "tr16":
        return "(short)%s < %s" % (i, B), MIN, MAX
    if f == "tr8":
        return "(signed char)%s != %s" % (i, B), MIN, MAX
    if f == "tru8":
        return "(unsigned char)((%s)%s * 3u) != (unsigned char)%s" % (UT[it], i, B), MIN, MAX
    if f == "sel":
        M = R.randint(0, 100)
        return "(%s > %d ? %s - %d : %d - %s) <= %s" % (i, M, i, M, M, i, B), M - (2 ** (w - 1) - 1) + 1, MAX
    if f == "sext":
        if w == 64:
            return "(%s ^ 3) < %s" % (i, B), MIN, MAX
        return "(long long)%s * %s < (long long)%s * 3" % (i, i, B), MIN, MAX
    if f == "mul2":   # i*3 + i*i defined: the largest m with m*m + 3m <= MAX (and the same bound below 0)
        m = sq
        while m * m + 3 * m > 2 ** (w - 1) - 1:
            m -= 1
        return "%s * 3 + %s * %s < %s" % (i, i, i, B), -m, m
    # and2: two tests (source-rewriter's && -> &)
    return "%s < %s && (%s & 7) != 5" % (i, B, i), MIN, MAX


POSTS = [("s = s * 31u + (unsigned)%(i)s;", None),
         ("s ^= s << 7; s ^= s >> 9;", None),
         ("s += (%(i)s & 1) ? 3u : 5u;", None),
         ("h = (short)((unsigned)h + (unsigned)%(i)s);", None),
         ("sq = %(i)s * %(i)s;", "sq"),
         ("w = %(i)s << 3;", "shl3"),
         ("u = (unsigned)%(i)s >> ((unsigned)%(i)s & 31u);", None)]


def loop(ind, outer_k):
    uid[0] += 1
    u = uid[0]
    it = R.choice(["int", "int", "int", "int", "long long", "unsigned"])
    i = "i%d" % u
    w = W[it]
    MAX = 2 ** (w - 1) - 1 if it != "unsigned" else 2 ** 32 - 1
    S = R.choice([1, 1, 1, 2, 3])
    srcs = ["n", "q", "p", "101", "16"] + ([outer_k] if outer_k else [])
    B = R.choice(srcs + ["%s - 3" % lit(MAX, it) if it != "unsigned" else "4294967290u"])
    while True:
        cond, clo, chi = family(it, i, B)
        posts = R.sample(POSTS, R.choice([0, 0, 1, 1, 2]))
        plo, phi = (-(2 ** 63), 2 ** 64)
        for p, lim in posts:
            if lim == "sq" and it != "unsigned":
                r = 46340 if w == 32 else 3037000499
                plo, phi = max(plo, -r), min(phi, r)
            if lim == "shl3" and it != "unsigned":
                plo, phi = max(plo, 0), min(phi, MAX >> 3)
        lo = max(clo, plo)
        # G: the first index the C must not run T on: COND(i + S) defined for i < G, post(i) for i < G, i + S no
        # overflow; the guard i >= G breaks there (the C never runs T at i >= G; the merged loop does)
        G = min(chi - S + 1, phi + 1, MAX - S + 1)
        if lo <= chi and lo < G:
            break
    guard = "%s >= %s" % (i, lit(G, it))
    if MODE == "c":
        guard = "GUARD(%s)" % guard
    # INIT in [lo, chi] (COND(INIT) is evaluated before the first trip): near G, near lo, small, or from an input
    span = chi - lo + 1
    r = R.random()
    if r < 0.4:
        init = lit(max(lo, min(chi, G - R.randint(0, 40) * R.choice([1, S]))), it)
    elif r < 0.55:
        init = lit(max(lo, min(chi, R.choice([0, 1, 3]))), it)
    elif r < 0.65:
        init = lit(lo + R.randint(0, 3) if span > 3 else lo, it)
    else:
        src = R.choice(["p", "q", "n", "x"] + ([outer_k] if outer_k else []))
        if span >= 2 ** w:
            init = "(%s)%s" % (it, src)
        else:   # lo + (src mod span), computed unsigned in 64 bits: always in [lo, chi]
            init = "(%s)(%s + (long long)((unsigned long long)(unsigned)%s %% %dull))" % (it, lit(lo, "long long"), src, span)
    ut = UT[it]
    limit = "(%s)(%s - (%s)) > 40u" % (ut, i, init) if it != "long long" else "(unsigned long long)(%s - (%s)) > 40u" % (i, init)
    pre, uses_v = [], False
    r = R.random()
    if r < 0.35:
        pre.append("%s  v = %s;" % (ind, ld(R.choice("ab"), i)))
        uses_v = True
    elif r < 0.6:
        pre.append("%s  s = s * 31u + (unsigned)%s;" % (ind, ld("a", i)))
    conds = ["%s == x" % ld("a", i), "%s > x" % ld("a", i), "%s == x" % ld("b", i), "s > (unsigned)q",
             "(%s & 3) == 1" % ld("a", i), "%s == (%s)x" % (i, it)]
    if uses_v:
        conds += ["v == x", "v < x"]
    brkc = R.choice(conds)
    if R.random() < 0.3:
        brkc = "!(%s)" % brkc
    brk = " || ".join([c for c in (guard, limit) if c] + [brkc])
    k = R.random()
    if k < 0.3:
        ex = "break;"
    elif k < 0.55:
        ex = "{ r = (int)%s; break; }" % i
    elif k < 0.75:
        ex = "{ found = 1; r = (int)s; break; }"
    else:
        ex = "return (int)((%s)%s * 7u + s + (unsigned)r + (unsigned)sq + (unsigned)w + u + (unsigned)h);" % (ut, i)
    body = pre[:]
    if R.random() < 0.15:
        body.append("%s  if (!(%s)) {} else %s" % (ind, brk, ex))
    else:
        body.append("%s  if (%s) %s" % (ind, brk, ex))
    for p, _ in posts:
        body.append("%s  %s" % (ind, p % {"i": i}))
    step = "%s += %d" % (i, S)
    out = ["%s%s %s; r = -1; found = 0;" % (ind, it, i),
           "%sfor (%s = %s; %s; %s) {" % (ind, i, init, cond, step)] + body + ["%s}" % ind]
    out.append("%sacc = acc * 33u + (%s)%s + (unsigned)r * 5u + (unsigned)found + s + (unsigned)sq + (unsigned)w + u "
               "+ (unsigned)h;" % (ind, ut, i))
    return out


def construct(ind):
    if R.random() < 0.35:
        uid[0] += 1
        k = "k%d" % uid[0]
        kb = R.choice(["3", "(n & 7)", "4"])
        out = ["%sfor (int %s = 0; %s < %s; %s++) {" % (ind, k, k, kb, k)]
        out += loop(ind + "  ", k)
        if MODE != "s" and R.random() < 0.6:
            out.append("%s  c[%s & 15] = (int)acc;" % (ind, k))
        out.append("%s}" % ind)
        return out
    return loop(ind, None)


body = []
for _ in range(R.choice([1, 1, 2])):
    body += construct("  ")
DECL = "  int v = 0, r = -1, found = 0, sq = 0, w = 0, h = 0;\n  unsigned u = 0u;"
if MODE == "s":
    print("""// generated by formal/tools-A/exitmerge/gen_w.py %s s %s (scratch kernel, never committed to kernels/)
#include "%s.h"
#include "dynamatic/Integration.h"

int %s(in_int_t p, in_int_t q) {
  int n = (int)((unsigned)p & 15u), x = (int)(((unsigned)q * 2654435761u) >> 28);
  unsigned s = (unsigned)p ^ 0x9e3779b9u, acc = 1u;
%s
%s
  return (int)(acc ^ s ^ (unsigned)v);
}

int main(void) {
  in_int_t p = 12345, q = -7;
  CALL_KERNEL(%s, p, q);
  return 0;
}""" % (sys.argv[1], NAME, NAME, NAME, DECL, "\n".join(body), NAME))
    sys.exit(0)
print("""// generated by formal/tools-A/exitmerge/gen_w.py %s%s
int K(int a[16], int b[16], int c[16], int n, int p, int q, int x) {
  unsigned s = (unsigned)p ^ 0x9e3779b9u, acc = 1u;
%s
%s
  return (int)(acc ^ s ^ (unsigned)v);
}""" % (sys.argv[1], "\nextern unsigned long gk_guard_hits;\n#define GUARD(x) ((x) ? (gk_guard_hits++, 1) : 0)" if MODE == "c" else "",
                DECL, "\n".join(body)))
