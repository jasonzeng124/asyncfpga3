#!/usr/bin/env python3
"""twin_fast_eq.py TREE SO_OUT CORNER -- the twin run with CA_FAST's memo installed over it (as signoff_size.py runs
the base run) must give the same rows as signoff_audit's unmemoized twin run (cached in SO_OUT/<corner>/twin)."""
import json, os, pathlib, sys
tree, out, corner = sys.argv[1:4]
d = pathlib.Path(out) / corner
ref = json.loads((d / "twin" / "result.json").read_text())
spec = ref["spec"]
sys.path.insert(0, os.path.join(tree, "cells", "verify"))
sys.path.insert(0, os.path.join(tree, "research", "tools"))
sys.argv = [sys.argv[0], spec["sdf"]]
os.environ["CA_FAST"] = "1"
import skew  # noqa: E402,F401
import tighten as T  # noqa: E402
import corner_audit as CA  # noqa: E402
import signoff_audit as SO  # noqa: E402
CA.FAST = True
SO.install_twin(T, skew, CA, spec["min_sdf"], spec["sdf"], False)
import io, contextlib  # noqa: E402
wspec = {"a_frac": 0.0, "a_min": 0, "glo": 1.0, "ghi": 1.0, "drop_const": True, "rule_a_link": True, "osc": [],
         "cut": [], "drop": [], "prefix": spec["prefix"], "keep_logs": False}
with contextlib.redirect_stdout(io.StringIO()):
    out_ = CA.worker(pathlib.Path(spec["sdf"]), wspec)
a, b = ref["r"]["cons"], out_["constraints"]
diff = [k for k in set(a) | set(b) if (a.get(k) or {}).get("margin") != (b.get(k) or {}).get("margin")]
print("%s twin + CA_FAST vs twin: %d / %d rows, %d differ%s" % ("PASS" if not diff else "FAIL", len(a), len(b), len(diff),
      (": " + "; ".join("%s %s/%s" % (k, (a.get(k) or {}).get("margin"), (b.get(k) or {}).get("margin"))
                        for k in sorted(diff)[:6])) if diff else ""))
