#!/usr/bin/env python3
"""T195: own check of a MEMORY kernel's board run, generic over the suite (no research code imported).

    mem_check.py K SRC.c INCDIR BOARD.log REPO_ROOT WORKDIR

From the board log: the vector file the board used (xsdb_bench_vec's "vec PATH"), every BENCHRES (op0 / op1 / odata /
sig / n) and BENCHMEM (batch, mem, data) line. From the vector file: "// benchvec words=W mems=M", the memories' names /
sizes / types (header line 2, in the bench's order) and per call W operand words then each memory's initial words.
From the C: the kernel's parameter list (arrays by name, scalars in C order = the operand words). A gcc-compiled
harness (-O0 -fwrapv, the kernel's own source, main renamed) runs every call and prints the return value and every
held memory's final contents; compared with odata, the signature fold (non-void kernels) and the BENCHMEM dumps,
element by element at the element's width.
"""
import os, re, subprocess, sys

K, src, inc, log, root, wd = sys.argv[1:7]
REP = int(sys.argv[7]) if len(sys.argv) > 7 else 1   # kernel applications per call, arrays NOT refilled between them (the bench's nruns)
os.makedirs(wd, exist_ok=True)
L = open(log).read()
vec = re.search(r"xsdb_bench_vec: bit \S+ vec (\S+)", L).group(1)
vtxt = open(os.path.join(root, vec)).read().split("\n")
m = re.match(r"// benchvec words=(\d+) mems=(\d+)", vtxt[0]); W, M = int(m.group(1)), int(m.group(2))
mems = re.findall(r"(\w+)\[(\d+)\] ([iu])(\d+)", vtxt[1].split("memories", 1)[1].split(";")[0]) if M else []
assert len(mems) == M, (vtxt[1], mems)
words = []
for ln in vtxt:
    ln = ln.split("//")[0].strip()
    words += [int(w, 16) for w in ln.split()]
per = W + sum(int(n) for _, n, _, _ in mems)
assert len(words) % per == 0, (len(words), per)
ncalls = len(words) // per

txt = open(src).read()
sm = re.search(r"^\s*([A-Za-z_][\w ]*?)\s+" + K + r"\s*\(([^)]*)\)\s*\{", txt, re.M)
ret, params = sm.group(1).strip(), [p.strip() for p in sm.group(2).split(",") if p.strip() and p.strip() != "void"]
P = []
for p in params:
    pm = re.match(r"(.+?)\s*([A-Za-z_]\w*)\s*((?:\[[^\]]*\])*)$", p)
    P.append((pm.group(1).strip(), pm.group(2), pm.group(3)))
scalars = [x for x in P if not x[2]]
assert len(scalars) == W, ("scalar params vs operand words", P, W)
memnames = [n for n, _, _, _ in mems]
for n in memnames:
    assert any(x[1] == n for x in P), ("bench memory not a parameter", n, P)

# harness
decl, args = [], []
for t, n, dims in P:
    if dims:
        if n in memnames:
            sz = int(dict((a, b) for a, b, _, _ in mems)[n])
            decl.append("static %s buf_%s[%d];" % (t, n, sz))
        else:   # an array the bench does not hold (unused): give it storage
            decl.append("static %s buf_%s[1 << 16];" % (t, n))
        args.append("(void *)buf_%s" % n)
    else:
        args.append("(%s)op%d" % (t, scalars.index((t, n, dims))))
void = ret == "void"
rd = []
for i in range(W):
    rd.append("if (scanf(\"%%x\", &op%d) != 1) return 0;" % i)
for n, sz, _, _ in mems:
    rd.append("for (int i = 0; i < %s; i++) { unsigned w; if (scanf(\"%%x\", &w) != 1) return 1; buf_%s[i] = w; }" % (sz, n))
