#!/usr/bin/env python3
"""lut_inits.py -- the LUT INIT constants of research/data/twophase/cells/bd_tp.v, computed from the functions written
in that file's comments (I0 = bit 0 of the table index).  Run it to re-derive every constant; it prints the table."""


def init(fn, n):
    v = 0
    for i in range(1 << n):
        b = [(i >> k) & 1 for k in range(n)]
        if fn(*b):
            v |= 1 << i
    return v


F = {
    # merge: per-input acknowledge, "takes the input's phase once the stage behind has caught up with in0 ^ in1"
    "merge.ua0  (in0,in1,zack,a0,rst)": (lambda i0, i1, z, q, r: 0 if r else (i0 if z == (i0 ^ i1) else q), 5),
    "merge.ua1  (in0,in1,zack,a1,rst)": (lambda i0, i1, z, q, r: 0 if r else (i1 if z == (i0 ^ i1) else q), 5),
    "merge.uclr (xr,xa) [v2; v1 was (in0^a0)|(xr^xa) = 16'h6FF6]": (lambda xr, xa: xr ^ xa, 2),
    "merge.usel (in1,a1,clr,sel,rst)": (lambda i1, a1, c, q, r: 0 if r else (1 if i1 ^ a1 else (0 if c else q)), 5),
    "steer.u1   (req,s,req0,req1,rst)": (lambda rq, s, r0, q, r: 0 if r else ((rq ^ r0) if s else q), 5),
    "steer.u0   (req,s,req1,req0,rst)": (lambda rq, s, r1, q, r: 0 if r else ((rq ^ r1) if not s else q), 5),
    "x24.uxa    (oack,ireq,xa,rst)": (lambda a, rq, q, r: 0 if r else (rq if a else q), 4),
    "x24.uax    (oack,xa,ax,rst)": (lambda a, xa, q, r: 0 if r else (xa if not a else q), 4),
    "x42.uack   (x,e,m,a0)": (lambda x, e, m, a0: x & (e == m) & (a0 == e), 4),
    "xor2": (lambda a, b: a ^ b, 2),
}
for k, (f, n) in F.items():
    print("%-36s %d'h%0*X" % (k, 1 << n, (1 << n) // 4, init(f, n)))
# x42.ut: LUT6_2, I0 x, I1 e, I2 m, I3 rst, I4 0, I5 1: O6 = INIT[63:32] (e), O5 = INIT[31:0] (m)
o6 = init(lambda x, e, m, r, z: 0 if r else (m if x else e), 5)
o5 = init(lambda x, e, m, r, z: 1 if r else (m if x else 1 - e), 5)
print("%-36s 64'h%08X_%08X" % ("x42.ut (x,e,m,rst,0,1) O6=e O5=m", o6, o5))
