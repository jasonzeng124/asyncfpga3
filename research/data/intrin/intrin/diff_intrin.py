#!/usr/bin/env python3
"""diff_intrin.py WORK [F ...] -- native differential of bdc/fe_intrin.py, one case per (intrinsic, width, flag or
constant amount): a function calling the intrinsic (LLVM's own semantics, lowered by clang's x86 backend) against the
same function after fe_intrin.py (KERNEL = that function), both compiled by dynamatic's clang -O0 (no IR pass that
could fold the expansion back), run on the same inputs, every output compared.
Inputs per case: widths 8 / 16 / 32 / 64; 1-operand intrinsics: every value for N <= 16, else ~110 edge values (0, 1,
-1, MIN, MAX, MIN+1, MAX-1, every 2^k and 2^k +- 1, byte patterns) and 200000 random; 2 operands: all pairs for N = 8,
else edge x edge and 300000 random pairs; fshl / fshr with a variable amount: edge / random a, b and the amount over
0 .. 3N-1 and random; a constant amount: 0, 1, N/2, N-1, N, N+1, 2N-1, 2N+3, -1 (as N bits) as separate cases.
Inputs where the original is poison are not compared (abs(MIN) with is_int_min_poison = true, ctlz / cttz(0) with
is_zero_poison = true); the same calls with the flag false compare them.
FE_INTRIN_NEG=F in the environment makes F's expansion wrong on purpose (bdc/fe_intrin.py): F's cases must FAIL.
Prints one line per case and a summary line: DIFF PASS n/n (or DIFF FAIL k/n)."""
import os
import random
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
FE = os.path.join(REPO, "bdc", "fe_intrin.py")
CLANG = os.path.join(REPO, "dynamatic", "build", "llvm-project", "bin", "clang")
OPT = os.path.join(REPO, "dynamatic", "build", "llvm-project", "bin", "opt")
W = [8, 16, 32, 64]


