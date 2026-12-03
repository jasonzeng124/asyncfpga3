#!/usr/bin/env python3
"""pin_band.py NET.json BAND.json OUT.json  (shard A, 2026-11-29; UNTRUSTED arithmetic, a band hypothesis made explicit)

The board measured where this die sits in prjxray's band (BAND.json: research's band positions for LUT / wire / site
pips, CARRY4 and MUXF7, tonight and in August). This rewrites a decoded net (formal's decoder: net.json, one
{fmin, fmax, smin, smax} per gate pin) so that formal's corner model ITSELF is the measured band:
  * a measured arc: fmin = fmax = d(tonight's low position), smin = smax = d(August's high position), where
    d(p) = FAST_MIN + p (SLOW_MAX - FAST_MIN) of the original arc (for "scale" classes the August end is
    august_factor x d(tonight's high position)). Spec.Adm at corner c then admits
    [(1 - kappa) lerp(lo, hi, c) / g, (1 + kappa) lerp(lo, hi, c) g]: c in [0, 1] walks the die's operating point from
    tonight's to August's (one c for the die, as the 128 rings moved by one factor), kappa is the within-die scatter.
  * every other arc (MUXF8, FF, DSP48, RAMB18, const): fmin = smin = FAST_MIN, fmax = smax = SLOW_MAX: the whole band
    at every corner (nothing measured there).
The output is a valid Spec net (fmin <= fmax, smin <= smax, fmin <= smin, fmax <= smax). Every Lean lemma that is
generic in the net's arcs (B's SettleAll / ChainHold / SteerSettle, used by steersafe.py / outsafe.py) then speaks
about the measured band: H_BAND(g, kappa) := the die's delays are admissible for the PINNED arcs at some c in [0, 1].
Prints a per-class count. Rounding: each end's point d is widened to [floor(d), ceil(d)] (integer ps), so the pinned
window contains the real one at every corner."""
import json, math, re, sys
net, band, out = sys.argv[1:4]
N = json.load(open(net)); B = json.load(open(band)); F = B["august_factor"]
def cls(g):
    for k, c in B["classes"].items():
        if g["kind"] in c["kinds"] and ("name_re" not in c or re.search(c["name_re"], g["name"])): return k
    return None
cnt = {}
for g in N["gates"]:
    k = cls(g); cnt[k or "full band"] = cnt.get(k or "full band", 0) + 1
    new = []
    for e in g["arcs"]:
        fmin, smax = e["fmin"], e["smax"]
        if k is None:
            new.append({"fmin": fmin, "fmax": smax, "smin": fmin, "smax": smax}); continue
        c = B["classes"][k]; d = lambda p: fmin + p * (smax - fmin)
        if c.get("mode") == "range":   # the class anywhere in [lo, hi] at EVERY corner, independent of the others' c
            lo, hi = c["range"]
            f0, f1 = math.floor(d(lo)), math.ceil(d(hi))
            new.append({"fmin": f0, "fmax": f1, "smin": f0, "smax": f1}); continue
        lo = d(c["tonight"][0])
        hi = F * d(c["tonight"][1]) if c["august"] == "scale" else d(c["august"][1])
        if c.get("also_scale"): hi = max(hi, F * d(c["tonight"][1]))   # band_1129b: both August models (audit T191)
        # each end is the window [floor, ceil] of its real point (audit T191, 2026-11-29: before 07:10 UTC both c = 0
        # bounds were floor and both c = 1 bounds ceil, so max delays at c = 0 were rounded DOWN, < 1 ps per arc)
        f0, f1, s0, s1 = math.floor(lo), math.ceil(lo), math.floor(hi), math.ceil(hi)
        s0, s1 = max(s0, f0), max(s1, f1)
        new.append({"fmin": f0, "fmax": f1, "smin": s0, "smax": s1})
    g["arcs"] = new
N.setdefault("fidelity", []).append("pin_band.py: arcs pinned to %s" % B["name"]) if isinstance(N.get("fidelity"), list) else None
json.dump(N, open(out, "w"))
print("pinned:", ", ".join("%s %d" % kv for kv in sorted(cnt.items())))
