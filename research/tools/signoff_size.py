#!/usr/bin/env python3
"""signoff_size.py ROUTE_DIR --corner slow|fast --out DIR [--xray SDF] [corner_audit options] -- corner_audit.py's own
sizing (CA_SIZERULE's proposal: every line as short as its constraints allow, a short constraint padded on its knob)
with the corner sign-off's walks (research/tools/signoff_audit.py, variant (a): the must-be-later legs on the corner's
MIN arcs, the must-be-earlier legs on its MAX arcs, guards 0). What the sizer would propose if the sign-off were the
rule: research/data/signoff/SIGNOFF.md section 3's cost measurement. NOT the sizer the sign-off needs (section 4):
corner_audit's pricing and padding are unchanged, so a line on both legs of a row is padded as today.

How: corner_audit's corner SDF (soak.sdf) is the corner's MAX (signoff_audit.write_corner), every audit run gets
install_twin() before its first walk (the base run in this process; with CA_FAST=1 every later run is a fork of it and
inherits the patch; ca_fast's memo is installed over the twin walks and keys every walk by its `longest` flag, so a
MIN table is never handed to a MAX walk -- checked against the unmemoized twin run, signoff_audit's own, on lfsr_s1).
Guards: --guard-lo 1 --guard-hi 1 --a-frac 0 --a-min 0 are forced, rule B's BD_RAM_GUARD_PS is 0 and rule C's
clock-to-out the corner's MAX (signoff_audit.ram_tco). CRPR is not applied (variant (a))."""
import argparse, os, pathlib, shutil, sys

HERE = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent.parent / "cells" / "verify"))
import signoff_audit as SO  # noqa: E402


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("route_dir", type=pathlib.Path)
    ap.add_argument("--corner", choices=sorted(SO.CORNERS), required=True)
    ap.add_argument("--out", type=pathlib.Path, required=True)
    ap.add_argument("--xray", type=pathlib.Path)
    a, rest = ap.parse_known_args()
    rd = a.route_dir.resolve()
    pnr = rd / "pnr" if (rd / "pnr").is_dir() else rd
    xsdf = a.xray or pnr / "soak_xray.sdf"
    a.out.mkdir(parents=True, exist_ok=True)
    lo, hi = SO.CORNERS[a.corner]
    smin, smax = a.out / "signoff_min.sdf", a.out / "signoff_max.sdf"
    SO.write_corner(xsdf, smin, lo, lo)
    SO.write_corner(xsdf, smax, hi, hi)
    import corner_sdf
    corner_sdf.main = lambda cargs: shutil.copyfile(smax, cargs[2])    # soak.sdf = the corner's MAX, nothing banded
    import corner_audit as CA
    o_worker = CA.worker
    done = []

    def worker(sdf, spec):
        if not done:
            sys.argv = [sys.argv[0], str(sdf)] + [x for o in spec.get("osc", []) for x in ("--osc", o)]
            import skew                                          # noqa: F401 (as worker imports it)
            import tighten as T
            SO.install_twin(T, skew, CA, str(smin), str(sdf), False)
            t = SO.ram_tco(smax)            # rule C's clock-to-out at the corner's MAX; rule B unguarded (as the audit)
            if t is not None:
                T.T_CO = t
            T.RAM_GUARD = 0
            done.append(1)
        return o_worker(sdf, spec)
    CA.worker = worker
    sys.argv = [str(HERE / "corner_audit.py"), str(rd), "--out", str(a.out), "--uniform", "1",
                "--guard-lo", "1", "--guard-hi", "1", "--a-frac", "0", "--a-min", "0"] + rest
    return CA.main()


if __name__ == "__main__":
    sys.exit(main())
