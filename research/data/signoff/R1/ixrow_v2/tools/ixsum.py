#!/usr/bin/env python3
"""ixsum.py HEAD_VERDICT V2_VERDICT -- the verdict line of each, every Ix row HEAD -> v2 with v2's note (check passed /
fell back and why), and every non-Ix row that differs (key, status, margin)."""
import sys, re
def load(p):
    head, rows = "", {}
    for ln in open(p):
        if ln.startswith("# verdict"):
            head = ln.strip()
            continue
        f = ln.rstrip("\n").split("\t")
        if len(f) >= 5 and f[0] != "status":
            rows[(f[1], f[3])] = (f[0], f[2], f[4])
    return head, rows
h, H = load(sys.argv[1]); v, V = load(sys.argv[2])
print("HEAD: " + h); print("v2:   " + v)
for k in sorted(set(H) | set(V)):
    a, b = H.get(k), V.get(k)
    if k[0] == "Ix":
        note = re.sub(r".*margin -?\d+; ", "", b[2]) if b else "-"
        print("Ix %-55s %8s %-7s -> %8s %-7s | %s" % (k[1].replace("bridge_i.udut.", "").replace("G I-noup ", "").replace("G I-notime ", ""),
              a[1] if a else "-", a[0] if a else "-", b[1] if b else "-", b[0] if b else "-", note[:150]))
    elif a != b and not (a and b and a[:2] == b[:2]):
        print("NON-IX %s %s: %s -> %s" % (k[0], k[1][:70], a[:2] if a else None, b[:2] if b else None))
