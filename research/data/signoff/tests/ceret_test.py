#!/usr/bin/env python3
"""ceret_test.py TREE -- ceret_gate.py must call a route NEG when only the SLOW_MAX corner has an internal C-element
return below 0 guarded (PROGRAM 2026-12-22 23:16 item 4). ce_return.run is replaced by a stub: at fast_min one cell
returns 900 ps against a 300 ps loop (guarded +). at slow_max the same cell returns 400 against 500 (guarded -).
HEAD (FAST_MIN only) prints ok and exits 0: FAIL. With gates.patch: NEG, exit 1: PASS."""
import contextlib, io, os, sys
tree = sys.argv[1]
sys.path.insert(0, os.path.join(tree, "research", "tools"))
sys.argv = ["ceret_gate.py", "routed.json", "xray.sdf"]
import ce_return  # noqa: E402


def stub(routed_json, sdf, corner, *a, **k):
    ret, loop = (900, 300) if corner == "fast_min" else (400, 500)
    return {"n_ce": 1, "n_q": 0, "per": {"bridge_i.udut.uinjected.ctl.u.u": ("INTERNAL", ret - loop, "A1", loop, ret, [])}}


ce_return.run = stub
import ceret_gate  # noqa: E402
buf = io.StringIO()
with contextlib.redirect_stdout(buf):
    rc = ceret_gate.main()
out = buf.getvalue().strip()
ok = rc == 1 and out.startswith("CERET_GATE NEG")
print("%s ceret slow-only negative: rc %s, %s" % ("PASS" if ok else "FAIL", rc, out[:160]))
sys.exit(0 if ok else 1)
