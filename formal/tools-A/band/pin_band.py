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
Prints a per-class count. Rounding: lo down, hi up (integer ps), so the pinned window contains the real one."""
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
        lo = math.floor(d(c["tonight"][0]))
        hi = math.ceil(F * d(c["tonight"][1])) if c["august"] == "scale" else math.ceil(d(c["august"][1]))
        hi = max(hi, lo)
        new.append({"fmin": lo, "fmax": lo, "smin": hi, "smax": hi})
    g["arcs"] = new
N.setdefault("fidelity", []).append("pin_band.py: arcs pinned to %s" % B["name"]) if isinstance(N.get("fidelity"), list) else None
json.dump(N, open(out, "w"))
print("pinned:", ", ".join("%s %d" % kv for kv in sorted(cnt.items())))
