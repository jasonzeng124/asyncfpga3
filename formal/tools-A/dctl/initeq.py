#!/usr/bin/env python3
"""initeq.py -- formal A112 (untrusted, exhaustive): bd_link_dctl's four LUT INITs (cells/rtl/bd_link.v, frozen) against
the set / reset equations of research's FORMAL_ASK.md section 1 (rst = 0; s = 1 for LDN = 0; BROAD 0 and 1), and
bd_c2n_split's INIT against C(req_in, ~c_next), over every input combination. Prints the mismatches (none expected)."""
from dring import INIT_UB, INIT_UA, INIT_ULD, INIT_ULT, INIT_C2N, lut
from itertools import product
bad = 0
for r, ao, ld, b, a, lt, s in product((0, 1), repeat=7):
    # b  set req_in.ld.~ack_out, reset ack_out.~ld ; a set req_in.b.ld, reset ~req_in.~ld ; ld set lt.s.~a, reset a
    eb = (1 - (ao & (1 - ld))) if b else (r & ld & (1 - ao))
    ea = (r | ld) if a else (r & b & ld)
    eld = (1 - a) if ld else (lt & s & (1 - a))
    got = (lut(INIT_UB, r, ao, ld, b, 0), lut(INIT_UA, r, b, ld, a, 0), lut(INIT_ULD, lt, s, a, ld, 0))
    if got != (eb, ea, eld):
        bad += 1
        print("mismatch", dict(r=r, ao=ao, ld=ld, b=b, a=a, lt=lt, s=s), got, (eb, ea, eld))
    for broad in (0, 1):
        if lut(INIT_ULT, b, a, ao if broad else 0) != (1 - b) * (1 - a) * (1 - (ao if broad else 0)):
            bad += 1
            print("lt mismatch", b, a, ao, broad)
    if lut(INIT_UB, r, ao, ld, b, 1) or lut(INIT_UA, r, b, ld, a, 1) or lut(INIT_ULD, lt, s, a, ld, 1):
        bad += 1
        print("rst does not clear", r, ao, ld, b, a, lt, s)
for r, cn, h in product((0, 1), repeat=3):
    want = (r | (1 - cn)) if h else (r & (1 - cn))
    for o5 in (0, 1):  # O6 (I5 = 1) and O5 (I5 ignored = 0)
        if lut(INIT_C2N, r, cn, h, 0, 0, 1 - o5) != want:
            bad += 1
            print("c2n mismatch", r, cn, h, o5)
print("initeq: %d mismatches over 128 + 16 + 8 combinations" % bad)
