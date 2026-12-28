#!/usr/bin/env python3
"""exp38.py FRONT_DIR KERNEL OUT -- what the host drives and what the judge expects, for one kernel's call set
(research/tools/dyn38/front.sh's FRONT_DIR: vec.hex = the suite's vectors, est.txt, export.mlir), every expected value
from the kernel's C:
  OUT/vec.hex     per call two 8-digit hex argument words (the host's format, research/tools/dynsil/gen_host.py), zero
                  where the kernel takes fewer;  OUT/nwords: the words the kernel takes (dynsil_wrap.py's count).
  OUT/vec.exp     per call the expected result, 8 hex digits, or "-" for a void kernel:
                  scalar kernels -- research/tools/dynsil/oracle.sh on vec.hex (the C, gcc -O1 -fwrapv, no input mask);
                  memory kernels -- research/tools/suite/dynamatic_est.py's oracle_mem (research/tools/suite/
                  oracle_mem.sh: the C on the v2 file's calls, arrays refilled before each call).
                  Cross-check: each must equal the "C" column of est.txt (the estimator's own C run); exit 1 if not.
  OUT/tcall.hex   per call the HANG bound in FCLK0 cycles: the estimator's cycles + 1/8 + 64.
  OUT/mem/in_J_M_K.hex   call J's array M, RAMB18 slice K (element bits 16K+15..16K, 18-bit words, 1024 lines, zero
                  past the array): what dyn38_mem.fill(J) loads;  OUT/mem/exp_J_M.hex: the C's array M after call J.
  OUT/memgeo      "name:size:ew,..." for wrap38.py, or empty.
"""
import os
import re
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
R = os.path.abspath(os.path.join(HERE, "../../.."))
sys.path.insert(0, os.path.join(R, "research/tools/suite"))


def canary(j, name, s, i):
    """The read-back canary of a word PAST the array (index i >= size) of call j's array `name`, slice s: parity bits
    17:16 in {1, 2, 3}, data bits 0. The kernel never sees it (wrap38.py leaves DOPADOP unconnected and writes DIPADIP 0;
    the data bits past the array stay 0, as before), so no circuit behaves differently; judge38.py compares every dumped
    word past the array with what fill loaded, so a dead, stale (another call's) or aliased (another slice's / array's)
    read-back slice FAILs the run instead of passing on all-zero data (audit T272 A3 (e))."""
    h = sum(ord(c) for c in name)
    return (1 + (i + s + j + h) % 3) << 16


