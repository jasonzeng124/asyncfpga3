#!/usr/bin/env python3
"""randvec.py K OUTDIR [--n N] [--seed S] [--nruns R] [--no-edges] [--maxwords W] -- random input vectors for one suite
kernel's board / GLS / RTL bench, inside the kernel's declared input domain, with the kernel's own vectors (the hand-picked
edges of its domain) first. PROGRAM 2026-12-22 23:16 item 7: item 75's 35 PASSes were 277 calls at 2 transactions each
(12 routes on 1-3 calls), while every silicon failure so far was a loop-exit race seen 1 in 17-34 transactions.

Writes OUTDIR/K.hex (the bench's format: two hex words per line for a scalar kernel, the v2 "// benchvec" format of
research/tools/suite/memvec.py for a memory kernel), OUTDIR/K.nruns (the transactions per call for board_suite.sh's
BQ_VEC_DIR) and OUTDIR/K.exp + OUTDIR/K.why (what the generator checked). Expected values are NEVER taken from here by a
judge: board_suite.sh / suite_one.sh / rtl_bench.sh compute them again from the C. K.exp is the C's answer, used here only
to refuse degenerate vectors.

  scalar kernel  the operand words are drawn from DOMAIN[K] below, written from the kernel's own C header ("INPUT RANGE")
                 or kernels/SUITE.md and, for collatz / collatz64 / xorshift, the bench's input masks
                 (cells/hw/gen_bench.py DOMAIN_RESTRICTIONS); a kernel without an entry is REFUSED (no guessed domain).
                 Expected values: the kernel's oracle as suite_one.sh picks it (its case block, read at run time).
                 Rules (research/tools/suite/veclint.py's, applied while drawing, then veclint.py itself): no two
                 consecutive answers equal (a result stream one call behind must not pass); at most a quarter of the
                 answers 0 and at most a quarter equal to the first operand word (the values a dead datapath or a loop
                 that never ran returns), and at most a quarter equal to the most common answer; <= 256 vectors.
  memory kernel  the kernel's own vector file's calls first; then each random call is one of its RANDOM calls (its
                 operand words and per-array specs, memvec.py; random = some array rand:LO,HI or left to memvec.py's
                 default rand over the file's range), chosen at random, every random array drawn afresh (memvec.py
                 --seed): the domain is the one the file's author wrote for that call. A file with no random call takes
                 MEMDOMAIN[K] below (the random calls its author wrote, since dropped for gate speed), else REFUSED. Expected arrays:
                 research/tools/suite/oracle_mem.sh at R runs; the file is refused unless research/tools/suite/runstable.sh
                 holds at R (a call whose return changes between runs fails a right route) and no call is degenerate
                 at R (its arrays after R runs equal the fill although one run changes them: R goes up by one, as
                 suite_one.sh's SUITE_NRUNS_NONDEGEN does); calls are capped so the file fits the GLS / RTL bench's
                 vector memory (cells/gls/ps/ps7_bench.v VBIG = 262144 words; --maxwords).
--n (default 100) random calls after the edges (--no-edges: random only); --seed (default 1); --nruns (default 64)."""
import argparse
import collections
import os
import random
import re
import subprocess
import sys

R = os.path.normpath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../.."))
M32 = 0xFFFFFFFF
EDGE32 = [0, 1, 2, 0x7FFFFFFF, 0x80000000, 0x80000001, 0xFFFFFFFE, 0xFFFFFFFF]


def any32(g):
    return g.choice(EDGE32) if g.random() < 0.1 else g.getrandbits(32)


def trips(lo, hi, edges):
    """a trip-count argument: n in [lo, hi] (85 %), one of its edges (10 %), a negative n = 0 trips (5 %)"""
    def f(g):
        u = g.random()
        if u < 0.10:
            return g.choice(edges) & M32
        if u < 0.15:
            return g.randint(-(1 << 31), -1) & M32
        return g.randint(lo, hi)
    return f


