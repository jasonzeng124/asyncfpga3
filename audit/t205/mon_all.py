#!/usr/bin/env python3
# T205 PS_MON_GEN wrapper: t104/mon_both1.py (latch + steer monitors) + t205/mon_ramclk.py (RAM clock widths)
import os, subprocess, sys
d = os.path.dirname(os.path.abspath(__file__)); a, b = sys.argv[3] + ".lb", sys.argv[3] + ".rc"
subprocess.run([sys.executable, "-I", os.path.join(d, "..", "t104", "mon_both1.py"), sys.argv[1], sys.argv[2], a], check=True)
subprocess.run([sys.executable, "-I", os.path.join(d, "mon_ramclk.py"), sys.argv[1], sys.argv[2], b], check=True)
open(sys.argv[3], "w").write(open(a).read() + open(b).read())
