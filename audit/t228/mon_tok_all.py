#!/usr/bin/env python3
# T228 PS_MON_GEN wrapper: t205/mon_all.py's monitors + the token ring's steer (t228/mon_steer_tok.py) and mux joins
# (t228/mon_muxjoin_tok.py)
import os, subprocess, sys
d = os.path.dirname(os.path.abspath(__file__)); o = sys.argv[3]
subprocess.run([sys.executable, "-I", os.path.join(d, "..", "t205", "mon_all.py"), sys.argv[1], sys.argv[2], o + ".all"], check=True)
subprocess.run([sys.executable, "-I", os.path.join(d, "mon_steer_tok.py"), sys.argv[1], sys.argv[2], o + ".st"], check=True)
subprocess.run([sys.executable, "-I", os.path.join(d, "mon_muxjoin_tok.py"), sys.argv[1], sys.argv[2], o + ".mj"], check=True)
open(o, "w").write(open(o + ".all").read() + open(o + ".st").read() + open(o + ".mj").read())
