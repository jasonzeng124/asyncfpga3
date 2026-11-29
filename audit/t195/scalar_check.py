#!/usr/bin/env python3
"""T195: own check of a scalar (v1-vector) kernel's board run: gcc-compiled kernel C (-O0 -fwrapv, the kernel's own
source, main renamed, a stub Integration.h) on every BENCHRES call's op0 / op1; compares odata and the signature fold
(s = rotl1(s) ^ r over the call's n runs). Result printed as the 32-bit pattern (signed returns sign-extended).
usage: scalar_check.py K SRC.c INCDIR BOARD.log WORKDIR"""
import os, re, subprocess, sys
K, src, inc, log, wd = sys.argv[1:6]
os.makedirs(wd, exist_ok=True)
txt = open(src).read()
m = re.search(r"^\s*([A-Za-z_][\w ]*?)\s+" + K + r"\s*\(([^)]*)\)\s*\{", txt, re.M)
ret, args = m.group(1).strip(), m.group(2).strip()
alist = [a.strip() for a in args.split(",")] if args and args != "void" else []
types = [" ".join(a.split()[:-1]) for a in alist]
signed = not ret.startswith("u") and ret not in ("unsigned", "uint32_t")
hdr = os.path.join(os.path.dirname(os.path.abspath(src)), K + ".h")
wide = os.path.exists(hdr) and re.search(r"typedef\s+long\s+long\s+in_int_t", open(hdr).read()) is not None
if wide and len(types) == 1:   # one 64-bit argument: the bench passes it as two words, low then high
    call = "%s((%s)(((uint64_t)a1 << 32) | a0))" % (K, types[0])
else:
    call = "%s(%s)" % (K, ", ".join("(%s)a%d" % (t, i) for i, t in enumerate(types)))
width = {"int16_t": 16, "uint16_t": 16, "int8_t": 8, "uint8_t": 8}.get(ret, 32)
h = os.path.join(wd, "h.c")
open(h, "w").write("""#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#define main kernel_orig_main
#include "%s"
#undef main
int main(void) { unsigned a0, a1; while (scanf("%%x %%x", &a0, &a1) == 2) { %s r = %s; printf("%%08x\\n", (unsigned)(%s)r); } return 0; }
""" % (os.path.abspath(src), ret, call, "int32_t" if signed else "uint32_t"))
exe = os.path.join(wd, "h")
subprocess.run(["gcc", "-O0", "-fwrapv", "-w"] + (["-DIN_INT_T_DEFINED"] if wide else []) + ["-I", inc, "-I", os.path.dirname(os.path.abspath(src)), h, "-o", exe], check=True)
rows = re.findall(r"BENCHRES batch=(\d+) .*?op0=([0-9a-f]+) op1=([0-9a-f]+) n=(\d+) completed=(\d+) .*?sig=([0-9a-f]+) odata=([0-9a-f]+) .*?ill=([0-9a-f]+) .*?(DONE|HANG)", open(log).read())
inp = "".join("%s %s\n" % (r[1], r[2]) for r in rows)
out = subprocess.run([exe], input=inp, capture_output=True, text=True, timeout=600).stdout.split()
M = 0xFFFFFFFF
def sig(r, n):
    s = 0
    for _ in range(n): s = (((s << 1) & M) | (s >> 31)) ^ r
    return s
ok = 0
for r, e in zip(rows, out):
    msk = (1 << width) - 1
    e = int(e, 16) & msk; n = int(r[3])
    good = int(r[6], 16) & msk == e and int(r[5], 16) == sig(int(r[6], 16), n) and (int(r[6], 16) >> width) in (0, msk if width < 32 else 0) and r[4] == r[3] and r[8] == "DONE" and int(r[7], 16) == 0
    ok += good
    if not good: print("  MISMATCH batch %s op0 %s op1 %s: board %s, C %08x" % (r[0], r[1], r[2], r[6], e))
print("%s: %s %s(%s)%s%s: own C oracle %d / %d calls right (board log %d BENCHRES)" % (K, ret, K, ", ".join(types), " [64-bit arg from op0 | op1 << 32]" if wide and len(types) == 1 else "", " [compared at %d bits]" % width if width < 32 else "", ok, len(out), len(rows)))