def lfsr_key(g, seed):
    """lfsrfind's key: the state k steps after seed (kernels/lfsrfind/lfsrfind.c's step, taps 0xB400), k in 0..255, so
    the search is FOUND at k (the loop's break exit); 20 % a random key (almost always the LIMIT exit)"""
    if g.random() < 0.2:
        return g.getrandbits(32)
    x = seed & 0xFFFF
    for _ in range(g.randint(0, 255)):
        x = (x >> 1) ^ ((-(x & 1)) & 0xB400)
    return (g.getrandbits(16) << 16) | x   # the high half is not used by the C (& 0xFFFF): random


def idiv(g):
    """iterative_division (SUITE.md): divisor != INT_MIN, dividend != INT_MIN, |dividend| / |divisor| <= 256 (the trips);
    divisor 0 (the early return) 3 %"""
    if g.random() < 0.03:
        return any32(g) if g.random() < 0.5 else g.randint(0, 1000), 0
    while True:
        dv = g.randint(1, (1 << 31) - 1) if g.random() < 0.5 else g.randint(1, 1 << 16)
        q = g.randint(0, 256)
        dd = dv * q + g.randint(0, dv - 1)
        if dd <= (1 << 31) - 1:
            break
    sd, sv = g.choice((1, -1)), g.choice((1, -1))
    return (sd * dd) & M32, (sv * dv) & M32


def isqrt_n(g):
    """iterative_sqrt (SUITE.md): n <= 92681 (mid * mid overflows above); n < 0 is 0 trips and returns n"""
    u = g.random()
    if u < 0.05:
        return g.randint(-(1 << 31), -1) & M32
    if u < 0.15:
        r = g.randint(0, 304)
        return min(r * r + g.choice((-1, 0, 0, 1)), 92681) & M32   # exact squares and their neighbours: the early exit
    return g.randint(0, 92681)


def base(g):
    """digitsum / digitdiv base: b < 2 means 10; small bases give many digits (trips <= 32), any32 mostly one digit"""
    u = g.random()
    return g.randint(0, 1) if u < 0.1 else g.randint(2, 36) if u < 0.7 else g.randint(37, 1 << 16) if u < 0.85 else any32(g)


# DOMAIN[K] = a function g -> (word0, word1): from each kernel's own C header "INPUT RANGE" (kernels/K/K.c) or
# kernels/SUITE.md's table (Dynamatic's tests), and the bench masks for collatz / collatz64 / xorshift.
T256 = trips(0, 256, [0, 1, 2, 255, 256])
DOMAIN = {
    "branchloop": lambda g: (any32(g), 0),                                   # n any int32 (<= ~64 steps)
    "collatz": lambda g: (g.randint(1, 0xFFFF), 0),                          # n & 0xFFFF, positive (bench mask)
    "collatz64": lambda g: (g.randint(1, M32), 0),                           # n < 2^32, positive (high word masked 0)
    "countloop": lambda g: (any32(g), T256(g)),                              # a any; n <= 256
    "digitdiv": lambda g: (any32(g), base(g)),                               # x, base any (b < 2 -> 10)
    "digitsum": lambda g: (any32(g), base(g)),
    "fold64": lambda g: (any32(g), any32(g)),                                # v any int64 (low, high)
    "horner": lambda g: (any32(g), T256(g)),                                 # x any; n <= 256
    "ipow": lambda g: (g.randint(-16, 16) & M32 if g.random() < 0.5 else any32(g),
                       g.randint(0, 64) if g.random() < 0.5 else any32(g)),  # (b, e) any int32
    "iterative_division": idiv,
    "iterative_sqrt": lambda g: (isqrt_n(g), 0),
    "lfsrfind": lambda g: (lambda s: (s, lfsr_key(g, s)))(any32(g)),       # seed, key any (low 16 bits); trips <= 256
    "quadrec": lambda g: (any32(g), T256(g)),                                # x any; n <= 256
    "sqrtsub": lambda g: (trips(0, 65536, [0, 1, 2, 3, 4, 65535, 65536])(g), 0),  # n <= 65536
    "twoloops": lambda g: (any32(g), trips(0, 128, [0, 1, 127, 128])(g)),   # a any; n <= 128
    "varshift": lambda g: (any32(g), T256(g)),                               # x any; n <= 256
    "xorshift": lambda g: (g.randint(1, M32) if g.random() < 0.95 else 0,
                           g.randint(0, 1023) if g.random() < 0.95 else g.randint(1024, 0xFFF)),  # rounds & 0xFFF
    # (2026-12-25, helper board80, BOARD-QUEUE item 80: flow v34's validation kernels with a 2-word scalar file; each from
    # its kernel's own C header, "INPUT RANGE"; a 64-bit argument is (low word, high word), as the bench and vec.hex)
    "bit_count": lambda g: (any32(g), g.choice([0, 1, 0x7FFFFFFF]) if g.random() < 0.1 else g.randint(0, 0x7FFFFFFF)),  # 0 <= x <= LONG_MAX
    "fibcall": lambda g: (trips(0, 46, [0, 1, 2, 45, 46])(g), 0),           # n <= 46 (fib(47) overflows int); n <= 1: no trip
    "usqrt": lambda g: (any32(g), any32(g)),                                 # any x (unsigned long, 64-bit)
}


