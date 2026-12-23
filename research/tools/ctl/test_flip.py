#!/usr/bin/env python3
"""test_flip.py -- research/tools/ctl/flip.py on hand-made expected files (no route): the call it picks is the route
identity's, never call 0 when there are others, never a degenerate word (00000000 / ffffffff, or one whose flip is), a void
call flips a word of its arrays, and a file with nothing flippable is refused. Prints PASS / FAIL per case; exit 1 on any
FAIL. NEG: the same cases against a flip.py that always flips call 0's word (made here) must FAIL some case."""
import os
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
FLIP = os.environ.get("FLIP", os.path.join(HERE, "flip.py"))


def run(exp, mem, ident, flip=FLIP):
    d = tempfile.mkdtemp()
    e = os.path.join(d, "exp.txt"); open(e, "w").write("\n".join(exp) + "\n")
    m = "-"
    if mem is not None:
        m = os.path.join(d, "mem.txt"); open(m, "w").write("\n".join(mem) + "\n")
    oe, om = os.path.join(d, "oe.txt"), (os.path.join(d, "om.txt") if mem is not None else "-")
    p = subprocess.run([sys.executable, flip, e, m, ident, oe, om], capture_output=True, text=True)
    out = p.stdout.strip().splitlines()[-1] if p.stdout.strip() else ""
    fe = open(oe).read().split() if os.path.exists(oe) else None
    fm = open(om).read().splitlines() if om != "-" and os.path.exists(om) else None
    return p.returncode, out, fe, fm


def cases(flip=FLIP):
    bad = []
    def chk(name, cond, info):
        print(("PASS " if cond else "FAIL ") + name + ("" if cond else ": " + info))
        if not cond:
            bad.append(name)
    # identity 00000005 -> 5 mod 7 = call 5
    exp = ["0000006f", "00000000", "00000076", "000000b2", "00000011", "12345678", "00000003"]
    rc, out, fe, _ = run(exp, None, "00000005" + "0" * 24, flip)
    chk("ident picks call 5", rc == 0 and out.startswith("J 5 result 12345678 ") and fe[5] == "%08x" % (0x12345678 ^ 0x5A5A5A5A)
        and [x for i, x in enumerate(fe) if i != 5] == [x for i, x in enumerate(exp) if i != 5], out)
    # identity -> call 0 (7 mod 7): call 0 skipped, the next flippable one (call 1 is 0: degenerate) -> call 2
    rc, out, fe, _ = run(exp, None, "00000007" + "0" * 24, flip)
    chk("call 0 and a 0 word skipped", rc == 0 and out.startswith("J 2 result 00000076 "), out)
    # words whose flip is degenerate (5a5a5a5a -> 0, a5a5a5a5 -> ffffffff) and ffffffff itself are skipped
    exp2 = ["00000001", "5a5a5a5a", "a5a5a5a5", "ffffffff", "0000beef"]
    rc, out, fe, _ = run(exp2, None, "00000001" + "0" * 24, flip)
    chk("degenerate flips skipped", rc == 0 and out.startswith("J 4 result 0000beef "), out)
    # a void call flips a word of its arrays (the first non-degenerate one), EXPFILE unchanged
    expv = ["void", "void", "void"]
    mem = ["call=0 mem=0 data=00000001,00000002", "call=1 mem=0 data=00000000,0000abcd,00000007",
           "call=2 mem=0 data=00000003"]
    rc, out, fe, fm = run(expv, mem, "00000001" + "0" * 24, flip)
    chk("void call flips its array word", rc == 0 and out.startswith("J 1 mem:0:1 0000abcd ") and fe == expv
        and fm[1] == "call=1 mem=0 data=00000000,%08x,00000007" % (0xABCD ^ 0x5A5A5A5A) and fm[0] == mem[0] and fm[2] == mem[2], out)
    # nothing flippable: refused (exit 1, NONE)
    rc, out, fe, _ = run(["00000000", "ffffffff", "void"], None, "00000001" + "0" * 24, flip)
    chk("nothing flippable is refused", rc == 1 and out.startswith("NONE "), out)
    # one call only: call 0 is allowed
    rc, out, fe, _ = run(["00000042"], None, "0000000f" + "0" * 24, flip)
    chk("a one-call file flips call 0", rc == 0 and out.startswith("J 0 result 00000042 "), out)
    return bad


def main():
    bad = cases()
    # NEG: a flip.py that always flips call 0 must fail some case
    d = tempfile.mkdtemp(); neg = os.path.join(d, "flip_neg.py")
    src = open(FLIP).read().replace("j = (j0 + k) % n", "j = 0  # NEG").replace("        if j == 0 and n > 1:\n            continue\n", "")
    assert "# NEG" in src and "if j == 0 and n > 1" not in src
    open(neg, "w").write(src)
    print("NEG (flip.py that always flips call 0):")
    nb = cases(neg)
    print("NEG %s: %d case(s) failed" % ("PASS" if nb else "FAIL", len(nb)))
    sys.exit(1 if bad or not nb else 0)


if __name__ == "__main__":
    main()
