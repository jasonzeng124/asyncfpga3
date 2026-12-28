#!/usr/bin/env python3
"""s_twin_test.py TREE ROUTE_DIR OUT [--neg] -- rule S under the corner sign-off's twin (signoff_audit.install_twin): every
must-be-LATER term at the corner's MIN, every must-be-EARLIER term at its MAX (formal A113 Q-S1), the probe of
research/data/signoff/a113/tests/qs1_test.py: a MIN map with EVERY arc at 0 ps, the MAX SDF the FAST corner's MAX.
Then every S row's later legs (tail -> done, done -> ucapen -> enable + its arc, done -> L's node -> enable + EN -> Q,
the Muller close's round trip) are 0, so each term's "later" equals rule C's best (the ack at 0 against the RAM clock at
its MAX arrival, < 0), and its "earlier" (T_CO + the data walk at MAX) is > 0. PASS iff every S row on the route shows
exactly that for every term. Base (no rule S): FAIL. --neg: the patched tree with tighten.arc_later left the identity
after install_twin (the enable arcs read at MAX): must FAIL."""
import json, os, pathlib, re, subprocess, sys
tree, rd, out = sys.argv[1:4]
neg = "--neg" in sys.argv
out = pathlib.Path(out); out.mkdir(parents=True, exist_ok=True)
sys.path.insert(0, os.path.join(tree, "research", "tools"))
pnr = pathlib.Path(rd) / "seed1" / "pnr"
import signoff_audit as SO  # noqa: E402
SO.write_corner(pnr / "soak_xray.sdf", out / "soak.sdf", "fmax", "fmax")
RE_TRI = re.compile(r"\((-?\d+):(-?\d+):(-?\d+)\)")
with open(out / "zero.sdf", "w") as f:
    for ln in open(out / "soak.sdf"):
        f.write(RE_TRI.sub("(0:0:0)", ln) if SO.RE_ARC.search(ln) else ln)
ln_ = out / "soak_routed.json"
if not ln_.exists():
    ln_.symlink_to((pnr / "soak_routed.json").resolve())
spec = {"a_frac": 0.0, "a_min": 0, "glo": 1.0, "ghi": 1.0, "prefix": "bridge_i.udut.", "osc": [],
        "sdf": str(out / "soak.sdf"), "min_sdf": str(out / "zero.sdf"), "twin": True, "log": str(out / "log")}
t = SO.ram_tco(out / "soak.sdf")
if t is not None:
    spec.update(t_co=t, ram_guard=0)
os.makedirs(spec["log"], exist_ok=True)
code = ("import sys, json; sys.argv = [sys.argv[0], '--_run', sys.argv[1]]; sys.path.insert(0, %r); import signoff_audit as SO\n"
        "o = SO.install_twin\n"
        "def inst(T, *a, **k):\n"
        "    o(T, *a, **k)\n"
        "    T.arc_later = lambda s, d, w: w\n"
        "%s\n"
        "SO.main()\n") % (os.path.join(tree, "research", "tools"), "SO.install_twin = inst" if neg else "")
r = subprocess.run([sys.executable, "-c", code, json.dumps(spec)], stdout=subprocess.PIPE, stderr=subprocess.PIPE,
                   text=True, env={k: v for k, v in os.environ.items() if k != "CA_FAST"})
if r.returncode:
    sys.exit("s_twin_test: the twin run failed:\n" + r.stderr[-3000:])
cons = json.loads(r.stdout.strip().splitlines()[-1])["cons"]
rows = {k: c for k, c in cons.items() if c.get("rule") == "S"}
if not rows:
    print("FAIL: no S row under the twin")
    sys.exit(1)
bad = 0
for k, c in sorted(rows.items()):
    m = re.search(r"ack trails clock (-?\d+) \+ tail->done (-?\d+)", c["text"])
    best, ack = int(m.group(1)), int(m.group(2))
    legs = c.get("legs", {})
    wrong = [(t_, l) for t_, l in legs.items() if l[0] != best or l[1] <= 0]
    ok = best < 0 and ack == 0 and legs and not wrong
    bad += not ok
    print("%s %s: best %d, tail->done %d, terms %s" % ("PASS" if ok else "FAIL", k[:70], best, ack,
          ", ".join("%s later %d earlier %d" % (t_, l[0], l[1]) for t_, l in sorted(legs.items()))))
sys.exit(1 if bad else 0)