def suite_case(k):
    """(V, OR) exactly as suite_one.sh picks them: its case block, evaluated by bash"""
    blk = re.search(r"^case \$K in$.*?^esac$", open(os.path.join(R, "research/tools/suite/suite_one.sh")).read(), re.S | re.M)
    out = subprocess.run(["bash", "-c", 'K=$1; R=$2; V=""; OR=""; PV=""\n' + blk.group(0) + '\necho "$V"; echo "$OR"', "x", k, R],
                         capture_output=True, text=True).stdout.splitlines()
    return out[0], out[1]


def oracle(orc, lines, tmp):
    open(tmp, "w").write("\n".join(lines) + "\n")
    p = subprocess.run("%s < %s" % (orc, tmp), shell=True, cwd=R, capture_output=True, text=True)
    if p.returncode != 0:
        sys.exit("randvec.py: oracle failed: %s" % p.stderr.strip()[:300])
    e = p.stdout.split()
    if len(e) != len(lines):
        sys.exit("randvec.py: oracle gave %d answers for %d vectors" % (len(e), len(lines)))
    return e


def scalar(k, a, V, orc, g):
    why = []
    edges = [] if a.no_edges else [" ".join("%08x" % (int(w, 16) & M32) for w in l.split()[:2])
                                   for l in open(os.path.join(R, V)) if l.strip() and not l.startswith("//")]
    vec, exp = list(edges), oracle(orc, edges, os.path.join(a.out, k + ".tmp")) if edges else []
    if k not in DOMAIN:
        sys.exit("randvec.py: %s has no declared domain here (DOMAIN): refused, not guessed" % k)
    want = len(edges) + a.n
    if want > 256:
        sys.exit("randvec.py: %d vectors: the bench reads at most 256" % want)
    tries = 0
    while len(vec) < want:
        cand = ["%08x %08x" % (x & M32, y & M32) for x, y in (DOMAIN[k](g) for _ in range(64))]
        ce = oracle(orc, cand, os.path.join(a.out, k + ".tmp"))
        for v, e in zip(cand, ce):
            if len(vec) >= want:
                break
            n = len(vec) + 1
            cnt = collections.Counter(exp)
            if exp and e == exp[-1]:
                continue
            if e == "00000000" and 4 * (cnt["00000000"] + 1) > want:
                continue
            if e == v.split()[0] and 4 * (sum(1 for vv, ee in zip(vec, exp) if ee == vv.split()[0]) + 1) > want:
                continue
            if cnt and 4 * (cnt[e] + 1) > want:
                continue
            vec.append(v); exp.append(e)
        tries += 1
        if tries > 200:
            sys.exit("randvec.py: %s: no non-degenerate set in 200 rounds (%d of %d)" % (k, len(vec), want))
    open(os.path.join(a.out, k + ".hex"), "w").write("\n".join(vec) + "\n")
    open(os.path.join(a.out, k + ".exp"), "w").write("\n".join(exp) + "\n")
    os.remove(os.path.join(a.out, k + ".tmp"))
    c = collections.Counter(exp)
    why.append("scalar: %d edges (%s) + %d random (seed %d), %d distinct answers, most common %s x%d, zeros %d, = op0 %d"
               % (len(edges), V, a.n, a.seed, len(c), c.most_common(1)[0][0], c.most_common(1)[0][1], c["00000000"],
                  sum(1 for v, e in zip(vec, exp) if e == v.split()[0])))
    p = subprocess.run([sys.executable, os.path.join(R, "research/tools/suite/veclint.py"),
                        os.path.join(a.out, k + ".hex"), os.path.join(a.out, k + ".exp")], capture_output=True, text=True)
    why.append(p.stdout.strip())
    if p.returncode != 0:
        sys.exit("randvec.py: veclint refuses %s: %s" % (k, p.stdout.strip()))
    return why, a.nruns


