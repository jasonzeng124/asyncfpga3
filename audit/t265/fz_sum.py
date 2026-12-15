#!/usr/bin/env python3
"""T265: the fuzz / hand fixtures (T262's, rebuilt): flow pair old (+ knobs) vs new per fixture (dut, auto, status, fb;
a refusal's log differs only in traceback paths); on the fallback forms also new vs v28 (old, no knob) and each
base-fusion mutant vs new.  usage: fz_sum.py res_fz.txt"""
import collections, sys
R = collections.defaultdict(dict)
for line in open(sys.argv[1]):
    p = [x.strip() for x in line.split(" | ")]
    if len(p) < 6:
        continue
    n, c, s = p[0].split("|"); R[n][c + "|" + s] = p[1:]
cnt = collections.Counter(); diffs = []
for n, d in sorted(R.items()):
    o, w = d.get("flow|old"), d.get("flow|new")
    if not o or not w:
        cnt["pair incomplete"] += 1; continue
    st = w[0].split()[0]
    cnt[f"pair {'same' if o[:4] == w[:4] else 'DIFF'} (new {st}, fb {w[1].split()[1]})"] += 1
    if o[:4] != w[:4]:
        diffs.append(f"{n}: {o[:4]} vs {w[:4]}")
    if "v28|old" in d:
        v = d["v28|old"]
        cnt[f"fallback-list form: new fb {w[1].split()[1]}, v28 dut {'=' if v[2] == w[2] else '!='} new, status {v[0].split()[0]}/{st}"] += 1
        for m in ("m9_base_max64", "m10_base_trip", "m11_base_sib", "m12_base_cast", "m14_base_ring"):
            x = d.get(m + "|mut")
            if x and st == "ok" and w[1] == "fb 1":
                cnt[f"  {m} on a fallback form: netlist {'differs' if x[2] != w[2] or x[0] != w[0] else 'same'}"] += 1
print("fixtures:", len(R))
for k, v in sorted(cnt.items()):
    print(f"  {k}: {v}")
print("DIFF:"); [print(" ", x) for x in diffs]
