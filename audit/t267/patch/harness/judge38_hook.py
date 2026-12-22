#!/usr/bin/env python3
# harness shim installed as research/tools/dyn38/judge38.py: one hook event, then 8acc13adfc's real judge38.py (judge38_real.py)
import os, runpy, subprocess, sys
H = os.environ.get("HK_HOOK")
if H and os.environ.get("HK_DIR"):
    tag = ("judge_flip " if "--flip" in sys.argv else "judge ") + sys.argv[1].split("/")[-2] + "/" + os.path.basename(sys.argv[1])
    subprocess.run(["bash", "-c", '. "$0"; hk_event "$1"', H, tag])
real = os.path.join(os.path.dirname(os.path.abspath(__file__)), "judge38_real.py")
sys.argv[0] = real
runpy.run_path(real, run_name="__main__")
