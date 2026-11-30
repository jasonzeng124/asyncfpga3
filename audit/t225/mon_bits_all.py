#!/usr/bin/env python3
# T225 PS_MON_GEN wrapper: t205/mon_all.py's monitors + t225/mon_latch_bits.py (per-LUT holds of $MON_BITS_RE instances)
import os, subprocess, sys
d = os.path.dirname(os.path.abspath(__file__)); o = sys.argv[3]
subprocess.run([sys.executable, "-I", os.path.join(d, "..", "t205", "mon_all.py"), sys.argv[1], sys.argv[2], o + ".all"], check=True)
subprocess.run([sys.executable, os.path.join(d, "mon_latch_bits.py"), sys.argv[1], sys.argv[2], o + ".bits"], check=True)
open(o, "w").write(open(o + ".all").read() + open(o + ".bits").read())