# Memory kernels whose vector file has NO random template (every call const / list / seq): the random calls the file's
# author wrote for it, at the edges of the range in which the C is defined (e387b26841, research/data/suite/vec; dropped
# in 19254a66db only because 1000-element fills are slow in the decoded-netlist gate): fir's dot product of 1000 terms
# stays in int32 with |di|, |idx| <= 1465 (1465^2 x 1000 < 2^31); sumi3_mem's sum of 1000 cubes with |a| <= 129.
MEMDOMAIN = {
    "fir": ("e387b26841 fir.hex call 0", ["di=rand:-1465,1465 idx=rand:-1465,1465"]),
    "sumi3_mem": ("e387b26841 sumi3_mem.hex calls 0 and 4", ["a=rand:-129,129", "a=rand:0,9"]),
}


def _modul64(g):   # modul64.c: x < z (the original's own precondition), y any; unsigned 64-bit; words x, y, z (low, high)
    z = g.choice([1, 2, (1 << 63), (1 << 64) - 1]) if g.random() < 0.1 else g.randint(1, (1 << 64) - 1)
    x = g.choice([0, z - 1]) if g.random() < 0.1 else g.randint(0, z - 1)
    y = g.choice([0, (1 << 64) - 1]) if g.random() < 0.1 else g.getrandbits(64)
    return [x & M32, x >> 32, y & M32, y >> 32, z & M32, z >> 32]


def _xbingcd(g):  # xbingcd.c: a 0 or a power of 2 <= 2^63, b odd; words a, b (low, high)
    a_ = 0 if g.random() < 0.05 else 1 << g.randint(0, 63)
    b = g.getrandbits(64) | 1
    return [a_ & M32, a_ >> 32, b & M32, b >> 32]


# Kernels whose vector file is a v2 "// benchvec" file with NO random template, given a domain for their OPERAND WORDS from
# their C header's INPUT RANGE (2026-12-25, helper board80, BOARD-QUEUE item 80: flow v34's validation kernels): a random
# call is (WORDDOMAIN[K](g), the array specs of one of the file's own templates, drawn at random); a file without memories
# takes the words alone.  (MEMDOMAIN, below, draws random ARRAYS for a kernel whose operand words do not matter.)
WORDDOMAIN = {
    "crcu8": ("crcu8.c: any newval (8 bits), any crc (16 bits)", lambda g: [g.randint(0, 0xFF), g.randint(0, 0xFFFF)]),
    "modul64": ("modul64.c: x < z, y any (unsigned 64-bit)", _modul64),
    "xbingcd": ("xbingcd.c: a 0 or a power of 2 <= 2^63, b odd", _xbingcd),
    # the arrays are the file's own templates (a[i] != b[i] wherever read: sum /= dist never divides by zero); n is the
    # trip count, 0 <= n <= N = 100 (a[i], b[i] are read for i < n)
    "if_loop_3": ("if_loop_3.c: 0 <= n <= N (100); arrays: the file's own templates", lambda g: [g.randint(0, 100)]),
}


