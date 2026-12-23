#!/usr/bin/env python3
"""one_run.py NAME -- run one missing horner_s2 plain job exactly as signoff_audit.run() would (same spec, same child
command, same cache format), so the twin-only instance finds it cached (--reuse-runs)."""
import json, os, pathlib, subprocess, sys
name = sys.argv[1]
R = "/tmp/bot/tmp/signoff2/wt/research/tools/signoff_audit.py"
base = {"a_frac": 0.0, "a_min": 0, "glo": 1.0, "ghi": 1.0, "prefix": "bridge_i.udut.", "osc": []}
if name.startswith("today_"):
    band = name.split("_")[1]
    spec = {**base, "a_frac": 0.03, "a_min": 50, "glo": 0.9, "ghi": 1.1,
            "sdf": "runs/pat/horner_s2_%s/soak.sdf" % band, "log": "runs/so/horner_s2/today_%s" % band}
else:
    spec = {**base, "sdf": "runs/so/horner_s2/%s/soak.sdf" % name, "log": "runs/so/horner_s2/%s" % name}
os.makedirs(spec["log"], exist_ok=True)
cache = pathlib.Path(spec["log"]) / "result.json"
if cache.exists():
    sys.exit("exists: %s" % cache)
r = subprocess.run([sys.executable, R, "--_run", json.dumps(spec)], stdout=subprocess.PIPE, stderr=subprocess.PIPE,
                   text=True, env={k: v for k, v in os.environ.items() if k != "CA_FAST"})
if r.returncode != 0:
    sys.exit("run %s failed:\n%s" % (name, r.stderr[-3000:]))
out = json.loads(r.stdout.strip().splitlines()[-1])
tmp = cache.with_suffix(".tmp")
tmp.write_text(json.dumps({"spec": spec, "code": "one_run", "r": out}))
tmp.rename(cache)
print("done", name)
