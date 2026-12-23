#!/usr/bin/env python3
"""a115_q3_nopath_test.py TREE SDF [--neg] -- formal A115 Q3, fail closed: a uco line whose ack reaches no payload pin of
its RAM (tighten.hold_delta -> (None, None)) must not pass silently. TREE's tighten main is run on SDF (gather_s4's
fast/min band SDF: 4 uco lines) with hold_delta made to find nothing; PASS iff (1) no line prints a hold bound, (2) every
uco line prints "<base>: hold not checked", and (3) TREE's corner_audit.gap_triage turns each into a GATE row labelled
with the line (the sign-off then cannot be CLEAN). 0647ce6577 has no hold_delta (it prints its 1x / 2x bound): FAIL.
--neg: hold_delta left as it is (every line reaches its RAM): no gap rows, the test must FAIL."""
import contextlib, io, os, pathlib, re, sys
tree, sdf = sys.argv[1], sys.argv[2]
neg = "--neg" in sys.argv
sys.path.insert(0, os.path.join(tree, "research", "tools"))
sys.path.insert(0, os.path.join(tree, "cells", "verify"))
sys.argv = [sys.argv[0], sdf]
import tighten as T                           # noqa: E402
import corner_audit as CA                     # noqa: E402
if not hasattr(T, "hold_delta"):
    print("FAIL A115 Q3 no-path: no hold_delta in this tree")
    sys.exit(1)
if not neg:
    T.hold_delta = lambda edges, ack, ram, limit=200000: (None, None)
T.SDF = pathlib.Path(sdf)
buf = io.StringIO()
with contextlib.redirect_stdout(buf):
    try:
        T.main()
    except SystemExit:
        pass
log = buf.getvalue()
sec = log.split("C. clock-to-out", 1)[-1].split("\nD. ", 1)[0]
bases = re.findall(r"^  (\S+\.uco): \d+ links, ack trails", sec, re.M)
bounds = [ln for ln in sec.splitlines() if "hold is bounded below" in ln]
nc = set(re.findall(r"^  (\S+\.uco): hold not checked", sec, re.M))
rows = CA.gap_triage(T, sdf, {"constraints": {}, "tighten_log": log, "skew_log": "", "arb_log": ""}, "bridge_i.udut.")
gated = {r["label"] for r in rows if r["disp"] == "GATE" and r["rule"] == "C"}
ok = bool(bases) and not bounds and nc == set(bases) and set(bases) <= gated
print("%s A115 Q3 no-path: %d uco line(s); hold bounds printed %d; 'hold not checked' %d; C gap rows GATE %d (%s)" % (
    "PASS" if ok else "FAIL", len(bases), len(bounds), len(nc), len(gated & set(bases)),
    ", ".join(sorted(b.replace("bridge_i.udut.", "") for b in gated & set(bases))) or "-"))
sys.exit(0 if ok else 1)
