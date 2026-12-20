#!/usr/bin/env python3
"""T262 (copy of t259/gen.py): write the audit's kernels (C + header) into the scratch research worktree, their v2 vectors, and the audit's
own oracle (the C compiled with gcc, own driver, R kernel calls per vector call on the same arrays, as the bench).
usage: gen.py RS_WORKTREE OUTDIR [RUNS]   -> OUTDIR/vec/K.hex, OUTDIR/exp/K.txt ("RES c r v" / "RB c j i v")"""
import os
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from kernels import K, N, calls_of  # noqa: E402

RS, OUT = sys.argv[1], sys.argv[2]
RUNS = int(sys.argv[3]) if len(sys.argv) > 3 else 2
os.makedirs(f"{OUT}/vec", exist_ok=True)
os.makedirs(f"{OUT}/exp", exist_ok=True)
os.makedirs(f"{OUT}/orc/dynamatic", exist_ok=True)
open(f"{OUT}/orc/dynamatic/Integration.h", "w").write("#define CALL_KERNEL(f, ...) f(__VA_ARGS__)\n")

for k, s in K.items():
    d = f"{RS}/kernels/{k}"
    os.makedirs(d, exist_ok=True)
    proto = s["body"].strip().split("{")[0].strip() + ";"
    open(f"{d}/{k}.h", "w").write(f"#define N {N}\ntypedef int in_int_t;\ntypedef int inout_int_t;\n{proto}\n")
    decl = "".join(f"  inout_int_t {a}[N];\n" for a in s["arrays"]) + "".join(f"  in_int_t {v} = 1;\n" for v in s["scalars"])
    args = ", ".join(s["arrays"] + s["scalars"])
    fill = "".join(f"  for (int j = 0; j < N; ++j) {a}[j] = j;\n" for a in s["arrays"])
    open(f"{d}/{k}.c", "w").write(f'#include "{k}.h"\n#include "dynamatic/Integration.h"\n{s["body"].strip()}\n\n'
                                  f"int main(void) {{\n{decl}{fill}  CALL_KERNEL({k}, {args});\n  return 0;\n}}\n")
    calls = calls_of(k)
    nw = len(s["scalars"])
    with open(f"{OUT}/vec/{k}.hex", "w") as f:
        f.write(f"// benchvec words={nw} mems={len(s['arrays'])}\n")
        for sc, mem in calls:
            f.write(" ".join("%08x" % (v & 0xffffffff) for v in sc) + "\n")
            for a in s["arrays"]:
                f.write(" ".join("%08x" % (v & 0xffffffff) for v in mem[a]) + "\n")
    # the oracle: own driver around the kernel's C (its main renamed away)
    drv = [f'#include <stdio.h>', f'#define main kernel_main_unused', f'#include "{d}/{k}.c"', '#undef main',
           'int main(void) {']
    drv += [f"  static inout_int_t {a}[N];" for a in s["arrays"]]
    for ci, (sc, mem) in enumerate(calls):
        for a in s["arrays"]:
            drv += [f"  {{ static const int v[N] = {{{', '.join(map(str, mem[a]))}}}; for (int j = 0; j < N; j++) {a}[j] = v[j]; }}"]
        cargs = ", ".join(s["arrays"] + [str(v) for v in sc])
        for r in range(RUNS):
            if s["ret"] == "int":
                drv += [f'  printf("RES {ci} {r} %08x\\n", (unsigned) {k}({cargs}));']
            else:
                drv += [f"  {k}({cargs});"]
        for j, a in enumerate(s["arrays"]):
            drv += [f'  for (int i = 0; i < N; i++) printf("RB {ci} {j} %d %08x\\n", i, (unsigned) {a}[i]);']
    drv += ["  return 0;", "}"]
    src = f"{OUT}/orc/{k}_drv.c"
    open(src, "w").write("\n".join(drv) + "\n")
    exe = f"{OUT}/orc/{k}_drv"
    subprocess.run(["gcc", "-O1", "-fwrapv", "-I", f"{OUT}/orc", "-I", d, "-o", exe, src], check=True)
    open(f"{OUT}/exp/{k}.txt", "w").write(subprocess.run([exe], capture_output=True, text=True, check=True).stdout)
    print(k, len(calls), "calls")