pr = ["printf(\"R %08x\\n\", (unsigned)(int32_t)r);" if not void else "printf(\"R 00000000\\n\");"]
for j, (n, sz, sgn, bits) in enumerate(mems):
    pr.append("printf(\"M %d\"); for (int i = 0; i < %s; i++) printf(\" %%08x\", (unsigned)(%s)buf_%s[i]); printf(\"\\n\");"
              % (j, sz, "int32_t" if sgn == "i" else "uint32_t", n))
h = os.path.join(wd, "h.c")
open(h, "w").write("""#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
#define main kernel_orig_main
#include "%s"
#undef main
%s
int main(void) { unsigned %s; for (;;) { %s %s%s; %s } }
""" % (os.path.abspath(src), "\n".join(decl), ", ".join(["op%d" % i for i in range(W)] + ["dummy_"]), " ".join(rd),
       "" if void else ret + " r = ", "%s(%s); for (int rep_ = 1; rep_ < %d; rep_++) %s%s(%s)" % (K, ", ".join(args), REP, "" if void else "r = ", K, ", ".join(args)), " ".join(pr)))
exe = os.path.join(wd, "h")
subprocess.run([os.environ.get("CC", "gcc"), "-O0", "-fwrapv", "-w"] + os.environ.get("CFLAGS_EXTRA", "").split() + ["-I", inc, "-I", os.path.dirname(os.path.abspath(src)), h, "-o", exe], check=True)
out = subprocess.run([exe], input=" ".join("%08x" % w for w in words), capture_output=True, text=True, timeout=600).stdout.split("\n")
exp = []
cur = None
for ln in out:
    if ln.startswith("R "): cur = {"r": int(ln[2:], 16), "m": {}}; exp.append(cur)
    elif ln.startswith("M "):
        f = ln.split(); cur["m"][int(f[1])] = [int(x, 16) for x in f[2:]]
res = {int(b): (int(o, 16), int(sg, 16), int(n), int(c), st, int(il, 16)) for b, n, c, sg, o, il, st in
       re.findall(r"BENCHRES batch=(\d+) .*? n=(\d+) completed=(\d+) .*?sig=([0-9a-f]+) odata=([0-9a-f]+) .*?ill=([0-9a-f]+) .*?(DONE|HANG)", L)}
dump = {(int(b), int(mm)): [int(x, 16) for x in d.split(",") if x] for b, mm, d in re.findall(r"BENCHMEM batch=(\d+) mem=(\d+) n=\d+ data=([0-9a-f,]+)", L)}
M32 = 0xFFFFFFFF
def sigf(r, n):
    s = 0
    for _ in range(n): s = (((s << 1) & M32) | (s >> 31)) ^ r
    return s
ok = 0
for j in range(ncalls):
    e = exp[j] if j < len(exp) else None
    r = res.get(j)
    good = e is not None and r is not None and r[4] == "DONE" and r[3] == r[2] and r[5] == 0
    why = []
    if good and not void:
        if r[0] != e["r"]: good = False; why.append("result %08x vs C %08x" % (r[0], e["r"]))
        if r[1] != sigf(e["r"], r[2]): good = False; why.append("sig")
    for mm, (n, sz, sgn, bits) in enumerate(mems):
        d = dump.get((j, mm)); msk = (1 << int(bits)) - 1
        if d is None or e is None or len(d) != int(sz): good = False; why.append("mem %d dump missing" % mm); continue
        bad = sum((a & msk) != (b & msk) for a, b in zip(d, e["m"][mm]))
        if bad: good = False; why.append("mem %s %d / %s words differ" % (n, bad, sz))
    ok += good
    if not good: print("  call %d WRONG: %s" % (j, "; ".join(why) or "missing / not DONE"))
print("[applied %d x per call] " % REP + "%s: %s %s(%s); vec %s (W %d, mems %s): own C oracle %d / %d calls right (results%s and %d array(s) per call)" % (
    K, ret, K, ", ".join(t + " " + n + d for t, n, d in P), vec, W, ",".join("%s[%s]" % (n, s) for n, s, _, _ in mems),
    ok, ncalls, "" if void else " + sigs", M))
