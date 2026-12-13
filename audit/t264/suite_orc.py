#!/usr/bin/env python3
"""T264: the audit's own oracle for the suite kernels BDC_TRIP_SPLIT=3 changes: the kernel's C compiled with gcc (-O1
-fwrapv), own driver (main renamed away, CALL_KERNEL stubbed), every call of research's vector file on the same arrays,
RUNS kernel calls per vector call without refilling (as the bench), arrays read back after.  Output in the audit's RES / RB
form (t262/cmp.py).  A scalar (v1) vector file is rewritten as v2 (`// benchvec words=2 mems=0`) for the testbench.
usage: suite_orc.py RS K OUTDIR [RUNS] -> OUTDIR/vec/K.hex, OUTDIR/exp/K.txt"""
import os, re, subprocess, sys
RS, K, OUT = sys.argv[1:4]; RUNS = int(sys.argv[4]) if len(sys.argv) > 4 else 2
SPEC = {   # kernel: (C dir, scalar params in order, arrays [(name, elements, C declarator)], returns int)
    "countloop": ("kernels/countloop", ["a", "n"], [], True),
    "horner": ("kernels/horner", ["x", "n"], [], True),
    "twoloops": ("kernels/twoloops", ["a", "n"], [], True),
    "varshift": ("kernels/varshift", ["x", "n"], [], True),
    "image_resize": ("dynamatic/integration-test/image_resize", ["c"], [("a", 900, "a[N][N]")], False),
    "share_test_2": ("dynamatic/integration-test/sharing/share_test_2", [], [("a", 100, "a[N]")], False),
    "iterative_sqrt": ("research/data/suite/dynsrc/iterative_sqrt", ["n", "-"], [], True),   # "-": the vector's unused word
    "lfsrfind": ("kernels/lfsrfind", ["seed", "key"], [], True),
}
cdir, scal, arrs, ret = SPEC[K]
vsrc = f"{RS}/kernels/{K}/vec.hex" if os.path.exists(f"{RS}/kernels/{K}/vec.hex") else f"{RS}/research/data/suite/vec/{K}.hex"
txt = open(vsrc).read()
v2 = txt.startswith("// benchvec")
words = [int(x, 16) for x in re.sub(r"//[^\n]*", " ", txt).split()]
per = len(scal) + sum(n for _, n, _ in arrs)
assert len(words) % per == 0, (len(words), per)
calls = [words[i:i + per] for i in range(0, len(words), per)]
os.makedirs(f"{OUT}/vec", exist_ok=True); os.makedirs(f"{OUT}/exp", exist_ok=True); os.makedirs(f"{OUT}/orc/dynamatic", exist_ok=True)
open(f"{OUT}/orc/dynamatic/Integration.h", "w").write("#define CALL_KERNEL(f, ...) f(__VA_ARGS__)\n")
with open(f"{OUT}/vec/{K}.hex", "w") as f:
    f.write(txt if v2 else "// benchvec words=%d mems=0\n" % len(scal) + "\n".join(" ".join("%08x" % w for w in c) for c in calls) + "\n")
sx = lambda w: w - (1 << 32) if w & 0x80000000 else w
drv = ["#include <stdio.h>", "#define main kernel_main_unused", f'#include "{RS}/{cdir}/{K}.c"', "#undef main", "int main(void) {"]
drv += [f"  static inout_int_t {d};" for _, _, d in arrs]
for ci, c in enumerate(calls):
    sv = [str(sx(w)) for w, nm in zip(c, scal) if nm != "-"]; off = len(scal)
    for j, (a, n, d) in enumerate(arrs):
        drv.append("  { static const int v[%d] = {%s}; for (int i = 0; i < %d; i++) ((int *) %s)[i] = v[i]; }" % (n, ", ".join(str(sx(w)) for w in c[off:off + n]), n, a))
        off += n
    args = ", ".join([a for a, _, _ in arrs] + sv)
    for r in range(RUNS):
        drv.append(f'  printf("RES {ci} {r} %08x\\n", (unsigned) {K}({args}));' if ret else f"  {K}({args});")
    for j, (a, n, d) in enumerate(arrs):
        drv.append(f'  for (int i = 0; i < {n}; i++) printf("RB {ci} {j} %d %08x\\n", i, (unsigned) ((int *) {a})[i]);')
drv += ["  return 0;", "}"]
src = f"{OUT}/orc/{K}_drv.c"; open(src, "w").write("\n".join(drv) + "\n")
exe = f"{OUT}/orc/{K}_drv"
subprocess.run(["gcc", "-O1", "-fwrapv", "-w", "-I", f"{OUT}/orc", "-I", f"{RS}/{cdir}", "-o", exe, src], check=True)
open(f"{OUT}/exp/{K}.txt", "w").write(subprocess.run([exe], capture_output=True, text=True, check=True).stdout)
print(K, len(calls), "calls", "v2" if v2 else "v1->v2")
