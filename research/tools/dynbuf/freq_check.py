#!/usr/bin/env python3
"""freq_check.py K FIXROOT PROFILER OUTDIR -- mkfreq.py's transition counts against Dynamatic's own profiler
(exp-frequency-profiler, built from Dynamatic c312dff3 with build_dynopt_cbc.sh) on the C main's call, for a fixture
that has the cf-level IR (FIXROOT/K/comp/cf_mem_interface_marked.mlir). The call's arguments and arrays come from
dynamatic_est.py's Oracle (the C's main(), as the estimator and mkfreq.py take them); the profiler gets them as its
--input-args-file (one line per argument; a memref as comma-separated values). Prints SAME / DIFFERS and both CSVs."""
import os
import re
import subprocess
import sys
import tempfile

R = os.environ.get("R") or os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "..", ".."))
sys.path.insert(0, os.path.join(R, "research", "tools", "suite"))
import dynamatic_est as de  # noqa: E402

k, fixroot, prof, out = sys.argv[1:5]
os.makedirs(out, exist_ok=True)
fx = os.path.join(fixroot, k, "comp")
cf = os.path.join(fx, "cf_mem_interface_marked.mlir")
cir = de.Circuit(os.path.join(fx, "handshake_transformed.mlir"))
src = de.find_source(k, os.path.join(fx, "handshake_transformed.mlir"))
orc = de.Oracle(src, cir)
sc, mems, _, _ = orc.main_call()
orc.close()
sig = re.search(r"func\.func @%s\((.*?)\)\s*(->|\{)" % k, open(cf).read()).group(1)
lines = []
for a in re.finditer(r"%arg\d+: ([^{,]+?)\s*\{handshake\.arg_name = \"(\w+)\"\}", sig):
    ty, name = a.group(1).strip(), a.group(2)
    if ty.startswith("memref"):
        lines.append(",".join(str(x) for x in mems[name]))
    else:
        lines.append(str(sc.get(name, 0)))
argf = os.path.join(out, "args.txt")
open(argf, "w").write("\n".join(lines) + "\n")
p = subprocess.run([prof, cf, "--top-level-function=" + k, "--input-args-file=" + argf], capture_output=True, text=True)
open(os.path.join(out, "profiler.csv"), "w").write(p.stdout)
open(os.path.join(out, "profiler.err"), "w").write(p.stderr)
subprocess.run([sys.executable, os.path.join(os.path.dirname(os.path.abspath(__file__)), "mkfreq.py"), k, fixroot,
                os.path.join(out, "mkfreq.csv")], check=True, env=dict(os.environ, R=R))
a = sorted(l for l in p.stdout.splitlines()[1:] if l.strip())
b = sorted(l for l in open(os.path.join(out, "mkfreq.csv")).read().splitlines()[1:] if l.strip())
print("%s: %s (profiler rc %d; args %s)" % (k, "SAME" if a == b else "DIFFERS", p.returncode, " | ".join(l[:40] for l in lines)))
if a != b:
    print("  profiler: %s\n  mkfreq:   %s" % (a, b))
