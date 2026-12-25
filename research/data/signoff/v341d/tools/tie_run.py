#!/usr/bin/env python3
"""tie_run.py TREE XRAY_SDF ROUTED_JSON CORNER WORKDIR -- the sign-off's twin base run of one route at one corner
(research/tools/signoff_audit.py child(): corner_audit.worker under install_twin, guards 0, gap triage on), with TREE's
code; writes WORKDIR/result.json ({cons: {key: [rule, margin, knob, text]}, rc, gaps}) and the three audit logs.  Run it
with TREE = HEAD and TREE = HEAD + part1_tie.patch under the same environment and compare (tie_cmp.py)."""
import json, os, pathlib, sys
tree, xsdf, rjson, corner, wd = sys.argv[1:6]
tree = pathlib.Path(tree).resolve(); wd = pathlib.Path(wd); wd.mkdir(parents=True, exist_ok=True)
sys.path.insert(0, str(tree / "research/tools")); sys.path.insert(0, str(tree / "cells/verify"))
import signoff_audit as SA
lo, hi = SA.CORNERS[corner]
mn, mx = wd / f"{corner}_min.sdf", wd / f"{corner}_max.sdf"
if not mx.exists():
    SA.write_corner(xsdf, mn, lo, lo); SA.write_corner(xsdf, mx, hi, hi)
j = wd / f"{corner}_max_routed.json"
if not j.exists():
    os.symlink(os.path.abspath(rjson), j)
spec = {"sdf": str(mx), "min_sdf": str(mn), "twin": True, "a_frac": 0.0, "a_min": 0, "glo": 1.0, "ghi": 1.0,
        "prefix": "bridge_i.udut.", "log": str(wd), "t_co": None, "ram_guard": 0}
spec.pop("t_co")
r = SA.child(spec)
out = {"cons": {k: [c.get("rule"), c.get("margin"), c.get("knob"), c.get("text")] for k, c in r["cons"].items()},
       "rc": r["rc"], "gaps": [[g.get("kind"), g.get("label"), g.get("disp")] for g in (r.get("gaps") or [])]}
(wd / "result.json").write_text(json.dumps(out, sort_keys=True))
print("cons", len(out["cons"]), "rc", out["rc"], "gaps", len(out["gaps"]))
