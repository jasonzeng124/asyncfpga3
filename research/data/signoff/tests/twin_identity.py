#!/usr/bin/env python3
"""twin_identity.py TREE SO_OUT CORNER -- signoff_audit's twin walks with the MIN map = the MAX SDF itself must
reproduce the plain MAX run row for row (the patch changes which arcs a walk reads, never a rule); and with the real
MIN map every row's margin must be <= the plain MAX run's (a shortest leg can only get shorter). Uses the cached
plain runs of SO_OUT/<corner>/max."""
import json, os, pathlib, subprocess, sys
tree, out, corner = sys.argv[1:4]
so = os.path.join(tree, "research", "tools", "signoff_audit.py")
d = pathlib.Path(out) / corner
mx = json.loads((d / "max" / "result.json").read_text())
spec = dict(mx["spec"])
spec.update({"twin": True, "min_sdf": spec["sdf"], "log": str(d / "twin_identity")})
os.makedirs(spec["log"], exist_ok=True)
r = subprocess.run([sys.executable, so, "--_run", json.dumps(spec)], stdout=subprocess.PIPE, stderr=subprocess.PIPE,
                   text=True)
if r.returncode:
    sys.exit(r.stderr[-2000:])
ti = json.loads(r.stdout.strip().splitlines()[-1])
a, b = mx["r"]["cons"], ti["cons"]
diff = [k for k in set(a) | set(b) if (a.get(k) or {}).get("margin") != (b.get(k) or {}).get("margin")]
print("%s identity (MIN map = MAX SDF): %d rows, %d differ%s" % ("PASS" if not diff else "FAIL", len(a), len(diff),
      (": " + "; ".join("%s %s/%s" % (k, (a.get(k) or {}).get("margin"), (b.get(k) or {}).get("margin"))
                        for k in sorted(diff)[:5])) if diff else ""))
tw = json.loads((d / "twin" / "result.json").read_text())["r"]["cons"]
worse = [k for k in tw if k in a and tw[k]["rule"] != "J" and tw[k]["margin"] > a[k]["margin"]]
print("%s monotone (twin <= plain MAX on every non-J row): %d of %d rows above%s" % (
    "PASS" if not worse else "FAIL", len(worse), len(tw),
    (": " + "; ".join("%s %d > %d" % (k, tw[k]["margin"], a[k]["margin"]) for k in sorted(worse)[:5])) if worse else ""))
