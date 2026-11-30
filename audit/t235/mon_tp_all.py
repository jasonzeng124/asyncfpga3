#!/usr/bin/env python3
# T235 PS_MON_GEN wrapper: t205/mon_all.py's monitors + t235/mon_ramx.py (cross-port same-word separations)
import os, subprocess, sys
d = os.path.dirname(os.path.abspath(__file__)); o = sys.argv[3]
subprocess.run([sys.executable, "-I", os.path.join(d, "..", "t205", "mon_all.py"), sys.argv[1], sys.argv[2], o + ".all"], check=True)
subprocess.run([sys.executable, "-I", os.path.join(d, "mon_ramx.py"), sys.argv[1], sys.argv[2], o + ".x"], check=True)
open(o, "w").write(open(o + ".all").read() + open(o + ".x").read())
