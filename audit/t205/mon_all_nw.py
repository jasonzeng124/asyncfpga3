#!/usr/bin/env python3
# T209 PS_MON_GEN wrapper: steer / latch monitors (t104/mon_both1.py) + LUT-output width monitor (mon_netwidth.py)
import os, subprocess, sys
d = os.path.dirname(os.path.abspath(__file__)); a, b = sys.argv[3] + ".lb", sys.argv[3] + ".nw"
subprocess.run([sys.executable, "-I", os.path.join(d, "..", "t104", "mon_both1.py"), sys.argv[1], sys.argv[2], a], check=True)
subprocess.run([sys.executable, "-I", os.path.join(d, "mon_netwidth.py"), sys.argv[1], sys.argv[2], b], check=True, env=dict(os.environ))
open(sys.argv[3], "w").write(open(a).read() + open(b).read())
