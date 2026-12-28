import os, sys, pathlib
repo = pathlib.Path(sys.argv[1]); sdf = sys.argv[2]
sys.path.insert(1, str(repo / "cells/verify")); sys.path.insert(2, str(repo / "research/tools"))
sys.argv = [sys.argv[0], sdf]
import skew, tighten as T
import corner_audit as CA
print("CA from", CA.__file__, file=sys.stderr)
ap = CA.rule_a_from_link(T, skew, sdf)
aprime = {k: v["margin"] for k, v in ap.items()}
out = CA.rule_a_joined(T, skew, sdf, aprime)
for k, v in sorted(out.items()):
    if "umux2" in k:
        print("AJ", k, v.get("rule"), v.get("margin"), v.get("text", "")[:400])
