#!/bin/bash
#CLUSTER array=1 cores=1 mem=2G time=10
# npnr: can a farm task build and load skew.walk's compiled loop at first use? (research FOR-NPNR 2026-12-04 02:15:
# build at first use into the task's own checkout, Python fallback; probe the image from a request.)
# Prints the C compiler, the python3 that runs corner_audit.py and its headers, then builds npnr/data/walkc/_walkc.c
# (the module cells/verify/skew.py will build into its own __pycache__) into a gitignored __pycache__ of this checkout,
# loads it and walks a 4-pin graph. Expected last line, as on the desktop (gcc 13, Python 3.12):
# WALK ([{'a': 0, 'b': 5, 'c': 2, 's': 8}, {'s': 8}], [{'a': None, 'b': (0, 'a'), 'c': (0, 'a'), 's': (0, 'b')}, {'s': (0, 'b')}])
set -uo pipefail
{
  echo "== compiler"; command -v gcc cc; gcc --version 2>&1 | head -1
  echo "== python3"; command -v python3
  python3 -c 'import sys, sysconfig; print(sys.version.split()[0], sysconfig.get_config_var("EXT_SUFFIX")); print(sysconfig.get_paths()["include"])'
  I=$(python3 -c 'import sysconfig; print(sysconfig.get_paths()["include"])')
  SUF=$(python3 -c 'import sysconfig; print(sysconfig.get_config_var("EXT_SUFFIX"))')
  ls -l "$I/Python.h"
  echo "== build into this checkout"
  D=npnr/data/walkc/__pycache__; mkdir -p "$D"
  gcc -O2 -shared -fPIC -I "$I" npnr/data/walkc/_walkc.c -o "$D/_walkc_probe$SUF" && echo "BUILD OK"
  echo "== load, walk"
  python3 - "$D/_walkc_probe$SUF" <<'EOF'
import importlib.util, sys
spec = importlib.util.spec_from_file_location("_walkc", sys.argv[1])
m = importlib.util.module_from_spec(spec)
spec.loader.exec_module(m)
E = {"a": [("b", 5), ("c", 2)], "c": [("b", 1)], "b": [("s", 3)]}
print("WALK", m.walk(E, {"s"}, {"s": [("b", 3)]}, set(), set(), set(), "a", True, None, None, None, None, 6, len(E) + 1))
EOF
} > "$OUT/summary.txt" 2>&1
cat "$OUT/summary.txt"
