#!/usr/bin/env python3
"""gen.py SEED [STORE_P [MODE]] > K.c -- a random kernel for the if-conversion differential (formal A106, 2026-12-22).

UB-free C for every input (so every build of it must agree on every input): the state s0..s4 is unsigned; signed
arithmetic appears only in GUARDED patterns whose taken side cannot overflow or over-shift, while the other side of
the same branch can (an nsw add / mul whose overflow, or a shift by >= 32, is poison in LLVM): exactly the ops the
question asks about, executed on the discarded side once the diamond is a select. Loads: a[i], b[i] (reloads in arms
are the pattern fe_ifconv reuses), a[i ^ 1] (never loaded by the branching block: refused). Stores: c[i] (the harness
passes c == a in a third of the calls, so a store in the branching block after its load, then a reload in an arm,
is a real read-after-write). Nesting up to depth 3, if-without-else (triangles), else-if ladders, 4-5 values per arm
(joins with more than 3 phis), and shared joins (simplifycfg merges the join of a nested if into its parent's).
MODE s: a scalar suite kernel (gen.py SEED 0 s NAME), for the bdc + RTL check (rtl.sh).
MODE r (even seeds): loads in place (arms reload a[i] / b[i]); MODE p (odd seeds): every load once at the top of the
body, so the arms are pure and nested patterns convert."""
import random
import sys

R = random.Random(int(sys.argv[1]))
V = ["s0", "s1", "s2", "s3", "s4"]
STORE_P = float(sys.argv[2]) if len(sys.argv) > 2 else 0.12
MODE = sys.argv[3] if len(sys.argv) > 3 else ("p" if int(sys.argv[1]) % 2 else "r")
if MODE == "s":
    STORE_P = 0.0


def atom():
    r = R.random()
    if r < 0.45:
        return R.choice(V)
    if r < 0.65:
        return "(unsigned)a[i]"
    if r < 0.78:
        return "(unsigned)b[i]"
    if r < 0.82:
        return "(unsigned)a[i ^ 1]"
    return "%du" % R.choice([0, 1, 2, 3, 5, 7, 255, 1000, 65535, 0x7fffffff, 0x80000000, 0xffffffff])


def expr(d=0):
    if d >= 2 or R.random() < 0.35:
        return atom()
    op = R.choice(["+", "-", "*", "&", "|", "^", ">>", "<<"])
    if op in (">>", "<<"):
        return "(%s %s (%s & 31u))" % (expr(d + 1), op, atom())
    return "(%s %s %s)" % (expr(d + 1), op, expr(d + 1))


def cond():
    r = R.random()
    if r < 0.25:
        return "a[i] > %d" % R.choice([0, -5, 100, 100000])
    if r < 0.4:
        return "a[i] < b[i]"
    if r < 0.55:
        return "(int)%s < (int)%s" % (expr(1), expr(1))
    if r < 0.7:
        return "(%s & %du) != 0" % (expr(1), R.choice([1, 2, 4, 8, 3]))
    if r < 0.8:
        return "%s == %s" % (expr(1), expr(1))
    if r < 0.9:
        return "(%s) && (%s)" % ("a[i] > 0", "(%s & 1u) == 0" % expr(1))   # && : source-rewriter makes it &
    return "%s > %s" % (expr(1), expr(1))


def guarded(ind):
    """A diamond whose discarded side may compute poison (LLVM) / garbage (hardware)."""
    x, y = R.choice(V), R.choice(V)
    k = R.random()
    if k < 0.25:   # nsw add, overflows only when the guard is false
        return ["%sif (a[i] < 100000) %s = (unsigned)(a[i] + 2000000000); else %s = %s;" % (ind, x, x, expr(1))]
    if k < 0.45:   # nsw mul
        return ["%sif ((unsigned)a[i] + 1000u < 2000u) %s = (unsigned)(a[i] * 1000000); else %s = %s + 1u;" % (ind, x, x, y)]
    if k < 0.7:    # shl by >= 32 on the discarded side
        sh = R.choice(["((unsigned)b[i] & 63u)", "(%s & 63u)" % R.choice(V)])
        return ["%s{ unsigned sh = %s; if (sh < 32u) %s = %s << sh; else %s = %s; }" % (ind, sh, x, expr(1), x, y)]
    if k < 0.85:   # signed ashr by >= 32
        return ["%s{ unsigned sh = (unsigned)b[i] & 63u; if (sh < 32u) %s = (unsigned)(a[i] >> sh); else %s = %s ^ 5u; }"
                % (ind, x, x, y)]
    # nsw sub with a reload
    return ["%sif (a[i] > -100000) %s = (unsigned)(a[i] - 2000000000); else %s = (unsigned)a[i];" % (ind, x, x)]


