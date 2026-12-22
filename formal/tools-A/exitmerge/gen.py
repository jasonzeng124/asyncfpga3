#!/usr/bin/env python3
"""gen.py SEED [MODE] > K.c -- a random kernel for the exit-merge differential (formal A107, 2026-12-22).

UB-free C for every input the harness gives (n in 0..16, any p / q / x), so every build must agree on every input.
Each kernel holds 1-2 constructs; a construct is a counted loop with an early exit, alone or inside an outer loop:
    for (i = INIT; i CMP BOUND; i += S) { [pre: loads / pure updates] if (BRK) EXIT; [post: sometimes, refused] }
- index types int / unsigned / short / long long; S in +-1..3; INIT / BOUND constants, n, p, q, k (outer index),
  INT_MAX-style limits; CMP < <= != (S = 1) or > >=.
- BRK = GUARD | LIMIT | COND (source-rewriter makes || a |, so H has one branch). GUARD breaks before i += S would
  overflow a signed index, so the C has no UB while the merged form computes that overflowing add (nsw: poison in
  LLVM) on the trip that breaks: exactly the off-path op the question asks about. LIMIT bounds the trips.
- EXIT: break; r = i; break; found = 1; break; return ...; polarity inverted sometimes.
- Live-outs: i, r, found, s (an accumulator updated in H), used after the loop; the outer loop stores c[k & 15].
- Refusal shapes too: an update after the break test (lands in T), a store in the body (H holds a store).
MODE c: the same kernel as mode a with every GUARD counted (one.sh's COUNT statistics; never the differential).
MODE s: a scalar kernel K(p, q) for bdc + RTL (no arrays: the loads become pure functions of i)."""
import random
import sys

R = random.Random(int(sys.argv[1]))
MODE = sys.argv[2] if len(sys.argv) > 2 else "a"
NAME = sys.argv[3] if len(sys.argv) > 3 else "K"
LIM = {"int": ("2147483647", "(-2147483647 - 1)"), "long long": ("9223372036854775807LL", "(-9223372036854775807LL - 1)")}
UT = {"int": "unsigned", "long long": "unsigned long long", "short": "unsigned", "unsigned": "unsigned"}
uid = [0]


def ld(arr, idx):
    if MODE == "s":   # scalar: a "load" is a pure hash of the index and the inputs
        k = {"a": "p", "b": "q"}[arr]
        return "((int)(((unsigned)(%s) * 2654435761u) ^ (unsigned)%s) >> 28)" % (idx, k)
    return "%s[(%s) & 15]" % (arr, idx)


