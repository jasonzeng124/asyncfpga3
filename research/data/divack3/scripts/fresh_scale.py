#!/usr/bin/env python3
"""fresh_scale.py SDF BASE F OUT_JSON: one corner_audit worker in a FRESH process (no CA_FAST memo), fast_scale.py's spec, BASE's
chain arcs scaled by F; dumps {constraint: margin} (to compare with fast_scale.py's forked run, FS_DUMP)."""
import os, sys, json, subprocess
R = os.environ["SHARED"] + "/helpers/divack3/wt"
sdf, base, f, out = sys.argv[1], sys.argv[2], float(sys.argv[3]), sys.argv[4]
spec = {"a_frac": 0.03, "a_min": 50, "glo": 0.9, "ghi": 1.1, "drop_const": True, "rule_a_link": True,
        "osc": [], "cut": [], "drop": [], "scale": {base: f}, "keep_logs": True}
env = dict(os.environ, CA_FAST="0")
r = subprocess.run([sys.executable, R + "/research/tools/corner_audit.py", "--_worker", sdf, json.dumps(spec)],
                   stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True, env=env)
d = json.loads(r.stdout)
json.dump({k: c["margin"] for k, c in d["constraints"].items()}, open(out, "w"), indent=0, sort_keys=True)
print("constraints", len(d["constraints"]))
