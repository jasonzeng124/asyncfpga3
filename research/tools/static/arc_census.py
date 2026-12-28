#!/usr/bin/env python3
"""arc_census.py SDF... -- HOLE 2's arc census (PROGRAM 2026-12-22 22:38: "every primitive our sizing rule times must have
arcs"): per SDF (a route's gls xray.sdf, the file corner_audit.py / skew.py / tighten.py time), every cell type with its
instance count and how many instances carry an arc of their own (IOPATH or a timing check), then the cells with
connected pins and NO arc at all (research/tools/suite/dyn_sta.py's untimed_census: PSEUDO_GND / VCC and pads are
benign and not listed).  Works for either side's SDF."""
import collections
import importlib.util
import os
import sys

spec = importlib.util.spec_from_file_location(
    "ds", os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "suite", "dyn_sta.py"))
ds = importlib.util.module_from_spec(spec)
spec.loader.exec_module(ds)
for sdf in sys.argv[1:]:
    arcs, launch, setup, ctypes, has_arc = ds.parse_sdf(sdf, 0.2305, {})
    types = collections.Counter(ctypes.values())
    un = ds.untimed_census(arcs, launch, setup, ctypes, has_arc)
    witharc = collections.Counter(ctypes[i] for i in has_arc if i in ctypes)
    print(sdf)
    print("   types:", " ".join("%s=%d(arcs %d)" % (t, n, witharc.get(t, 0)) for t, n in sorted(types.items())))
    print("   untimed (connected, no arc):", " ".join("%s=%d" % kv for kv in sorted(un.items())) or "none")
