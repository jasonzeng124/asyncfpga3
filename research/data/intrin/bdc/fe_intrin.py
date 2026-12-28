#!/usr/bin/env python3
"""fe_intrin.py IN.ll OUT.ll KERNEL -- bdc/frontend.sh step 4i: the KERNEL function's integer intrinsic calls written
as plain integer operations (research/data/intrin/README.md).

WHY: step 4 (instcombine, loop-idiom) turns C idioms into LLVM intrinsics: `abs(x)` -> llvm.abs (complexdiv),
`(x << 1) | (y >> 63)` -> llvm.fshl (modul64), byte swaps -> llvm.bswap, `a > b ? a - b : 0` -> llvm.usub.sat, ...
Dynamatic's translate-llvm-to-std imports only a few of them (measured on dynamatic/build/bin/translate-llvm-to-std:
smin / smax / umin / umax -> arith.minsi / ... ; fshl / fshr -> ops on 2N-bit values) and aborts on the rest ("Not
implemented llvm intrinsic function handling!": abs, ctpop, ctlz, cttz, bswap, bitreverse, the saturating adds /
subs). Its fshl / fshr import shifts the 2N-bit concatenation by the amount as given, but LLVM defines the amount
modulo N, so a variable amount >= N gives a wrong value; and it carries 2N-bit (i128 for i64) channels. A call left in
the kernel also stops steps 4f / 4d / 4e (an arm or loop with a call is not converted; the unroller refuses a copy of
it: modul64 "a new intrinsic call").

THE REWRITE (KERNEL only: translate-llvm-to-std reads only KERNEL, and main's calls are dropped with main): each call
`%v = [tail] call iN @llvm.F.iN(args)` with F below and a scalar integer type becomes the listed instructions, the last
of which defines %v (new values are named %bdc.in.<v>.<k>); constants are folded only where stated.
  abs(x, p)          n = 0 - x; c = x <s 0; v = c ? n : x.  The flag p (is_int_min_poison) is ignored: abs(INT_MIN)
                     is then INT_MIN, a defined value where LLVM allows poison (a refinement, always allowed).
  fshl(a, b, s)      LLVM: the top N bits of (a:b) << (s mod N).  Constant s: s' = s mod N; s' = 0: v = a | 0;
                     else (a << s') | (b >>u (N - s')).  Variable s (N a power of 2): t = s & (N-1);
                     v = (a << t) | ((b >>u 1) >>u (t ^ (N-1))): both shift amounts are in [0, N-1] (no poison), and
                     t = 0 gives a | 0.
  fshr(a, b, s)      LLVM: the low N bits of (a:b) >>u (s mod N).  Constant: s' = 0: v = b | 0; else
                     (a << (N - s')) | (b >>u s').  Variable: t = s & (N-1); v = ((a << 1) << (t ^ (N-1))) | (b >>u t).
  ctpop(x)           N in 8..128 a power of 2: the SWAR count (2-bit, 4-bit, byte sums), then the bytes summed by
                     shift-adds (x + (x >>u 8), + (x >>u 16), ...) and the low byte kept (& 255; N = 8: no mask).
  ctlz(x, p)         N a power of 2 >= 2: a binary search (for k = N/2 .. 1: z = (y >>u (N-k)) == 0; y = z ? y << k : y;
                     n = z ? n + k : n), then n + ((y >>u (N-1)) ^ 1), which is N for x = 0.  p (is_zero_poison) is
                     ignored: ctlz(0) = N, a refinement.
  cttz(x, p)         the same from the low end (z = (y & (2^k - 1)) == 0; y = z ? y >>u k : y), then n + ((y & 1) ^ 1).
  bswap(x)           N a multiple of 16: byte i moved to byte N/8-1-i by one shift and (except the end bytes) one mask
                     each, the bytes or-ed together.
  bitreverse(x)      N a power of 2 >= 2: for k = 1, 2, 4, .., N/2: y = ((y >>u k) & m_k) | ((y & m_k) << k), m_k the
                     mask of alternating runs of k ones and k zeros from bit 0.
  uadd.sat(a, b)     s = a + b; c = s <u a; v = c ? -1 : s.
  usub.sat(a, b)     c = a >u b; d = a - b; v = c ? d : 0.
  sadd.sat(a, b)     s = a + b; o = ((s ^ a) & (s ^ b)) <s 0 (overflow: a and b of one sign, s of the other);
                     v = o ? (a <s 0 ? MIN : MAX) : s.
  ssub.sat(a, b)     s = a - b; o = ((a ^ b) & (a ^ s)) <s 0; v = o ? (a <s 0 ? MIN : MAX) : s.
Every new operation is a plain integer add / sub / and / or / xor / shift by an amount below N / icmp / select, with no
nsw / nuw / exact flag, so it makes no poison the call did not.  The `declare` lines and calls outside KERNEL stay.
NOT rewritten (left as they are, named on the printed line): smin / smax / umin / umax (translate-llvm-to-std imports
them as arith ops bdc lowers; none occurs in any kernel at step 4, survey.sh), vector types, widths outside the list,
memory intrinsics (memcpy / memset occur only in main), float intrinsics, calls to functions without a body (libm,
external_integration's port_A / port_B; named "(no body)"): translate-llvm-to-std refuses those as before (all but
Dynamatic's own __dyn_* pragma calls, which it takes).
A call of a listed intrinsic whose line has another shape stops the step (exit 1), loudly.
Nothing to rewrite: OUT is IN byte for byte.  The result is checked by `opt -passes=verify` when OPT is given
(fe_intrin.py IN OUT KERNEL [OPT]).
FE_INTRIN_NEG=<F> (negative control, wrong on purpose; research/data/intrin/diff_intrin.py): intrinsic F gets a wrong
form (abs: the sign test inverted, so -|x|; fshl / fshr: the shifted-in operand shifted arithmetically; ctpop: the
byte-sum mask dropped; ctlz / cttz: 0 gives N-1; bswap: the lowest byte dropped; bitreverse: the 1-bit stage skipped;
uadd.sat: <=u for <u; usub.sat: >s for >u; sadd.sat / ssub.sat: always MAX).
Prints one line: what was rewritten (or that nothing was), and what was left."""
import os
import re
import subprocess
import sys

