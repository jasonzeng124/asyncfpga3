#!/usr/bin/env python3
"""flip.py EXPFILE MEMEXP|- IDENT OUT_EXP OUT_MEMEXP -- the flipped expected word of research/tools/ctl/route_ctl.sh's
second control (owner 2026-12-22 23:16 item 4: "one flipped expected word that must fail exactly that call";
research/data/speed/held/switch_land/MUSTFAIL.md).

EXPFILE is the route's expected values as the caller made them FROM THE C (suite_one.sh's / kw_task.sh's exp.txt: one
8-hex-digit result or `void` per call, oracle.sh / kernel_oracle.sh / oracle_mem.sh); MEMEXP the C's final arrays per
call (oracle_mem.sh ORACLE_MEMOUT: "call=J mem=M data=w0,w1,..."), or - . Nothing here reads a run.

The call J: int(IDENT[:8], 16) mod N (IDENT: an md5 naming the route, e.g. of its SDF and fasm), then the next calls in
order (wrapping) until one is FLIPPABLE; call 0 is taken only when the file has one call (so that "batches 0 .. J-1
pass" says something). The flip is XOR 0x5a5a5a5a (every byte changes, the low one included, so a result narrower than
32 bits changes too). Flippable:
  - a result word e: not `void`, and neither e nor e ^ 0x5a5a5a5a is 00000000 or ffffffff (a value a broken circuit or
    an unwritten register returns: a flip onto it could agree with a failure);
  - for a `void` call (its answer is its arrays) with MEMEXP: the first word of its first array whose value and flip are
    not 00000000 / ffffffff -- that word is flipped in OUT_MEMEXP instead.
Writes OUT_EXP (EXPFILE with call J's word flipped, or unchanged for a memory flip) and OUT_MEMEXP (MEMEXP with the word
flipped, or a copy; '-' when MEMEXP is -). Prints one line: "J <j> <kind> <old> <new> N <n>" (kind result | mem:<M>:<i>),
or "NONE <reason>" (exit 1): no flippable call."""
import hashlib
import sys

X = 0x5A5A5A5A
BAD = (0, 0xFFFFFFFF)


def ok(v):
    return v not in BAD and (v ^ X) not in BAD


def main():
    ef, mf, ident, oe, om = sys.argv[1:6]
    exp = open(ef).read().split()
    n = len(exp)
    if n == 0:
        print("NONE no-expected-values"); return 1
    mem = {}
    mlines = open(mf).read().splitlines() if mf != "-" else []
    for i, l in enumerate(mlines):
        d = dict(t.split("=", 1) for t in l.split() if "=" in t)
        if "call" in d and "mem" in d and "data" in d:
            mem.setdefault(int(d["call"]), []).append((i, d["mem"], d["data"].split(",")))
    try:
        j0 = int(ident[:8], 16) % n
    except ValueError:
        j0 = int(hashlib.md5(ident.encode()).hexdigest()[:8], 16) % n
    for k in range(n):
        j = (j0 + k) % n
        if j == 0 and n > 1:
            continue
        e = exp[j]
        if e != "void":
            try:
                v = int(e, 16)
            except ValueError:
                continue
            if not ok(v):
                continue
            exp[j] = "%08x" % (v ^ X)
            open(oe, "w").write("\n".join(exp) + "\n")
            if om != "-":
                open(om, "w").write("\n".join(mlines) + ("\n" if mlines else ""))
            print("J %d result %s %s N %d" % (j, e, exp[j], n)); return 0
        for li, m, words in mem.get(j, []):
            for wi, w in enumerate(words):
                try:
                    v = int(w, 16)
                except ValueError:
                    continue
                if not ok(v):
                    continue
                words2 = list(words); words2[wi] = "%08x" % (v ^ X)
                ml = list(mlines); ml[li] = ml[li].replace("data=" + ",".join(words), "data=" + ",".join(words2))
                open(oe, "w").write("\n".join(exp) + "\n")
                open(om, "w").write("\n".join(ml) + "\n")
                print("J %d mem:%s:%d %s %s N %d" % (j, m, wi, w, words2[wi], n)); return 0
    print("NONE no-flippable-call(%d calls: void without arrays, or every result/word is 0, ffffffff, 5a5a5a5a or a5a5a5a5)" % n)
    return 1


if __name__ == "__main__":
    sys.exit(main())
