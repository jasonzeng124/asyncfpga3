#!/usr/bin/env python3
"""inject_nopath.py TREE corner_audit-args... -- TREE's corner_audit.py main() in this process (CA_FAST=1) with
tighten.hold_delta() returning (None, None): every clock-to-out line prints "<base>: hold not checked" (research
a3cb05fa07, A115), which must gate as a rule C gap (gap_triage kind "?") and make tighten exit 1.  The pattern of
research/data/signoff/tests/inject_ca.py; M5b's check of rulec's RULEC_INJECT=ch_nopath against the Python."""
import os, sys
tree = sys.argv[1]
sys.argv = [sys.argv[0]] + sys.argv[2:]
os.environ["CA_FAST"] = "1"
sys.path.insert(0, os.path.join(tree, "research", "tools"))
sys.path.insert(0, os.path.join(tree, "cells", "verify"))
import corner_audit as CA                                   # noqa: E402
_orig_worker = CA.worker


def worker(sdf, spec):
    sys.path.insert(0, str(CA.VERIFY))
    saved = sys.argv
    sys.argv = [sys.argv[0], str(sdf)]
    import tighten as T                                     # noqa: E401
    sys.argv = saved
    T.hold_delta = lambda *a, **k: (None, None)
    return _orig_worker(sdf, spec)


CA.worker = worker
sys.exit(CA.main())
