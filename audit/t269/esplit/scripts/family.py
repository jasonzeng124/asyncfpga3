#!/usr/bin/env python3
"""T269: the split family through skew.py's point: kr = 0.772^t, ks = 1.155^t (t=1: GUARD_LO / GUARD_HI; ks/kr = 1.4961^t).
usage: family.py T_REQ T_SEL [t ...] -> per t: kr ks ks/kr and the predicted raw margin kr*T_REQ - ks*T_SEL (tc = 0);
t0 = the t where it is 0 (rule E's raw margin 0)."""
import math, sys
tr, ts = float(sys.argv[1]), float(sys.argv[2])
t0 = math.log(tr / ts) / math.log(1.155 / 0.772)
print("t_req %d t_sel %d ratio %.4f -> t0 = %.4f (kr %.4f ks %.4f)" % (tr, ts, tr / ts, t0, 0.772 ** t0, 1.155 ** t0))
for t in [float(x) for x in sys.argv[3:]]:
    kr, ks = 0.772 ** t, 1.155 ** t
    print("t %.4f kr %.4f ks %.4f ks/kr %.4f predicted raw %+.0f ps" % (t, kr, ks, ks / kr, kr * tr - ks * ts))
