#!/usr/bin/env python3
"""share1_oracle.py VECFILE -- audit T261: share_test_1's result for each call of a suite vector file, computed here
from the C (research/data/suite/dynsrc/share_test_1/share_test_1.c: tmp += a[i]*b[999-i]*5; tmp += a[999-i]*b[i];
int32 arithmetic), reading the file's "// a" / "// b" word blocks.  Not research's exp.txt."""
import sys, re
calls, cur, sec = [], None, None
for l in open(sys.argv[1]):
    l = l.strip()
    if l.startswith("// call"):
        cur = {"a": [], "b": []}; calls.append(cur); sec = None; continue
    m = re.match(r"^// ([ab])$", l)
    if m: sec = m.group(1); continue
    if l.startswith("//") or not l: continue
    if cur is not None and sec:
        cur[sec] += [int(w, 16) for w in l.split()]
def s32(x): x &= 0xffffffff; return x - (1 << 32) if x >> 31 else x
for c in calls:
    a = [s32(x) for x in c["a"]]; b = [s32(x) for x in c["b"]]
    assert len(a) == 1000 and len(b) == 1000, (len(a), len(b))
    t = 0
    for i in range(1000): t = s32(t + s32(s32(a[i] * b[999 - i]) * 5))
    for i in range(1000): t = s32(t + s32(a[999 - i] * b[i]))
    print("call odata %08x" % (t & 0xffffffff))
