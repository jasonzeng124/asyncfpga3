#!/usr/bin/env python3
"""test_fork_eq.py ROUTE_DIR CORNER OUT [--neg] -- the sign-off sizer's FORKED runs give the verdict's numbers.
signoff_size.py runs every sensitivity / verify run as a fork of its base run under CA_FAST's memo, with rule E's
divergence records inherited from the base run where ca_fast reuses a gate's row. This runs one scaled audit (every
chain of the route's 3 longest lines at 0.6 of its delay: a verify-like run that moves E, A and I rows) twice:
  A: signoff_size.install() -> base run -> the scaled run as a fork (the sizer's path);
  B: a fresh process, no memo, the twin installed as signoff_audit's own child does it, the same scale, (b) by
     signoff_audit.b_value with A's rule J and in-net inputs;
and compares every gating row's (b) margin. PASS iff all equal. --neg: B gets no CRPR credit (variant (a)); must FAIL.
A TEST TOOL."""
import json, pathlib, subprocess, sys
REPO = pathlib.Path(__file__).resolve().parents[5]
sys.path.insert(0, str(REPO / "research" / "tools"))
sys.path.insert(0, str(REPO / "cells" / "verify"))


def spec0(prefix):
    return {"a_frac": 0.0, "a_min": 0, "glo": 1.0, "ghi": 1.0, "drop_const": True, "rule_a_link": True, "osc": [],
            "cut": [], "drop": [], "prefix": prefix}


def arm_a(rd, corner, out):
    import signoff_size as SS
    CA = SS.install(rd, corner, out, rd / "pnr" / "soak_xray.sdf",
                    str(pathlib.Path(SS.os.environ.get("TC", "")) / "openxc7-src" / "prjxray"), "bridge_i.udut.")
    sdf = out / "soak.sdf"
    SS.shutil.copyfile(out / "signoff_max.sdf", sdf)
    ln = out / "soak_routed.json"
    if not ln.exists():
        ln.symlink_to(rd / "pnr" / "soak_routed.json")
    base = CA.run_worker(sdf, {**spec0("bridge_i.udut."), "chains": True, "keep_logs": True})
    geo = base["chains"]
    top = sorted(geo, key=lambda b: -(geo[b]["D"] or 0))[:3]
    scale = {b: 0.6 for b in top}
    ver = CA.run_worker(sdf, {**spec0("bridge_i.udut."), "scale": scale})
    gate = set(CA.SIZED_RULES) | set(CA.GATE_ONLY)
    rows = {k: c["margin"] for k, c in ver["constraints"].items() if c["rule"] in gate}
    moved = sum(1 for k, v in rows.items() if base["constraints"].get(k, {}).get("margin") != v)
    rows["_moved"] = moved
    st = {"arb_min": SS.ST["arb_min"], "arb_max": SS.ST["arb_max"], "ncr": SS.ST["ncr"]}
    return scale, rows, st


def arm_b(rd, corner, out, scale, st, neg):
    import signoff_audit as SO
    import os
    os.environ.pop("CA_FAST", None)
    sdf = out / "soak.sdf"
    sys.argv = [sys.argv[0], str(sdf)]
    import skew  # noqa: F401
    import tighten as T
    import corner_audit as CA
    CA.FAST = False
    SO.install_twin(T, skew, CA, str(out / "signoff_min.sdf"), str(sdf), False)
    t = SO.ram_tco(out / "signoff_max.sdf")
    if t is not None:
        T.T_CO = t
    T.RAM_GUARD = 0
    o = CA.worker(sdf, {**spec0("bridge_i.udut."), "scale": scale})
    import collections
    chk = collections.defaultdict(list)
    for c in SO.CR["check"]:
        chk[c[3]].append(c)
    ecr = {tuple(k): tuple(v) for k, v in SO.CR["E"].items()}
    gate = set(CA.SIZED_RULES) | set(CA.GATE_ONLY)
    rows = {}
    for k, c in o["constraints"].items():
        if c["rule"] not in gate:
            continue
        va, vb, _, _ = SO.b_value(k, c, c, c["margin"], ecr, chk, SO.CR["C"], st["ncr"], st["arb_min"], st["arb_max"],
                                  "bridge_i.udut.")
        rows[k] = (-1 if vb is None else int(vb)) if not neg else (c["margin"] if va is None else int(va))
    return rows


def main():
    if sys.argv[1] == "--_b":
        a = json.loads(sys.argv[2])
        rows = arm_b(pathlib.Path(a["rd"]), a["corner"], pathlib.Path(a["out"]), a["scale"], a["st"], a["neg"])
        sys.stdout = sys.__stdout__
        print("\n" + json.dumps(rows))
        return 0
    rd, corner, out = pathlib.Path(sys.argv[1]).resolve(), sys.argv[2], pathlib.Path(sys.argv[3]).resolve()
    neg = "--neg" in sys.argv
    scale, ra, st = arm_a(rd, corner, out)
    r = subprocess.run([sys.executable, __file__, "--_b", json.dumps({"rd": str(rd), "corner": corner, "out": str(out),
                        "scale": scale, "st": st, "neg": neg})], stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)
    if r.returncode != 0:
        print("test_fork_eq: NO-CHECK (arm B failed): " + r.stderr[-800:])
        return 2
    rb = json.loads(r.stdout.strip().splitlines()[-1])
    moved = ra.pop("_moved")
    bad = [(k, ra.get(k), rb.get(k)) for k in sorted(set(ra) | set(rb)) if ra.get(k) != rb.get(k)]
    for k, x, y in bad[:20]:
        print("  DIFFERS %-70s fork %s fresh %s" % (k[:70], x, y))
    print("test_fork_eq %s %s%s: %s -- scaled %s; %d gating rows (%d moved by the scale), %d differ" % (
        rd, corner, " NEG" if neg else "", "PASS" if not bad else "FAIL", ",".join(b.split(".")[-2] for b in scale),
        len(ra), moved, len(bad)))
    return 0 if not bad else 1


if __name__ == "__main__":
    sys.exit(main())
