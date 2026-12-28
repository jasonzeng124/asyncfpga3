#!/usr/bin/env python3
"""debug: run corner_audit.rule_a_from_link on one sdf with CA_DEBUG_FOREIGN, print rows for sites matching argv[3]."""
import os, sys, pathlib, re
repo = pathlib.Path(sys.argv[1]); sdf = sys.argv[2]; pat = re.compile(sys.argv[3])
sys.path.insert(0, str(repo / "cells/verify")); sys.path.insert(0, str(repo / "research/tools"))
sys.argv = [sys.argv[0], sdf]
import skew, tighten as T
import corner_audit as CA
if getattr(skew, "AND_JOIN", None) is None:
    pass
out = CA.rule_a_from_link(T, skew, sdf)
for k, v in sorted(out.items()):
    if pat.search(k):
        print("ROW", k, v.get("partial"), v["margin"], v["text"][:300])
