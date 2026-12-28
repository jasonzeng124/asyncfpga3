#!/usr/bin/env python3
"""qs1_test.py TREE ROUTE_DIR OUT [--neg] -- formal A113 Q-S1: under the corner sign-off's twin every must-be-LATER term
is at the corner's MIN, the direct arc reads included. Probe: a MIN map with EVERY arc at 0 ps (the MAX SDF is the FAST
corner's MAX). Then every must-be-later term is 0, and:
  rule I / K rows: "close 0";  rule L rows: "reclose 0";
  rule C rows: "ack trails the clock edge by N ps" with N < 0 (the ack at 0, the RAM clock -- must be EARLIER -- at its
  longest MAX arrival; reading the clock from the ack's shortest table gives N = 0);
  A'j rows captured by a latch: "capture 0" (the EN -> Q arc; rows captured by a bench flop carry CA_BENCHCAP's constant).
HEAD (direct reads at MAX, the clock from the shortest table) FAILS; with the A113 patch PASSES. --neg: the patched tree
with the hook undone (tighten.arc_later left the identity after install_twin): must FAIL (the probe has teeth).
Prints one PASS / FAIL line per rule and exits 1 on any FAIL."""
import json, os, pathlib, re, subprocess, sys
tree, rd, out = sys.argv[1:4]
neg = "--neg" in sys.argv
out = pathlib.Path(out); out.mkdir(parents=True, exist_ok=True)
sys.path.insert(0, os.path.join(tree, "research", "tools"))
pnr = pathlib.Path(rd) / "seed1" / "pnr"
xsdf = pnr / "soak_xray.sdf"
import signoff_audit as SO  # noqa: E402
SO.write_corner(xsdf, out / "soak.sdf", "fmax", "fmax")
RE_TRI = re.compile(r"\((-?\d+):(-?\d+):(-?\d+)\)")
with open(out / "zero.sdf", "w") as f:
    for ln in open(out / "soak.sdf"):
        if SO.RE_ARC.search(ln):
            ln = RE_TRI.sub("(0:0:0)", ln)
        f.write(ln)
ln_ = out / "soak_routed.json"
if not ln_.exists():
    ln_.symlink_to((pnr / "soak_routed.json").resolve())
spec = {"a_frac": 0.0, "a_min": 0, "glo": 1.0, "ghi": 1.0, "prefix": "bridge_i.udut.", "osc": [],
        "sdf": str(out / "soak.sdf"), "min_sdf": str(out / "zero.sdf"), "twin": True, "log": str(out / "log")}
t = SO.ram_tco(out / "soak.sdf") if hasattr(SO, "ram_tco") else None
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
    sys.exit("qs1_test: the twin run failed:\n" + r.stderr[-3000:])
cons = json.loads(r.stdout.strip().splitlines()[-1])["cons"]
checks = {"I": [], "K": [], "L": [], "C": [], "A'j": []}
for k, c in cons.items():
    t_, rule = c.get("text", ""), c.get("rule")
    if rule == "I" and k.startswith("I "):
        m = re.search(r"\bclose\s+(-?\d+)", t_)
        checks["I"].append((k, m and int(m.group(1)) == 0, m.group(1) if m else "no close"))
    elif rule == "K" and k.startswith("K "):
        m = re.search(r"\bclose\s+(-?\d+)", t_)
        checks["K"].append((k, m and int(m.group(1)) == 0, m.group(1) if m else "no close"))
    elif rule == "L" and k.startswith("L "):
        m = re.search(r"\breclose\s+(-?\d+)", t_)
        checks["L"].append((k, m and int(m.group(1)) == 0, m.group(1) if m else "no reclose"))
    elif rule == "C" and k.startswith("C "):
        m = re.search(r"trails the clock edge by (-?\d+) ps", t_)
        checks["C"].append((k, m and int(m.group(1)) < 0, m.group(1) if m else "no trail"))
    elif k.startswith("A'j ") and "capture" in t_:
        m = re.search(r"\bcapture\s+(-?\d+)", t_)
        if m and int(m.group(1)) >= 19000 and os.environ.get("CA_BENCHCAP") == "1":
            continue                    # a bench flop's capture: CA_BENCHCAP's constant, not an arc
        checks["A'j"].append((k, m and int(m.group(1)) == 0, m.group(1) if m else "no capture"))
bad = 0
for rule, rows in checks.items():
    if not rows:
        print("SKIP %s: no rows on this route" % rule)
        continue
    f = [x for x in rows if not x[1]]
    bad += bool(f)
    print("%s %s: %d row(s), %d wrong%s" % ("FAIL" if f else "PASS", rule, len(rows), len(f),
          (": " + "; ".join("%s = %s" % (x[0][:60], x[2]) for x in f[:3])) if f else ""))
sys.exit(1 if bad else 0)
