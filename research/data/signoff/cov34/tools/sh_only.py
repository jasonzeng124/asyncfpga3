#!/usr/bin/env python3
"""sh_only.py TREE XRAY_SDF ROUTED_JSON CORNER WD [MUX] -- corner_audit.rule_sh_rows alone (base-run settings: guard =
T.SLACK, no scale), to reproduce the census SH rows and trace the 'later' walk (earliest_disturbance) of one mux."""
import os, pathlib, sys
tree, xsdf, rj, corner, wd = sys.argv[1:6]; mux = sys.argv[6] if len(sys.argv) > 6 else None
tree = pathlib.Path(tree).resolve(); wd = pathlib.Path(wd); wd.mkdir(parents=True, exist_ok=True)
sys.path.insert(0, str(tree / "research/tools")); sys.path.insert(0, str(tree / "cells/verify"))
import signoff_audit as SA
lo, hi = SA.CORNERS[corner]
mx = wd / f"{corner}_max.sdf"
if not mx.exists():
    SA.write_corner(xsdf, mx, hi, hi)
j = wd / f"{corner}_max_routed.json"
if not j.exists():
    os.symlink(os.path.abspath(rj), j)
sys.argv = [sys.argv[0], str(mx)]
import tighten as T
import corner_audit as CA
T.req_guard = lambda p, t: 0 + T.SLACK
cons, st = CA.rule_sh_rows(T, str(mx), "bridge_i.udut.")
for k in sorted(cons, key=lambda k: cons[k]["margin"]):
    print(cons[k]["margin"], cons[k]["text"][:260])
