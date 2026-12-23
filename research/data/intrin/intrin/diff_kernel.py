#!/usr/bin/env python3
"""diff_kernel.py KERNEL REF.ll NEW.ll WORK -- native differential of one kernel's IR: REF.ll (bdc/frontend.sh's step-4
output, the intrinsic calls as LLVM defines them) against NEW.ll (after step 4i, or the final clang.opt.ll the frontend
hands to translate-llvm-to-std), each compiled by dynamatic's clang -O0 with its symbols renamed (KERNEL -> KERNEL_ref /
KERNEL_new, main dropped), called on the same inputs by a driver written here, every result compared.
Kernels: modul64 (x, y, z: 64-bit; edge values of each (0, 1, 2^63, 2^64-1, 2^k +- 1, the benchmark's own a, b, m)
crossed, then 300000 random triples, half of them with x < z) and complexdiv (400 calls of 1000 elements: b_r, b_i in
[-40, 40], [-4096, 4096] and [-2^29, 2^29] with every 4th element a tie |b_r| = |b_i|; b_r = b_i = 0 and INT_MIN are
not drawn (a divide by zero; abs(INT_MIN) is UB in C, poison in the IR), |a| < 2^28 so no nsw operation overflows).
Prints one line: KDIFF PASS / FAIL kernel, inputs, differing outputs (and the first few that differ)."""
import os
import re
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
CLANG = os.path.join(REPO, "dynamatic", "build", "llvm-project", "bin", "clang")

DRV = {
    "modul64": r"""
#include <stdio.h>
#include <stdint.h>
int modul64_ref(uint64_t, uint64_t, uint64_t);
int modul64_new(uint64_t, uint64_t, uint64_t);
static uint64_t st = 0x243F6A8885A308D3ULL;
static uint64_t xs(void) { st ^= st << 13; st ^= st >> 7; st ^= st << 17; return st; }
static long n, bad;
static void one(uint64_t x, uint64_t y, uint64_t z) {
  int a = modul64_ref(x, y, z), b = modul64_new(x, y, z); n++;
  if (a != b) { if (bad < 4) printf("  differ x=%llx y=%llx z=%llx ref=%08x new=%08x\n", (unsigned long long)x,
                                   (unsigned long long)y, (unsigned long long)z, a, b); bad++; }
}
int main(void) {
  uint64_t e[200]; int ne = 0;
  uint64_t base[] = {0, 1, 2, 3, 0x8000000000000000ULL, 0x7fffffffffffffffULL, 0xffffffffffffffffULL,
                     0xfffffffffffffffeULL, 0x0549372187237fefULL, 0xfae849273928f89fULL, 0x0123456789abcdefULL};
  for (int i = 0; i < 11; i++) e[ne++] = base[i];
  for (int k = 1; k < 64; k += 3) { e[ne++] = 1ULL << k; e[ne++] = (1ULL << k) + 1; e[ne++] = (1ULL << k) - 1; }
  for (int i = 0; i < ne; i++) for (int j = 0; j < ne; j++) for (int k = 0; k < ne; k += 5) one(e[i], e[j], e[k]);
  for (long i = 0; i < 300000; i++) {
    uint64_t x = xs(), y = xs(), z = xs();
    if (i & 1) { if (z == 0) z = 1; x %= z; }   /* half: the original's precondition x < z */
    if ((i & 7) == 2) z >>= (xs() & 63);
    one(x, y, z);
  }
  printf("KDIFF %s modul64: %ld inputs, %ld differ\n", bad ? "FAIL" : "PASS", n, bad);
  return bad != 0;
}
""",
    "complexdiv": r"""
#include <stdio.h>
#include <stdint.h>
void complexdiv_ref(int *, int *, int *, int *, int *, int *);
void complexdiv_new(int *, int *, int *, int *, int *, int *);
static uint64_t st = 0x13198A2E03707344ULL;
static uint64_t xs(void) { st ^= st << 13; st ^= st >> 7; st ^= st << 17; return st; }
static int rnd(int lo, int hi) { return lo + (int)(xs() % (uint64_t)(hi - lo + 1)); }
int main(void) {
  static int ai[1000], ar[1000], bi[1000], br[1000], ci0[1000], cr0[1000], ci1[1000], cr1[1000];
  long n = 0, bad = 0;
  for (int call = 0; call < 400; call++) {
    int B = call % 3 == 0 ? 40 : call % 3 == 1 ? 4096 : (1 << 29);
    for (int i = 0; i < 1000; i++) {
      int x, y;
      do {
        if (i % 4 == 0) { int m = rnd(0, B); x = (xs() & 1) ? m : -m; y = (xs() & 1) ? m : -m; }
        else { x = rnd(-B, B); y = rnd(-B, B); }
      } while (x == 0 && y == 0);
      br[i] = x; bi[i] = y; ar[i] = rnd(-(1 << 28), 1 << 28); ai[i] = rnd(-(1 << 28), 1 << 28);
      ci0[i] = ci1[i] = 0x5a5a5a5a; cr0[i] = cr1[i] = 0x3c3c3c3c;
    }
    complexdiv_ref(ai, ar, bi, br, ci0, cr0);
    complexdiv_new(ai, ar, bi, br, ci1, cr1);
    for (int i = 0; i < 1000; i++) {
      n++;
      if (ci0[i] != ci1[i] || cr0[i] != cr1[i]) {
        if (bad < 4) printf("  differ call %d i %d: b_r=%d b_i=%d a_r=%d a_i=%d ref=(%d,%d) new=(%d,%d)\n", call, i,
                            br[i], bi[i], ar[i], ai[i], cr0[i], ci0[i], cr1[i], ci1[i]);
        bad++;
      }
    }
  }
  printf("KDIFF %s complexdiv: %ld elements, %ld differ\n", bad ? "FAIL" : "PASS", n, bad);
  return bad != 0;
}
""",
}