def main():
    w, k, out = sys.argv[1], sys.argv[2], sys.argv[3]
    os.makedirs(os.path.join(out, "mem"), exist_ok=True)
    est = open(os.path.join(w, "est.txt")).read()
    rows = re.findall(r"^\s*call\s+(.*?)\s+cycles\s+(\d+)\s+result\s+(\S+)\s+C\s+(\S+)\s+ok\s*$", est, re.M)
    cyc = [int(r[1]) for r in rows]
    cres = [None if r[3] == "-" else int(r[3], 16) & 0xFFFFFFFF for r in rows]
    vtxt = open(os.path.join(w, "vec.hex")).read()
    top = open(os.path.join(w, "v", k + ".v")).read()
    hdr = top[top.index("(") + 1:top.index(");")]
    widths = {n: int(h) + 1 for h, n in re.findall(r"^\s*input\s*\[(\d+):0\]\s*(\w+)\s*,?\s*$", hdr, re.M)}
    din = [n for n in re.findall(r"^\s*input\s*(?:\[\d+:0\])?\s*(\w+)_valid", hdr, re.M) if n in widths]
    nw = sum((widths[n] + 31) // 32 for n in din)
    order = re.findall(r"(\w+)=", rows[0][0]) if rows else []
    if [n for n in order if n in widths] != din:
        sys.exit("exp38: the estimator's argument order %s is not the exported top's data inputs %s" % (order, din))
    if nw > 2:
        sys.exit("exp38: %s takes %d argument words; the host's vector format holds 2" % (k, nw))
    geo = []
    if vtxt.startswith("// benchvec"):
        import dynamatic_est as de
        cir = de.Circuit(os.path.join(w, "export.mlir"))
        v2 = de.read_v2(os.path.join(w, "vec.hex"), cir)
        mex = de.oracle_mem(k, os.path.join(w, "vec.hex"), cir)
        geo = [(n, g) for n, kind, c, g in cir.args if kind == "memref"]
        args = [list(a) for a, _ in v2]
        res = [r for r, _ in mex]
        for j, ((a, mm), (r, fin)) in enumerate(zip(v2, mex)):
            for name, (size, ew) in geo:
                ns = (ew + 15) // 16
                for s in range(ns):
                    words = [(x >> (16 * s)) & 0xFFFF for x in mm[name]] + [canary(j, name, s, i) for i in range(size, 1024)]
                    open(os.path.join(out, "mem", "in_%d_%s_%d.hex" % (j, name, s)), "w").write(
                        "".join("%05x\n" % x for x in words))
                e = fin.get(name)
                for stale in ("exp_%d_%s.hex", "none_%d_%s.txt"):
                    if os.path.exists(os.path.join(out, "mem", stale % (j, name))):
                        os.remove(os.path.join(out, "mem", stale % (j, name)))
                if e is not None:
                    open(os.path.join(out, "mem", "exp_%d_%s.hex" % (j, name)), "w").write(
                        "".join("%08x\n" % (x & ((1 << ew) - 1)) for x in e))
                else:   # judge38.py refuses a (call, array) with neither file
                    open(os.path.join(out, "mem", "none_%d_%s.txt" % (j, name)), "w").write(
                        "none expected: dynamatic_est.oracle_mem returned no final contents for array %s on call %d "
                        "(research/tools/suite/oracle_mem.sh wrote no 'call=%d mem=%d' line)\n"
                        % (name, j, j, [n for n, _ in geo].index(name)))
    else:
        args = []
        for ln in vtxt.splitlines():
            t = ln.split("//")[0].split()
            if len(t) >= 2:
                args.append([int(t[0], 16), int(t[1], 16)])
        p = subprocess.run([os.path.join(R, "research/tools/dynsil/oracle.sh"), k], input=vtxt, capture_output=True,
                           text=True, cwd=R)
        if p.returncode:
            sys.exit("exp38: oracle.sh failed: %s" % p.stderr[-500:])
        res = [int(x, 16) for x in p.stdout.split()]
    if not (len(args) == len(res) == len(cyc)):
        sys.exit("exp38: %d argument rows, %d C results, %d estimator calls" % (len(args), len(res), len(cyc)))
    bad = [j for j in range(len(res)) if (res[j] is None) != (cres[j] is None)
           or (res[j] is not None and (res[j] & 0xFFFFFFFF) != cres[j])]
    if bad:
        sys.exit("exp38: the C oracle and est.txt's C column disagree on calls %s" % bad)
    open(os.path.join(out, "vec.hex"), "w").write(
        "".join("%08x %08x\n" % tuple((a + [0, 0])[:2]) for a in args))
    open(os.path.join(out, "nwords"), "w").write("%d\n" % nw)
    open(os.path.join(out, "vec.exp"), "w").write("".join("-\n" if r is None else "%08x\n" % (r & 0xFFFFFFFF) for r in res))
    open(os.path.join(out, "tcall.hex"), "w").write("".join("%x\n" % (c + c // 8 + 64) for c in cyc))
    open(os.path.join(out, "memgeo"), "w").write(",".join("%s:%d:%d" % (n, g[0], g[1]) for n, g in geo) + "\n")
    print("exp38 %s: %d calls, %d argument words, results %s, memories %s, cycles max %d sum %d" % (
        k, len(res), nw, "void" if res and res[0] is None else "from the C", ",".join(n for n, _ in geo) or "-",
        max(cyc), sum(cyc)))


if __name__ == "__main__":
    main()