NAMES = ("abs", "fshl", "fshr", "ctpop", "ctlz", "cttz", "bswap", "bitreverse",
         "uadd.sat", "usub.sat", "sadd.sat", "ssub.sat")
NEG = os.environ.get("FE_INTRIN_NEG", "")
LOCAL = r"%[-a-zA-Z$._0-9]+"
CALL = re.compile(r"^(\s*)(" + LOCAL + r") = (?:(?:tail|musttail|notail) )?call (?:(?:noundef|signext|zeroext) )*"
                  r"(i\d+) @llvm\.([a-z.]+)\.(i\d+)\((.*)\)(?:\s*#\d+)?\s*$")
ANYCALL = re.compile(r"\bcall\b[^@]*@(llvm\.[A-Za-z0-9_.]+)\(")
EXTCALL = re.compile(r"\bcall\b[^@]*@((?!llvm\.)[-a-zA-Z$._0-9]+)\(")


def func_range(lines, name):
    start = None
    for i, l in enumerate(lines):
        if start is None and l.startswith("define") and re.search(r"@%s\(" % re.escape(name), l):
            start = i
        elif start is not None and l.startswith("}"):
            return start, i
    raise SystemExit("fe_intrin: no function @%s" % name)


def lit(x, n):
    """x as an N-bit constant, written signed (as LLVM prints it)."""
    x %= 1 << n
    return str(x - (1 << n) if x >> (n - 1) else x)


