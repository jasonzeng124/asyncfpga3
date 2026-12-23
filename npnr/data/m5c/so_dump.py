#!/usr/bin/env python3
"""so_dump.py ROUTE_DIR --corner C --out DIR [signoff_size options] -- research/tools/signoff_size.py unchanged (its own
main(), same arguments), plus a dump of every audit run's rows after b_apply: one JSON file per run in $SO_DUMP
({"scale": {chain base: factor}, "base": bool, "rows": {key: [rule, a (so_a), b (margin), how, knob]}}).  Each file is
written by the process that made the run (the base run here, the sensitivity / verify runs in ca_fast's forks); the
file name is <pid>_<n>.json.  Used by M5c part 1 for the C++ per-row check.  SO_R = the research checkout.
SO_OLD_SCALE=1: a check knob -- corner_audit's scale_line_exact (residual-carrying, research 2026-12-23) replaced by the
plain int(round(w * f)) per arc it replaced, so the verify runs re-time as rulec npnr-m6 does (M5b ports the new one)."""
import json, os, pathlib, sys

R = pathlib.Path(os.environ["SO_R"])
sys.path.insert(0, str(R / "research" / "tools"))
import signoff_size as SS  # noqa: E402

DUMP = pathlib.Path(os.environ["SO_DUMP"])
DUMP.mkdir(parents=True, exist_ok=True)
N = [0]
o_install = SS.install


def install(*a, **k):
    CA = o_install(*a, **k)
    if os.environ.get("SO_OLD_SCALE") == "1":
        def old_scale(edges, srcs, b, f, pin_split, is_output):
            for src in srcs:
                edges[src] = [(d, int(round(w * f)) if CA.link_base(pin_split(d)[0]) == b else w) for d, w in edges[src]]
        CA.scale_line_exact = old_scale
    inner = CA.worker

    def worker(sdf, spec):
        out = inner(sdf, spec)
        N[0] += 1
        rows = {key: [c.get("rule"), c.get("so_a"), c.get("margin"), c.get("so_how", ""), c.get("knob")]
                for key, c in out["constraints"].items()}
        rec = {"scale": spec.get("scale") or {}, "base": bool(spec.get("chains")), "rows": rows}
        p = DUMP / ("%d_%d.json" % (os.getpid(), N[0]))
        p.with_suffix(".tmp").write_text(json.dumps(rec))
        os.replace(p.with_suffix(".tmp"), p)
        return out
    CA.worker = worker
    return CA


SS.install = install
sys.argv[0] = str(R / "research" / "tools" / "signoff_size.py")
sys.exit(SS.main())