def stmts(depth, n, ind):
    out = []
    for _ in range(n):
        r = R.random()
        if r < 0.38 and depth < 3:
            out.append("%sif (%s) {" % (ind, cond()))
            out += stmts(depth + 1, R.randint(1, 4), ind + "  ")
            e = R.random()
            if e < 0.3:
                out.append("%s}" % ind)                      # triangle
            elif e < 0.5 and depth < 2:
                out.append("%s} else if (%s) {" % (ind, cond()))
                out += stmts(depth + 1, R.randint(1, 3), ind + "  ")
                out.append("%s} else {" % ind)
                out += stmts(depth + 1, R.randint(1, 3), ind + "  ")
                out.append("%s}" % ind)
            else:
                out.append("%s} else {" % ind)
                out += stmts(depth + 1, R.randint(1, 4), ind + "  ")
                out.append("%s}" % ind)
        elif r < 0.52:
            out += guarded(ind)
        elif r < 0.52 + STORE_P:
            out.append("%sc[i] = (int)%s;" % (ind, expr(1)))
        else:
            out.append("%s%s = %s;" % (ind, R.choice(V), expr()))
    return out


body = stmts(0, R.randint(2, 6), "    ")
if MODE == "s":   # scalar suite kernel NAME(p, q) for bdc/simcheck.py --c-oracle: no arrays, x / y / x1 from the state
    name = sys.argv[4]
    body = ["    int x = (int)(s0 ^ (unsigned)p), y = (int)(s1 + (unsigned)q), x1 = (int)(s2 * 2654435761u);"] + [
        l.replace("a[i ^ 1]", "x1").replace("a[i]", "x").replace("b[i]", "y") for l in body]
    print("""// generated by formal/tools-A/ifconv/gen.py %s 0 s %s (scratch kernel, never committed to kernels/)
#include "%s.h"
#include "dynamatic/Integration.h"

int %s(in_int_t p, in_int_t q) {
  unsigned s0 = (unsigned)p, s1 = (unsigned)q, s2 = 3u, s3 = 0x9e3779b9u, s4 = (unsigned)p ^ 77u;
  for (int i = 0; i < 6; i++) {
%s
  }
  return (int)(s0 ^ (s1 * 3u) ^ (s2 * 5u) ^ (s3 * 7u) ^ (s4 * 11u));
}

int main(void) {
  in_int_t p = 12345, q = -7;
  CALL_KERNEL(%s, p, q);
  return 0;
}""" % (sys.argv[1], name, name, name, "\n".join(body), name))
    sys.exit(0)
if MODE == "p":   # pure mode: the loads once at the top of the body, so the arms are pure and convert more often
    body = ["    int x = a[i], y = b[i], x1 = a[i ^ 1];"] + [l.replace("a[i ^ 1]", "x1").replace("a[i]", "x").replace(
        "b[i]", "y") for l in body]
print("""// generated by formal/tools-A/ifconv/gen.py %s
unsigned K(int a[16], int b[16], int c[16], int n, int p, int q) {
  unsigned s0 = (unsigned)p, s1 = (unsigned)q, s2 = 3u, s3 = 0x9e3779b9u, s4 = (unsigned)p ^ 77u;
  for (int i = 0; i < n; i++) {
%s
  }
  return s0 ^ (s1 * 3u) ^ (s2 * 5u) ^ (s3 * 7u) ^ (s4 * 11u);
}""" % (sys.argv[1], "\n".join(body)))
