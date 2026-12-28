#!/usr/bin/env python3
"""mkspec.py SEED RUNG TRIMS_SRC FASM8 NOTE -- a board spec for one rung of the knife-edge ladder: flow v16's collatz
spec for SEED (research/data/suite/board/v16/collatz_sSEED.spec: K, SEED, SIZES, MLIR, ENV, SDF -- the same route)
with TRIMS pointing at research/data/ouredge/trims/collatz_sSEED_RUNG.txt (copied from TRIMS_SRC: MACRO=LEN for every
line that differs from SIZES, applied by LUT INIT only) and FASM = FASM8 (the rung's trimmed fasm md5, first 8, as
mkrung.sh made it; board_rebuild.sh refuses any other bits). Written to research/data/ouredge/specs/RUNG/collatz_sSEED.spec:
one directory per rung, so that board_suite.sh's K_sS naming (K = the name without _sS) still finds collatz's vectors."""
import os, re, shutil, sys

seed, rung, src, fasm, note = sys.argv[1:6]
R = os.path.abspath(os.path.join(os.path.dirname(__file__), "..", "..", ".."))
v16 = open(os.path.join(R, "research/data/suite/board/v16/collatz_s%s.spec" % seed)).read().splitlines()
tr = "research/data/ouredge/trims/collatz_s%s_%s.txt" % (seed, rung)
os.makedirs(os.path.join(R, "research/data/ouredge/trims"), exist_ok=True)
shutil.copy(src, os.path.join(R, tr))
out = ["# collatz seed %s, rung %s of the knife-edge ladder (research/data/ouredge/README.md): flow v16's shipped route "
       "(research/data/suite/board/v16/collatz_s%s.spec, same SDF) with its lines trimmed by LUT INIT to %s; %s" % (seed, rung, seed, tr, note)]
for l in v16:
    if l.startswith("#"):
        continue
    if l.startswith("TRIMS="):
        l = "TRIMS=" + tr
    elif l.startswith("FASM="):
        l = "FASM=" + fasm
    out.append(l)
d = os.path.join(R, "research/data/ouredge/specs", rung)
os.makedirs(d, exist_ok=True)
open(os.path.join(d, "collatz_s%s.spec" % seed), "w").write("\n".join(out) + "\n")
print(os.path.join(d, "collatz_s%s.spec" % seed))