def rep(byte, n):
    """the byte repeated over N bits (N a multiple of 8)."""
    return int.from_bytes(bytes([byte]) * (n // 8), "little")


def pow2(n):
    return n >= 2 and n & (n - 1) == 0


class Emit:
    """builds the instruction lines for one call; the last value defined is renamed to the call's own name."""

    def __init__(self, ind, v, n):
        self.ind, self.v, self.n, self.k, self.out = ind, v, n, 0, []
        self.base = v[1:]

    def op(self, text, ty=None):
        self.k += 1
        name = "%%bdc.in.%s.%d" % (self.base, self.k)
        self.out.append("%s%s = %s" % (self.ind, name, text))
        return name

    def b(self, opc, x, y):
        return self.op("%s i%d %s, %s" % (opc, self.n, x, y))

    def icmp(self, pred, x, y):
        return self.op("icmp %s i%d %s, %s" % (pred, self.n, x, y))

    def sel(self, c, x, y):
        return self.op("select i1 %s, i%d %s, i%d %s" % (c, self.n, x, self.n, y))

    def lines(self):
        """the last line defines the call's own name."""
        last = self.out[-1]
        nm = "%%bdc.in.%s.%d" % (self.base, self.k)
        self.out[-1] = last.replace(nm + " = ", self.v + " = ", 1)
        return self.out


def is_const(x):
    return re.fullmatch(r"-?\d+|true|false", x) is not None


def cval(x):
    return {"true": 1, "false": 0}.get(x, None) if x in ("true", "false") else int(x)


def expand(f, n, args, e):
    """args: operand values (strings).  Returns None if this width / shape is not handled (the call is left)."""
    N = n
    L = lambda x: lit(x, N)
    if f == "abs":
        x = args[0]
        neg = e.b("sub", "0", x)
        c = e.icmp("sgt" if NEG == "abs" else "slt", x, "0")
        e.sel(c, neg, x)
        return True
    if f in ("fshl", "fshr"):
        a, b, s = args
        rsh = "ashr" if NEG == f else "lshr"
        if is_const(s):
            sh = (cval(s) % (1 << N)) % N
            if sh == 0:
                e.b("or", a if f == "fshl" else b, "0")
                return True
            if f == "fshl":
                hi = e.b("shl", a, str(sh))
                lo = e.b(rsh, b, str(N - sh))
            else:
                hi = e.b("shl", a, str(N - sh))
                lo = e.b(rsh, b, str(sh))
            e.b("or", hi, lo)
            return True
        if not pow2(N):
            return None
        t = e.b("and", s, str(N - 1))
        u = e.b("xor", t, str(N - 1))
        if f == "fshl":
            hi = e.b("shl", a, t)
            b1 = e.b(rsh, b, "1")
            lo = e.b(rsh, b1, u)
        else:
            a1 = e.b("shl", a, "1")
            hi = e.b("shl", a1, u)
            lo = e.b(rsh, b, t)
        e.b("or", hi, lo)
        return True
    if f == "ctpop":
        if not (pow2(N) and 8 <= N <= 128):
            return None
        x = args[0]
        t = e.b("lshr", x, "1")
        t = e.b("and", t, L(rep(0x55, N)))
        x2 = e.b("sub", x, t)
        lo = e.b("and", x2, L(rep(0x33, N)))
        hi = e.b("lshr", x2, "2")
        hi = e.b("and", hi, L(rep(0x33, N)))
        x4 = e.b("add", lo, hi)
        t = e.b("lshr", x4, "4")
        t = e.b("add", x4, t)
        y = e.b("and", t, L(rep(0x0F, N)))
        k = 8
        while k < N:
            t = e.b("lshr", y, str(k))
            y = e.b("add", y, t)
            k *= 2
        if N > 8 and NEG != "ctpop":
            e.b("and", y, "255")
        elif N > 8:
            e.b("or", y, "0")
        return True
    if f in ("ctlz", "cttz"):
        if not pow2(N):
            return None
        y, cnt = args[0], "0"
        k = N // 2
        while k >= 1:
            if f == "ctlz":
                h = e.b("lshr", y, str(N - k))
                z = e.icmp("eq", h, "0")
                ys = e.b("shl", y, str(k))
            else:
                h = e.b("and", y, L((1 << k) - 1))
                z = e.icmp("eq", h, "0")
                ys = e.b("lshr", y, str(k))
            y = e.sel(z, ys, y)
            if cnt == "0":
                cnt = e.sel(z, str(k), "0")
            else:
                ca = e.b("add", cnt, str(k))
                cnt = e.sel(z, ca, cnt)
            k //= 2
        if f == "ctlz":
            t = e.b("lshr", y, str(N - 1))
        else:
            t = e.b("and", y, "1")
        if NEG == f:
            e.b("or", cnt, "0")
            return True
        t = e.b("xor", t, "1")
        e.b("add", cnt, t)
        return True
    if f == "bswap":
        if N % 16 or N < 16:
            return None
        x, nb, terms = args[0], N // 8, []
        for i in range(nb):
            if NEG == "bswap" and i == 0:
                continue
            j = nb - 1 - i
            d = 8 * (j - i)
            if i == 0:
                terms.append(e.b("shl", x, str(d)))
            elif j == 0:
                terms.append(e.b("lshr", x, str(-d)))
            else:
                t = e.b("shl", x, str(d)) if d > 0 else e.b("lshr", x, str(-d))
                terms.append(e.b("and", t, L(0xFF << (8 * j))))
        acc = terms[0]
        for t in terms[1:]:
            acc = e.b("or", acc, t)
        return True
    if f == "bitreverse":
        if not pow2(N):
            return None
        y, k = args[0], 1
        while k < N:
            if not (NEG == "bitreverse" and k == 1):
                m = sum(1 << i for i in range(N) if (i // k) % 2 == 0)
                a = e.b("lshr", y, str(k))
                a = e.b("and", a, L(m))
                c = e.b("and", y, L(m))
                c = e.b("shl", c, str(k))
                y = e.b("or", a, c)
            k *= 2
        if not e.out:
            e.b("or", y, "0")
        return True
    if f == "uadd.sat":
        a, b = args
        s = e.b("add", a, b)
        c = e.icmp("ule" if NEG == f else "ult", s, a)
        e.sel(c, "-1", s)
        return True
    if f == "usub.sat":
        a, b = args
        c = e.icmp("sgt" if NEG == f else "ugt", a, b)
        d = e.b("sub", a, b)
        e.sel(c, d, "0")
        return True
    if f in ("sadd.sat", "ssub.sat"):
        if N < 2:
            return None
        a, b = args
        if f == "sadd.sat":
            s = e.b("add", a, b)
            x1 = e.b("xor", s, a)
            x2 = e.b("xor", s, b)
        else:
            s = e.b("sub", a, b)
            x1 = e.b("xor", a, b)
            x2 = e.b("xor", a, s)
        o = e.b("and", x1, x2)
        ov = e.icmp("slt", o, "0")
        mn, mx = L(1 << (N - 1)), L((1 << (N - 1)) - 1)
        if NEG == f:
            st = mx
        else:
            ng = e.icmp("slt", a, "0")
            st = e.sel(ng, mn, mx)
        e.sel(ov, st, s)
        return True
    return None


ARITY = {"abs": 2, "fshl": 3, "fshr": 3, "ctpop": 1, "ctlz": 2, "cttz": 2, "bswap": 1, "bitreverse": 1,
         "uadd.sat": 2, "usub.sat": 2, "sadd.sat": 2, "ssub.sat": 2}


def split_args(s):
    out, depth, cur = [], 0, ""
    for ch in s:
        if ch in "([{<":
            depth += 1
        elif ch in ")]}>":
            depth -= 1
        if ch == "," and depth == 0:
            out.append(cur.strip())
            cur = ""
        else:
            cur += ch
    if cur.strip():
        out.append(cur.strip())
    return out


def main():
    src, dst, kern = sys.argv[1], sys.argv[2], sys.argv[3]
    opt = sys.argv[4] if len(sys.argv) > 4 else None
    text = open(src).read()
    lines = text.split("\n")
    a, b = func_range(lines, kern)
    done, left, new = {}, {}, []
    for i, l in enumerate(lines):
        if not (a < i < b):
            new.append(l)
            continue
        names = ANYCALL.findall(l)
        for x in EXTCALL.findall(l):
            if not re.search(r"^define [^\n]*@%s\(" % re.escape(x), text, re.M):
                left["@%s (no body)" % x] = left.get("@%s (no body)" % x, 0) + 1
        if not names:
            new.append(l)
            continue
        m = CALL.match(l)
        listed = [nm for nm in names if re.fullmatch(r"llvm\.(%s)\.i\d+" % "|".join(re.escape(x) for x in NAMES), nm)]
        if listed and not (m and m.group(4) in NAMES and len(names) == 1):
            raise SystemExit("fe_intrin: %s: a call of %s of an unexpected shape (line %d): %s"
                             % (kern, listed[0], i + 1, l.strip()))
        if m and m.group(4) in NAMES:
            ind, v, rt, f, suf, argtxt = m.groups()
            n = int(suf[1:])
            args = split_args(argtxt)
            ok = rt == suf and len(args) == ARITY[f]
            vals = []
            for j, x in enumerate(args):
                tk = x.split()
                if len(tk) < 2:
                    ok = False
                    break
                want = "i1" if (f in ("abs", "ctlz", "cttz") and j == 1) else suf
                if tk[0] != want or not re.fullmatch(LOCAL + r"|-?\d+|true|false", tk[-1]):
                    ok = False
                    break
                vals.append(tk[-1])
            if not ok:
                raise SystemExit("fe_intrin: %s: a call of llvm.%s of an unexpected shape (line %d): %s"
                                 % (kern, f, i + 1, l.strip()))
            e = Emit(ind, v, n)
            if expand(f, n, vals, e):
                new.extend(e.lines())
                key = "%s.%s" % (f, suf)
                done[key] = done.get(key, 0) + 1
                continue
            key = "%s.%s (width)" % (f, suf)
            left[key] = left.get(key, 0) + 1
            new.append(l)
            continue
        for nm in names:
            left[nm[5:]] = left.get(nm[5:], 0) + 1
        new.append(l)
    lft = "; left: " + ", ".join("%s x%d" % kv for kv in sorted(left.items())) if left else ""
    if not done:
        open(dst, "w").write(text)
        print("fe_intrin: %s no intrinsic call rewritten%s; unchanged" % (kern, lft))
        return
    out = "\n".join(new)
    open(dst, "w").write(out)
    if opt:
        r = subprocess.run([opt, "-passes=verify", "-disable-output", dst], capture_output=True, text=True)
        if r.returncode:
            raise SystemExit("fe_intrin: %s: the rewritten IR does not verify: %s" % (kern, r.stderr[-400:]))
    print("fe_intrin: %s rewrote %s%s%s" % (kern, ", ".join("%s x%d" % kv for kv in sorted(done.items())), lft,
                                           " (FE_INTRIN_NEG=%s: WRONG ON PURPOSE)" % NEG if NEG else ""))


if __name__ == "__main__":
    main()
