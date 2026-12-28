#!/usr/bin/env python3
"""dsp_perturb.py IN.v OUT.v ADD_PS -- negative control for the DSP path delays: every T* parameter a
DSP48E1_DSP48E1 instance sets in IN.v gets ADD_PS more (the same file for vvp and CVC)."""
import re, sys
src, dst, add = sys.argv[1], sys.argv[2], int(sys.argv[3])
n = [0]
def inst(m):
    def one(p):
        n[0] += 1
        return ".%s(%d)" % (p.group(1), int(p.group(2)) + add)
    return re.sub(r"\.(T\w+)\((\d+)\)", one, m.group(0))
t = re.sub(r"^\s*DSP48E1_DSP48E1 #\(.*?\) c_\w+ \(", inst, open(src).read(), flags=re.M)
open(dst, "w").write(t)
print("dsp_perturb: %d delay parameters +%d ps" % (n[0], add))
