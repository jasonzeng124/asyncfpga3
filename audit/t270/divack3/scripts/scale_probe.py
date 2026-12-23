#!/usr/bin/env python3
"""scale_probe.py TREE MODE SDF BASE OUTPREFIX F1 [F2 ...]: corner_audit's worker as main() calls it (a_frac/a_min from
CA_SIZERULE defaults below, guards 0.90/1.10), on corner SDF `SDF`, with chain BASE's arcs scaled by each F.
MODE fork: CA_FAST=1 as main() runs it (base in-process, forked verify runs); MODE fresh: one fresh process per F
(CA_FAST=0).  Writes OUTPREFIX_f<F>.json {constraint: margin}; prints every rule-A row of BASE's cell and the line delay."""
import os, sys, json, subprocess
tree, mode, sdf, base, pre = sys.argv[1:6]
facs = [float(x) for x in sys.argv[6:]]
A_FRAC, A_MIN = float(os.environ.get("SP_AFRAC", "0.03")), int(os.environ.get("SP_AMIN", "50"))
spec = {"a_frac": A_FRAC, "a_min": A_MIN, "glo": 0.9, "ghi": 1.1, "drop_const": True, "rule_a_link": True,
        "osc": [], "cut": [], "drop": []}
cell = base.rsplit(".udly", 1)[0]
def show(tag, out):
    for k, c in sorted(out["constraints"].items()):
        if k.split(" ", 1)[-1] == cell and k.split(" ")[0] in ("A", "A'", "A'j", "A'm"):
            print(tag, k, c["margin"], c.get("text", "")[:170].strip(), flush=True)
def dump(f, out):
    json.dump({k: c["margin"] for k, c in out["constraints"].items()}, open("%s_f%g.json" % (pre, f), "w"), indent=0, sort_keys=True)
if mode == "fork":
    assert os.environ.get("CA_FAST") == "1"
    sys.argv = [sys.argv[0]]
    sys.path.insert(0, tree + "/research/tools")
    import corner_audit as CA
    b = CA.run_worker(sdf, {**spec, "chains": True, "keep_logs": True})
    show("base", b); dump(1.0, b)
    for f in facs:
        v = CA.run_worker(sdf, {**spec, "scale": {base: f}, "keep_logs": True})
        show("f=%g" % f, v); dump(f, v)
else:
    env = dict(os.environ, CA_FAST="0")
    for f in facs:
        r = subprocess.run([sys.executable, tree + "/research/tools/corner_audit.py", "--_worker", sdf,
                            json.dumps({**spec, "scale": {base: f}, "keep_logs": True})],
                           stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True, env=env)
        if r.returncode:
            print("worker failed", r.stderr[-2000:]); sys.exit(1)
        v = json.loads(r.stdout)
        show("fresh f=%g" % f, v); dump(f, v)
