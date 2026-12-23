#!/usr/bin/env python3
"""ref3_run.py SRC RULE_DIR OUT_JSON -- the reference for rulec M3: corner_audit.worker() itself (CA:223-397), the
base audit of one corner SDF exactly as corner_audit runs it -- tighten.main, skew.main (verbose), arb_fork.main,
parse_logs, rule_a_from_link (A' / A'm) and rule_a_joined (A'j), with its relabelling -- at spec a_frac 0.03, a_min
50, guards 0.90 / 1.10, on RULE_DIR/soak.sdf (+ soak_routed.json beside it), CA_FAST off (its plain semantics).
Run with size_step.sh's environment (corpus3's caller sets it): PYTHONHASHSEED=1 BD_RAM_GUARD_PS=400 BD_SKEW_MUXN=1
BD_SKEW_STEER_SELF=1 BD_SKEW_AND_JOIN=1 CA_JOINAWARE=1 CA_SIZERULE=1 CA_BENCHCAP=1 (CA_FAST unset).
Writes {key: [rule, margin, knob, None]} and the logs (OUT_JSON + ".logs.json"); stderr: the CPU / wall time of each
part (tighten / skew / arb / A' / A'j) and in all."""
import json, os, resource, sys, time

SRC, RDIR, OUT = sys.argv[1:4]
assert os.environ.get("CA_FAST", "") != "1", "run with CA_FAST unset (plain semantics)"
sys.path.insert(0, os.path.join(SRC, "research/tools"))
sys.path.insert(0, os.path.join(SRC, "cells/verify"))
sdf = os.path.join(RDIR, "soak.sdf")
sys.argv = [sys.argv[0], sdf]
c00, w00 = time.process_time(), time.time()
import corner_audit as CA  # noqa: E402
import skew  # noqa: E402,F401  (imports tighten with argv [prog, sdf], as worker() does)
import tighten as T  # noqa: E402
import arb_fork  # noqa: E402
times = {}


def timed(mod, name, tag):
    f = getattr(mod, name)

    def g(*a, **k):
        c0, w0 = time.process_time(), time.time()
        try:
            return f(*a, **k)
        finally:
            c, w = times.get(tag, (0, 0))
            times[tag] = (c + time.process_time() - c0, w + time.time() - w0)
    setattr(mod, name, g)


timed(T, "main", "tighten")
timed(skew, "main", "skew")
timed(arb_fork, "main", "arb")
timed(CA, "rule_a_from_link", "aprime")
timed(CA, "rule_a_joined", "aj")
c0, w0 = time.process_time(), time.time()
out = CA.worker(sdf, {"a_frac": 0.03, "a_min": 50, "glo": 0.90, "ghi": 1.10, "keep_logs": True,
                      "rule_a_link": True})
c1, w1 = time.process_time(), time.time()
cons = {k: [c["rule"], c["margin"], c.get("knob"), None] for k, c in out["constraints"].items()}
json.dump(cons, open(OUT, "w"), indent=0)
json.dump({k: out.get(k) for k in ("tighten_log", "skew_log", "arb_log", "tighten_rc", "skew_rc", "arb_rc")},
          open(OUT + ".logs.json", "w"))
print("ref3_run rows %d rc tighten %s skew %s arb %s | worker cpu %.2f s wall %.2f s (import %.2f s) | %s | maxrss %d MB"
      % (len(cons), out.get("tighten_rc"), out.get("skew_rc"), out.get("arb_rc"), c1 - c0, w1 - w0, c0 - c00,
         " ".join("%s %.2f/%.2f" % (k, v[0], v[1]) for k, v in times.items()),
         resource.getrusage(resource.RUSAGE_SELF).ru_maxrss // 1024), file=sys.stderr)
