#!/usr/bin/env python3
"""T265: bdc/test_const_data.py's intent check WITHOUT its stale preconditions (the regexes for an unfused shift, which
fail at 29295c8753 and c42537904d alike: the shift is fused): emit.py on a fixture with BDC_CONST_DATA=0 and =1 (plain
emit.py as the test runs it, the code's defaults), and every changed line must be a datapath `wire` line where a data
read became a literal.  usage: constdata_intent.py WT FIXTURE...  -> per fixture: changed lines, violations"""
import os, re, subprocess, sys
WT = sys.argv[1]
def emit(fx, flag):
    env = {"PATH": os.environ["PATH"], "HOME": os.environ["HOME"], "BDC_CONST_DATA": flag}
    r = subprocess.run([sys.executable, f"{WT}/bdc/emit.py", fx], env=env, cwd=f"{WT}/bdc", capture_output=True, text=True)
    return r.stdout if r.returncode == 0 else None
for fx in sys.argv[2:]:
    off, on = emit(fx, "0"), emit(fx, "1")
    name = "/".join(fx.split("/")[-4:-2])
    if off is None or on is None:
        print(name, "EMIT-FAILED"); continue
    a, b = off.splitlines(), on.splitlines()
    if len(a) != len(b):
        print(name, "LINECOUNT", len(a), len(b)); continue
    ch = [(x, y) for x, y in zip(a, b) if x != y]
    k = lambda s: re.sub(r"e\d+_data|\d+'h[0-9a-f]+|[a-z_0-9]+_data(\[[0-9:]+\])?", "K", s)
    bad = [(x, y) for x, y in ch if not (x.lstrip().startswith("wire ") and y.lstrip().startswith("wire ")
                                          and x.count("_data") > y.count("_data"))]
    print(name, "changed", len(ch), "violations", len(bad), *(f"\n    {x.strip()[:120]}\n => {y.strip()[:120]}" for x, y in bad[:2]))
