#!/usr/bin/env python3
"""so_eval.py ROUTE_DIR --corner slow|fast --sizes FILE --out DIR [--prefix P] [--key KEY ...] -- the corner sign-off
(variant (b), research/tools/signoff_size.py's runs: signoff_audit.b_value in every run) of ROUTE_DIR with the lines set
to FILE's sizes, as corner_audit's verify() does it: each changed line's chain arcs scaled to its predicted delay
(CA_SIZERULE pricing: a shortened line D - (n - m) x its own mean step, a padded one D + (m - n) x the route's
cheapest step). No re-route: a prediction, as the sizer's own verify. Prints one line per sized / gate-only row below 0
and every --key's margin; exit 0. A TEST TOOL (tests/test_target.sh), not the flow."""
import argparse, json, pathlib, re, sys
REPO = pathlib.Path(__file__).resolve().parents[5]
sys.path.insert(0, str(REPO / "research" / "tools"))
import signoff_size as SS  # noqa: E402


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("route_dir", type=pathlib.Path)
    ap.add_argument("--corner", required=True)
    ap.add_argument("--sizes", type=pathlib.Path, required=True)
    ap.add_argument("--out", type=pathlib.Path, required=True)
    ap.add_argument("--prefix", default="bridge_i.udut.")
    ap.add_argument("--key", action="append", default=[])
    a = ap.parse_args()
    rd = a.route_dir.resolve()
    pnr = rd / "pnr"
    CA = SS.install(rd, a.corner, a.out, pnr / "soak_xray.sdf", SS.os.environ.get("SO_PRJXRAY", "") or
                    str(pathlib.Path(SS.os.environ.get("TC", "")) / "openxc7-src" / "prjxray"), a.prefix)
    CA.MPFX = CA.macro(a.prefix)
    sdf = a.out / "soak.sdf"
    SS.shutil.copyfile(a.out / "signoff_max.sdf", sdf)
    ln = a.out / "soak_routed.json"
    if ln.is_symlink() or ln.exists():
        ln.unlink()
    ln.symlink_to(pnr / "soak_routed.json")
    spec = {"a_frac": 0.0, "a_min": 0, "glo": 1.0, "ghi": 1.0, "drop_const": True, "rule_a_link": True, "osc": [],
            "cut": [], "drop": [], "prefix": a.prefix}
    base = CA.run_worker(sdf, {**spec, "chains": True, "keep_logs": True})
    geo = base["chains"]
    sizes, _ = CA.read_sizes(pnr / "sizes.vh")
    prop, _ = CA.read_sizes(a.sizes)
    cells = list(json.load(open(pnr / "soak_routed.json"))["modules"].values())[0]["cells"]
    last = {}
    for n in cells:
        m = re.match(r"^(.*?)\.many\.stage\[(\d+)\]\.u\.", n)
        if m:
            last[m.group(1)] = max(last.get(m.group(1), -1), int(m.group(2)))
    steps = [s for g in geo.values() for s in g["steps"]]
    c_lo = min(steps) if steps else 0
    scale, changed = {}, []
    for b, g in geo.items():
        mac = CA.macro(CA.knob_of_base(b, last))
        if mac not in sizes or mac not in prop or prop[mac] == sizes[mac] or not g["D"]:
            continue
        n, m, D = g["n"], prop[mac], g["D"]
        c_own = sum(g["steps"]) / len(g["steps"]) if g["steps"] else D / n
        dn = D + (m - n) * c_lo if m > n else max(0, D - (n - m) * c_own)
        scale[b] = dn / D
        changed.append("%s %d->%d" % (mac, n, m))
    ver = CA.run_worker(sdf, {**spec, "scale": scale, "keep_logs": True})
    gate = set(CA.SIZED_RULES) | set(CA.GATE_ONLY)
    kern = lambda k: k.split(" ", 1)[1].startswith(a.prefix)
    bad = sorted((c["margin"], k) for k, c in ver["constraints"].items()
                 if c["rule"] in gate and kern(k) and c["margin"] < 0)
    print("so_eval %s corner %s sizes %s: %d line(s) changed; %d sized / gate-only row(s) below 0" % (
        rd, a.corner, a.sizes, len(changed), len(bad)))
    for mg, k in bad:
        print("  BELOW %+6d %s" % (mg, k))
    for k in a.key:
        c = ver["constraints"].get(k)
        print("  KEY %s %s" % (c["margin"] if c else "absent", k))
    return 0


if __name__ == "__main__":
    sys.exit(main())