def loop(ind, outer_k):
    uid[0] += 1
    u = uid[0]
    it = R.choice(["int", "int", "int", "unsigned", "short", "long long"])
    i = "i%d" % u
    S = R.choice([1, 1, 2, 3, -1, -2]) if it != "unsigned" else R.choice([1, 2, 1])
    srcs = ["0", "1", "p", "q", "n"] + ([outer_k] if outer_k else [])
    if it in LIM and R.random() < 0.3:
        hi, lo = LIM[it]
        init = R.choice(["%s - %d" % (hi, R.randint(0, 9)), "%s + %d" % (lo, R.randint(0, 9))])
    else:
        init = R.choice(srcs + ["3", "-4"] if it != "unsigned" else srcs + ["3"])
    if S > 0:
        cmp = R.choice(["<", "<", "<="] + (["!="] if S == 1 else []))
        bnd = R.choice(["16", "n", "q", "101", "p"] + ([LIM[it][0]] if it in LIM else []) + ([outer_k] if outer_k else []))
    else:
        cmp = R.choice([">", ">="])
        bnd = R.choice(["0", "-1", "q", "p", "n"] + ([LIM[it][1]] if it in LIM else []))
    ut = UT[it]
    guard = ""
    if it in LIM:
        hi, lo = LIM[it]
        guard = "%s > %s - %d" % (i, hi, S) if S > 0 else "%s < %s + %d" % (i, lo, -S)
        if MODE == "c":   # count mode: the same kernel, each guard counted when it fires (statistics only)
            guard = "GUARD(%s)" % guard
    limit = "(%s)(%s - (%s)) > 40u" % (ut, i, init) if S > 0 else "(%s)((%s) - %s) > 40u" % (ut, init, i)
    if it == "short":
        limit = "(unsigned)((int)%s - (int)(%s)) > 40u" % (i, init) if S > 0 else "(unsigned)((int)(%s) - (int)%s) > 40u" % (init, i)
    pre, uses_v = [], False
    r = R.random()
    if r < 0.35:
        pre.append("%s  v = %s;" % (ind, ld(R.choice("ab"), i)))
        uses_v = True
    elif r < 0.6:
        pre.append("%s  s = s * 31u + (unsigned)%s;" % (ind, ld("a", i)))
    elif r < 0.7:
        pre.append("%s  s ^= (unsigned)%s;" % (ind, i))
    conds = ["%s == x" % ld("a", i), "%s > x" % ld("a", i), "%s == x" % ld("b", i),
             "(unsigned)%s + (unsigned)%s == (unsigned)x" % (ld("a", i), ld("b", i)), "s > (unsigned)q", "%s == x" % i,
             "(%s & 3) == 1" % ld("a", i)]
    if uses_v:
        conds += ["v == x", "v < x"]
    cond = R.choice(conds)
    if R.random() < 0.3:
        cond = "!(%s)" % cond
    brk = " || ".join([c for c in (guard, limit) if c] + [cond])
    k = R.random()
    if k < 0.3:
        ex = "break;"
    elif k < 0.55:
        ex = "{ r = (int)%s; break; }" % i
    elif k < 0.75:
        ex = "{ found = 1; r = (int)s; break; }"
    else:
        ex = "return (int)((%s)%s * 7u + s + (unsigned)r);" % (ut, i)
    body = pre[:]
    inv = R.random() < 0.15
    if inv:
        body.append("%s  if (!(%s)) {} else %s" % (ind, brk, ex))
    else:
        body.append("%s  if (%s) %s" % (ind, brk, ex))
    p2 = R.random()
    if p2 < 0.15:
        body.append("%s  s += 7u;" % ind)                       # after the break test: T is not just update + test
    elif p2 < 0.22 and MODE != "s":
        body.append("%s  c[%s & 15] = (int)s;" % (ind, i))      # a store in the loop
    step = "%s += %d" % (i, S) if S > 0 else "%s -= %d" % (i, -S)
    out = ["%s%s %s; r = -1; found = 0;" % (ind, it, i),
           "%sfor (%s = %s; %s %s %s; %s) {" % (ind, i, init, i, cmp, bnd, step)] + body + ["%s}" % ind]
    out.append("%sacc = acc * 33u + (%s)%s + (unsigned)r * 5u + (unsigned)found + s;" % (ind, ut, i))
    return out


def construct(ind):
    if R.random() < 0.45:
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
if MODE == "s":
    print("""// generated by formal/tools-A/exitmerge/gen.py %s s %s (scratch kernel, never committed to kernels/)
#include "%s.h"
#include "dynamatic/Integration.h"

int %s(in_int_t p, in_int_t q) {
  int n = (int)((unsigned)p & 15u), x = (int)(((unsigned)q * 2654435761u) >> 28);
  unsigned s = (unsigned)p ^ 0x9e3779b9u, acc = 1u;
  int v = 0, r = -1, found = 0;
%s
  return (int)(acc ^ s ^ (unsigned)v);
}

int main(void) {
  in_int_t p = 12345, q = -7;
  CALL_KERNEL(%s, p, q);
  return 0;
}""" % (sys.argv[1], NAME, NAME, NAME, "\n".join(body), NAME))
    sys.exit(0)
print("""// generated by formal/tools-A/exitmerge/gen.py %s%s
int K(int a[16], int b[16], int c[16], int n, int p, int q, int x) {
  unsigned s = (unsigned)p ^ 0x9e3779b9u, acc = 1u;
  int v = 0, r = -1, found = 0;
%s
  return (int)(acc ^ s ^ (unsigned)v);
}""" % (sys.argv[1], "\nextern unsigned long gk_guard_hits;\n#define GUARD(x) ((x) ? (gk_guard_hits++, 1) : 0)" if MODE == "c" else "",
                "\n".join(body)))