def cases(sel):
    out = []  # (id, F, N, arity, argtext(fmt with %a %b %c), note)
    i = 0

    def add(f, n, ar, args, note):
        nonlocal i
        if sel and f not in sel:
            return
        out.append(("c%d" % i, f, n, ar, args, note))
        i += 1
    for n in W:
        t = "i%d" % n
        for fl in ("false", "true"):
            add("abs", n, 1, "%s %%a, i1 %s" % (t, fl), "poison_min=%s" % fl)
            add("ctlz", n, 1, "%s %%a, i1 %s" % (t, fl), "zero_poison=%s" % fl)
            add("cttz", n, 1, "%s %%a, i1 %s" % (t, fl), "zero_poison=%s" % fl)
        add("ctpop", n, 1, "%s %%a" % t, "")
        add("bitreverse", n, 1, "%s %%a" % t, "")
        if n >= 16:
            add("bswap", n, 1, "%s %%a" % t, "")
        for f in ("uadd.sat", "usub.sat", "sadd.sat", "ssub.sat"):
            add(f, n, 2, "%s %%a, %s %%b" % (t, t), "")
        for f in ("fshl", "fshr"):
            add(f, n, 3, "%s %%a, %s %%b, %s %%c" % (t, t, t), "variable amount")
            for s in sorted({0, 1, n // 2, n - 1, n, n + 1, 2 * n - 1, 2 * n + 3, (1 << n) - 1}):
                sv = s - (1 << n) if s >> (n - 1) else s
                add(f, n, 2, "%s %%a, %s %%b, %s %d" % (t, t, t, sv), "constant amount %d" % sv)
    return out


def edges(n):
    m = (1 << n) - 1
    v = {0, 1, m, 1 << (n - 1), (1 << (n - 1)) - 1, (1 << (n - 1)) + 1, m - 1}
    for k in range(n):
        v |= {1 << k, ((1 << k) + 1) & m, ((1 << k) - 1) & m, m ^ (1 << k)}
    for b in (0x55, 0xAA, 0x33, 0xCC, 0x0F, 0xF0, 0x80, 0x7F, 0x01, 0xFE, 0x12, 0xA5):
        v.add(int.from_bytes(bytes([b]) * (n // 8), "little"))
    v.add(int.from_bytes(bytes(range(1, n // 8 + 1)), "little") & m)
    return sorted(v)


def poison(f, note, n, a):
    if f == "abs" and note == "poison_min=true" and a == 1 << (n - 1):
        return True
    if f in ("ctlz", "cttz") and note == "zero_poison=true" and a == 0:
        return True
    return False


def inputs(f, n, ar, note, rng):
    m = (1 << n) - 1
    E = edges(n)
    out = []
    if ar == 1:
        vals = range(1 << n) if n <= 16 else E
        out = [(a, 0, 0) for a in vals if not poison(f, note, n, a)]
    elif ar == 2:
        if n == 8:
            out = [(a, b, 0) for a in range(256) for b in range(256)]
        else:
            out = [(a, b, 0) for a in E for b in E]
    else:
        sh = list(range(3 * n)) + [m, m - 1, 1 << (n - 1)]
        E2 = E if n <= 16 else E[::3]
        out = [(a, b, s) for a in E2[::2] for b in E2[::2] for s in sh]
        out += [(rng.getrandbits(n), rng.getrandbits(n), s) for s in sh for _ in range(300)]
    return out


def main():
    work = os.path.abspath(sys.argv[1])
    sel = set(sys.argv[2:])
    os.makedirs(work, exist_ok=True)
    rng = random.Random(20261222)
    cs = cases(sel)
    mods, decls, cdecl, ccall, data = [], set(), [], [], []
    for cid, f, n, ar, args, note in cs:
        t = "i%d" % n
        conv = ("  %%a = trunc i64 %%A to %s\n  %%b = trunc i64 %%B to %s\n  %%c = trunc i64 %%C to %s\n" % (t, t, t)
                if n < 64 else "  %a = add i64 %A, 0\n  %b = add i64 %B, 0\n  %c = add i64 %C, 0\n")
        ret = "  %%R = zext %s %%r to i64\n  ret i64 %%R\n" % t if n < 64 else "  %R = add i64 %r, 0\n  ret i64 %R\n"
        body = "%s  %%r = call %s @llvm.%s.%s(%s)\n%s" % (conv, t, f, t, args, ret)
        src = os.path.join(work, cid + ".ll")
        dst = os.path.join(work, cid + ".new.ll")
        open(src, "w").write("define i64 @new_%s(i64 %%A, i64 %%B, i64 %%C) {\n%s}\n" % (cid, body))
        r = subprocess.run([sys.executable, FE, src, dst, "new_" + cid, OPT], capture_output=True, text=True)
        if r.returncode or "rewrote" not in r.stdout:
            print("CASE %s llvm.%s.%s (%s): fe_intrin did not rewrite: %s %s" % (cid, f, t, note, r.stdout.strip(),
                                                                                 r.stderr.strip()[-200:]))
            data.append(None)
            continue
        new = open(dst).read()
        mods.append("define i64 @ref_%s(i64 %%A, i64 %%B, i64 %%C) {\n%s}\n" % (cid, body))
        mods.append(new)
        decls.add("declare %s @llvm.%s.%s(%s)" % (t, f, t, ", ".join(
            [t] * (3 if f in ("fshl", "fshr") else 2 if ar == 2 else 1) + (["i1"] if f in ("abs", "ctlz", "cttz") else []))))
        cdecl.append("unsigned long long ref_%s(unsigned long long, unsigned long long, unsigned long long);\n"
                     "unsigned long long new_%s(unsigned long long, unsigned long long, unsigned long long);" % (cid, cid))
        ins = inputs(f, n, ar, note, rng)
        fn = os.path.join(work, cid + ".in")
        with open(fn, "w") as fh:
            for a, b, c in ins:
                fh.write("%x %x %x\n" % (a, b, c))
        exh = (ar == 1 and n <= 16) or (ar == 2 and n == 8)
        skip = (1 << (n - 1)) if (f == "abs" and note.endswith("true")) else 0
        hs = 1 if note.endswith("true") and f in ("abs", "ctlz", "cttz") else 0
        ccall.append('  run("%s llvm.%s.%s (%s)", "%s", ref_%s, new_%s, %d, 0x%xULL, 0x%xULL, %d);' % (
            cid, f, t, note, fn, cid, cid, 0 if exh else 200000, (1 << n) - 1, skip, hs))
        data.append(len(ins))
    ll = os.path.join(work, "all.ll")
    open(ll, "w").write("\n".join(mods) + "\n" + "\n".join(sorted(decls)) + "\n")
    c = os.path.join(work, "drv.c")
    open(c, "w").write(r"""#include <stdio.h>
typedef unsigned long long u64;
typedef u64 (*fn)(u64, u64, u64);
%s
static int ncase, nfail;
static u64 st = 0x9E3779B97F4A7C15ULL;
static u64 xs(void) { st ^= st << 13; st ^= st >> 7; st ^= st << 17; return st; }
static long n, bad;
static void one(const char *name, fn ref, fn nw, u64 a, u64 b, u64 c) {
  u64 x = ref(a, b, c), y = nw(a, b, c); n++;
  if (x != y) { if (bad < 3) printf("  MISMATCH %%s a=%%llx b=%%llx c=%%llx ref=%%llx new=%%llx\n", name, a, b, c, x, y); bad++; }
}
static void run(const char *name, const char *path, fn ref, fn nw, long nr, u64 mask, u64 skip, int hasskip) {
  FILE *f = fopen(path, "r"); u64 a, b, c; n = 0; bad = 0;
  while (fscanf(f, "%%llx %%llx %%llx", &a, &b, &c) == 3) one(name, ref, nw, a, b, c);
  fclose(f);
  for (long i = 0; i < nr; i++) {
    a = xs(); b = xs(); c = xs();
    if (i & 1) c &= 0xff;          /* half the draws: a small amount (fshl / fshr), the other half any */
    if (hasskip && (a & mask) == skip) continue;
    one(name, ref, nw, a, b, c);
  }
  ncase++;
  if (bad || n == 0) nfail++;
  printf("%%s %%s: %%ld inputs, %%ld differ\n", bad || n == 0 ? "FAIL" : "PASS", name, n, bad);
}
int main(void) {
%s
  printf("DIFF %%s %%d/%%d cases%%s\n", nfail ? "FAIL" : "PASS", nfail ? nfail : ncase, ncase, nfail ? " fail" : " pass");
  return nfail != 0;
}
""" % ("\n".join(cdecl), "\n".join(ccall)))
    exe = os.path.join(work, "drv")
    r = subprocess.run([CLANG, "-O0", "-w", "-o", exe, c, ll], capture_output=True, text=True)
    if r.returncode:
        print("COMPILE FAILED: " + r.stderr[-800:])
        sys.exit(2)
    r = subprocess.run([exe], capture_output=True, text=True)
    sys.stdout.write(r.stdout)
    miss = sum(1 for d in data if d is None)
    if miss:
        print("DIFF FAIL: %d case(s) not rewritten" % miss)
        sys.exit(1)
    sys.exit(r.returncode)


if __name__ == "__main__":
    main()
