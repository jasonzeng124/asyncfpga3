#!/usr/bin/env python3
"""sdf_perturb.py IN OUT [STRIDE] [ADD] -- a stand-in for one sizer round's change, for rule_inc's farm check: every
STRIDE-th (default 50) INTERCONNECT line of an SDF with a nonzero delay gets ADD ps (default 300) on each of its numbers;
nothing else changes (byte for byte). Deterministic. Prints how many lines it changed.
Why 50 / 300: at 500 / 37 (usqrt s1 r4, 0.31) both negative controls (negctl_nc1 / nc2: 622 stale tables carried) still
came out SAME -- the rule's outputs hid the defect; at 50 / 300 both come out DIFFERENT (5 files) while rule_inc
(1502 tables refused, 4242 carried) is SAME."""
import re, sys
src, dst = sys.argv[1], sys.argv[2]
stride = int(sys.argv[3]) if len(sys.argv) > 3 else 50
add = int(sys.argv[4]) if len(sys.argv) > 4 else 300
num = re.compile(r"\((\d+):(\d+):(\d+)\)")
n = k = 0
with open(src) as f, open(dst, "w") as g:
    for line in f:
        if "(INTERCONNECT " in line and num.search(line) and not line.rstrip().endswith("(0:0:0) (0:0:0))"):
            n += 1
            if n % stride == 0:
                line = num.sub(lambda m: "(%d:%d:%d)" % tuple(int(x) + add for x in m.groups()), line)
                k += 1
        g.write(line)
print("sdf_perturb: %d of %d nonzero INTERCONNECT lines changed by +%d ps" % (k, n, add))