def memory(k, a, V, g):
    why = []
    L = open(os.path.join(R, V)).read().splitlines()
    m = re.match(r"// benchvec words=(\d+) mems=(\d+)", L[0])
    words, nm = int(m.group(1)), int(m.group(2))
    rng = re.search(r"range (-?\d+),(-?\d+)", L[1]).group(0).split()[1]
    mdecl = re.search(r"memories (.*?); seed", L[1]).group(1)
    depth = sum(int(d) for d in re.findall(r"\[(\d+)\]", mdecl))   # 1-D arrays only (every suite file's)
    names = re.findall(r"(\w+)\[\d+\]", mdecl)
    tpl, i = [], 2
    while i < len(L):   # "// call J spec spec [| note]", then the words line (if words), then the arrays
        c = re.match(r"// call (\d+)(.*)", L[i])
        if c:
            specs = [s for s in c.group(2).split("|")[0].split() if "=" in s]
            ws = L[i + 1].split() if words else []
            tpl.append((ws[:words], specs))
        i += 1
    per = words + depth
    nmax = min(a.n + (0 if a.no_edges else len(tpl)), a.maxwords // max(per, 1))
    calls = [] if a.no_edges else list(tpl)
    # the random calls are drawn from the RANDOM templates only: a call with a rand:LO,HI array, or with an array it gives
    # no spec (memvec.py fills that one with rand over the file's range). A const / list / seq template drawn again is the
    # same call again (fir's file is const + seq only: 102 calls were 2 distinct ones). A kernel whose file has no random
    # template takes MEMDOMAIN's (the random calls its file's author wrote), else it is refused.
    pool = [t for t in tpl if any(s.startswith(tuple(n + "=rand:" for n in names)) for s in t[1])
            or len([s for s in t[1] if s.split("=")[0] in names]) < len(names)]
    src = "the file's %d random template(s)" % len(pool)
    wd = None
    if not pool and k in WORDDOMAIN:
        wd = WORDDOMAIN[k][1]; pool = [(None, t[1]) for t in tpl]
        src = "WORDDOMAIN (%s), arrays from the file's %d template(s)" % (WORDDOMAIN[k][0], len(tpl))
    if not pool:
        if k not in MEMDOMAIN:
            sys.exit("randvec.py: %s's vector file has no random template and MEMDOMAIN has no entry: refused, not guessed" % k)
        pool = [([], sp.split()) for sp in MEMDOMAIN[k][1]]
        src = "MEMDOMAIN (%s)" % MEMDOMAIN[k][0]
    while len(calls) < nmax:
        c = g.choice(pool)
        if wd is not None:
            ws = ["%08x" % (w & M32) for w in wd(g)]
            if len(ws) != words:
                sys.exit("randvec.py: WORDDOMAIN %s gives %d words, the file's calls take %d" % (k, len(ws), words))
            c = (ws, c[1])
        calls.append(c)
    calls = calls[:nmax]
    args = [sys.executable, os.path.join(R, "research/tools/suite/memvec.py"), k, "--seed", str(a.seed),
            "--range=" + rng, "-o", os.path.join(a.out, k + ".hex")]
    for ws, sp in calls:
        args += ["--call", " ".join("0x" + w for w in ws) + "".join(";" + s for s in sp)]
    p = subprocess.run(args, cwd=R, capture_output=True, text=True)
    if p.returncode != 0:
        sys.exit("randvec.py: memvec.py: %s" % (p.stderr or p.stdout).strip()[:300])
    why.append("memory: %d call(s) (%d of the file's %d templates first%s, then drawn from %s), %d words per call, range %s,"
               " seed %d; %s" % (len(calls), 0 if a.no_edges else len(tpl), len(tpl), ", capped by --maxwords" if nmax < a.n else "",
                                 src, per, rng, a.seed, p.stdout.strip()))
    hexf = os.path.relpath(os.path.join(a.out, k + ".hex"), R)

    def omem(r, memout):
        q = subprocess.run(["bash", "research/tools/suite/oracle_mem.sh", k, hexf], cwd=R, capture_output=True, text=True,
                           env=dict(os.environ, ORACLE_RUNS=str(r), ORACLE_MEMOUT=memout))
        if q.returncode != 0:
            sys.exit("randvec.py: oracle_mem.sh at %d runs: %s" % (r, q.stderr.strip()[:300]))
        return q.stdout

    def calls_of(p):
        c = {}
        for l in open(p):
            w = l.split()
            if w:
                c.setdefault(w[0], []).append(l.strip())
        return c
    m0, m1 = os.path.join(a.out, k + ".mem_r0"), os.path.join(a.out, k + ".mem_r1")
    omem(0, m0); omem(1, m1)
    f0, f1 = calls_of(m0), calls_of(m1)
    nr = a.nruns
    while True:
        mr = os.path.join(a.out, k + ".mem_rN")
        e = omem(nr, mr)
        fr = calls_of(mr)
        if not any(f1.get(c) != f0[c] and fr.get(c) == f0[c] for c in f0):
            break
        why.append("nondegen: some call's arrays after %d runs are its fill (one run changes them): %d -> %d" % (nr, nr, nr + 1))
        nr += 1
        if nr > a.nruns + 4:
            sys.exit("randvec.py: every count %d..%d returns some call's fill" % (a.nruns, nr - 1))
    open(os.path.join(a.out, k + ".exp"), "w").write(e)
    # runstable.sh compiles the C once per run count (64 compiles at 64 runs). A call whose arrays after ONE run are its
    # fill again (every array; a kernel that does not write them) starts every later run from the same state, so (the C
    # being a function of its arguments and arrays) every run returns the same word: no need to run it. Only when some
    # call's arrays change is runstable.sh run, at the file's count.
    moved = [c for c in f0 if f1.get(c) != f0[c]]
    if not moved:
        why.append("runstable at %d runs: holds without running it (no call's arrays change in one run: every run of a call"
                   " starts from its fill)" % nr)
    else:
        q = subprocess.run(["bash", "research/tools/suite/runstable.sh", k, hexf, str(nr)], cwd=R, capture_output=True, text=True)
        why.append("runstable at %d runs (%d of %d calls write their arrays): %s" % (nr, len(moved), len(f0),
                   (q.stdout.strip().splitlines() or ["(no output)"])[-1][:200]))
        if q.returncode != 0:
            sys.exit("randvec.py: runstable.sh refuses %s at %d runs: %s" % (k, nr, q.stdout.strip()[:300]))
    rets = e.split()
    if rets and rets[0] != "void":
        rc = collections.Counter(rets)
        why.append("returns: %d distinct of %d, zeros %d, consecutive equal %d, most common %s x%d (reported, not refused:"
                   " a const-array template repeats its answer)" % (len(rc), len(rets), rc.get("00000000", 0),
                   sum(1 for i in range(1, len(rets)) if rets[i] == rets[i - 1]), rc.most_common(1)[0][0], rc.most_common(1)[0][1]))
    else:
        why.append("returns: void (judged on its arrays only)")
    for f in (m0, m1, mr):
        os.remove(f)
    return why, nr


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("kernel"); ap.add_argument("out")
    ap.add_argument("--n", type=int, default=100); ap.add_argument("--seed", type=int, default=1)
    ap.add_argument("--nruns", type=int, default=64); ap.add_argument("--no-edges", action="store_true")
    ap.add_argument("--maxwords", type=int, default=262144)
    a = ap.parse_args()
    os.makedirs(a.out, exist_ok=True)
    V, orc = suite_case(a.kernel)
    if not V or not os.path.exists(os.path.join(R, V)):
        sys.exit("randvec.py: no vector file for %s (suite_one.sh's case block gives %r)" % (a.kernel, V))
    g = random.Random("%s:%d" % (a.kernel, a.seed))
    mem = open(os.path.join(R, V)).readline().startswith("// benchvec")
    why, nr = memory(a.kernel, a, V, g) if mem else scalar(a.kernel, a, V, orc, g)
    open(os.path.join(a.out, a.kernel + ".nruns"), "w").write("%d\n" % nr)
    open(os.path.join(a.out, a.kernel + ".why"), "w").write("\n".join(why) + "\n")
    print("randvec: %s -> %s (%s, nruns %d)" % (a.kernel, os.path.join(a.out, a.kernel + ".hex"), why[0], nr))


if __name__ == "__main__":
    main()