def prep(src, dst, kern, tag):
    t = open(src).read()
    t = re.sub(r"@%s\(" % re.escape(kern), "@%s_%s(" % (kern, tag), t)
    t = re.sub(r"@main\(", "@main_unused_%s(" % tag, t)
    open(dst, "w").write(t)


def main():
    kern, ref, new, work = sys.argv[1], sys.argv[2], sys.argv[3], os.path.abspath(sys.argv[4])
    os.makedirs(work, exist_ok=True)
    objs = []
    for tag, src in (("ref", ref), ("new", new)):
        ll = os.path.join(work, "%s_%s.ll" % (kern, tag))
        prep(src, ll, kern, tag)
        o = ll[:-3] + ".o"
        r = subprocess.run([CLANG, "-O0", "-w", "-c", ll, "-o", o], capture_output=True, text=True)
        if r.returncode:
            print("KDIFF COMPILE FAILED %s %s: %s" % (kern, tag, r.stderr[-500:]))
            sys.exit(2)
        objs.append(o)
    c = os.path.join(work, "drv_%s.c" % kern)
    open(c, "w").write(DRV[kern])
    exe = os.path.join(work, "drv_%s" % kern)
    r = subprocess.run([CLANG, "-O1", "-w", "-o", exe, c] + objs, capture_output=True, text=True)
    if r.returncode:
        print("KDIFF LINK FAILED %s: %s" % (kern, r.stderr[-500:]))
        sys.exit(2)
    r = subprocess.run([exe], capture_output=True, text=True)
    sys.stdout.write(r.stdout)
    if r.returncode < 0:   # a trap (SIGFPE: a divide by zero the reference never makes) is a difference too
        print("KDIFF FAIL %s: the driver died on signal %d (the reference never traps on these inputs)"
              % (kern, -r.returncode))
        sys.exit(1)
    sys.exit(r.returncode)


if __name__ == "__main__":
    main()
