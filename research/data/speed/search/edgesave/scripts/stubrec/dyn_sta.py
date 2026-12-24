#!/usr/bin/env python3
"""record stub of research/tools/suite/dyn_sta.py (edgesave): STUB_STA = "nextpnr_ps sdf_ps slowmax_ps meas_ps gls_ps"
(the task's edge.txt columns 3-7); the answer is picked by the arguments edge38.sh passes."""
import os, sys
pn, sn, sm, ma, mb = os.environ["STUB_STA"].split()
a = " ".join(sys.argv[1:])
if "SLICE_FFX" in a:
    v = mb
    if "--json" in sys.argv:
        open(sys.argv[sys.argv.index("--json") + 1], "w").write("{}\n")
elif "dynsil_top.sdf" in a:
    v = sn
elif "--band 1 " in a + " ":
    v = sm
else:
    v = ma
print("period_ps %s" % v)
