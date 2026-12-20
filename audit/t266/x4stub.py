#!/usr/bin/env python3
"""T266: suite_x4.sh (the script under test, path SCR) on stubs, EXHAUSTIVE over the outcomes of each run, against the
audit's own reading of its documented rule.  The stub suite_one.sh writes the result line the case asks for (or none:
a run that died), records which fixture it ran on, and may leave a STALE result.txt behind from an earlier task.
Kernel kb has both other forms (x4 then p8), kp / kk one each.  Per case the audit checks:
  R1 the shipped form = sequential rule: start with the default route; each other form, in order x4, p8, replaces the
     route shipping so far iff it PASSES, its lat_call_sum_ns is strictly smaller (both numbers), and it is rule-clean
     wherever the route shipping so far is; and the shipped line is that run's own line (its sdf, fx=);
  R2 global: the shipped route is the fastest PASS among the default and the tried forms that pass the clean gate
     against the DEFAULT (reported where it differs from R1, not a failure of the documented rule);
  R3 every form not shipped is named in a note; the default's line is in result_x2.txt;
  R4 build/frontend/K holds the default fixture afterwards;
  R5 each form ran on its own fixture;
  R6 a run that wrote no line is never shipped, even if an earlier task left a result.txt in its directory (STALE).
usage: x4stub.py SCR  -> counts, every failing case"""
import itertools, os, subprocess, sys, tempfile, shutil
SCR = os.path.abspath(sys.argv[1])
T = tempfile.mkdtemp()
os.makedirs(f"{T}/research/tools/suite"); os.makedirs(f"{T}/research/tools/unroll")
for k in ("kk", "kp", "kb"):
    os.makedirs(f"{T}/build/frontend/{k}/comp"); open(f"{T}/build/frontend/{k}/comp/handshake_transformed.mlir", "w").write("x2fix\n")
for k, tags in (("kk", ["u4"]), ("kp", ["p8"]), ("kb", ["u4", "p8"])):
    for t in tags:
        os.makedirs(f"{T}/cloud/fixtures/frontend_{t}/{k}/comp")
        open(f"{T}/cloud/fixtures/frontend_{t}/{k}/comp/handshake_transformed.mlir", "w").write(f"{t}fix\n")
STUB = r'''#!/bin/bash
K=$1; S=$2; tag=${SUITE_TAG:-x2}; d=$RUNS/suite/${K}_$S${SUITE_TAG:+_$SUITE_TAG}; mkdir -p $d $RUNS/auto/su_${K}_$S
fx=$(cat $(dirname $0)/../../../build/frontend/$K/comp/handshake_transformed.mlir)
echo "$tag $fx" >> $RUNS/ran.txt
eval "st=\${ST_$tag}; l=\${L_$tag}; r=\${R_$tag}; rw=\${RW_$tag:-none(x)}"
[ "$st" = DIED ] && exit 1
# STALE: this run dies too, but an earlier task left a PASSING, fast result.txt in its directory
[ "$st" = STALE ] && { echo "$K $S status=PASS it=1 rule=clean rw=none(x) sdf=sdf_STALE lat_call_sum_ns=1 fx=stale" > $d/result.txt; exit 1; }
echo "$K $S status=$st it=1 rule=$r rw=$rw sdf=sdf_$tag lat_call_sum_ns=$l fx=$fx" > $d/result.txt
echo cyc > $RUNS/auto/su_${K}_$S/cyc_1.txt
'''
open(f"{T}/research/tools/suite/suite_one.sh", "w").write(STUB); os.chmod(f"{T}/research/tools/suite/suite_one.sh", 0o755)
open(f"{T}/research/tools/unroll/oshare.py", "w").write('print("oshare=0.5 P=1")\n')
shutil.copy(SCR, f"{T}/research/tools/suite/suite_x4.sh")
ST = ["PASS", "FAIL", "BUILD-FAILED", "DIED", "STALE"]; LAT = ["60", "80", "100", "120", "NA"]; RULE = ["clean", "E"]
def fl(x):
    try: return float(x)
    except ValueError: return None
def expect(K, c):
    forms = {"kk": ["x4"], "kp": ["p8"], "kb": ["x4", "p8"]}[K]
    if c["ST_x2"] != "PASS" or not c.get("RW_x2", "none").startswith("none"):
        return "x2", None
    best = "x2"; g = "x2"
    for f in forms:
        if c[f"ST_{f}"] != "PASS":
            continue
        if c[f"R_{best}"] == "clean" and c[f"R_{f}"] != "clean":
            pass
        else:
            a, b = fl(c[f"L_{f}"]), fl(c[f"L_{best}"])
            if a is not None and b is not None and a < b:
                best = f
    cand = ["x2"] + [f for f in forms if c[f"ST_{f}"] == "PASS" and not (c["R_x2"] == "clean" and c[f"R_{f}"] != "clean")
                     and fl(c[f"L_{f}"]) is not None]
    if fl(c["L_x2"]) is not None:
        g = min(cand, key=lambda f: (fl(c[f"L_{f}"]), cand.index(f)))
    return best, g
tagof = {"x4": "u4", "p8": "p8", "x2": "x2"}
fails = []; n = 0; r2 = []
for K in ("kp", "kk", "kb"):
    forms = {"kk": ["x4"], "kp": ["p8"], "kb": ["x4", "p8"]}[K]
    dims = [("ST_x2", ["PASS", "FAIL"]), ("L_x2", ["100", "NA"]), ("R_x2", RULE)]
    for f in forms:
        dims += [(f"ST_{f}", ST), (f"L_{f}", LAT), (f"R_{f}", RULE)]
    for vals in itertools.product(*[v for _, v in dims]):
        c = dict(zip([k for k, _ in dims], vals))
        if c["ST_x2"] == "FAIL" and any(c[f"ST_{f}"] != "PASS" or c[f"L_{f}"] != "80" for f in forms):
            continue   # x2 FAIL: the others are never tried; one case is enough
        n += 1
        shutil.rmtree(f"{T}/runs", ignore_errors=True); os.makedirs(f"{T}/runs")
        env = {"PATH": os.environ["PATH"], "RUNS": f"{T}/runs"}
        for k2, v in c.items():
            env[k2.replace("_x4", "_u4")] = v
        out = subprocess.run(["bash", f"{T}/research/tools/suite/suite_x4.sh", K, "1", "4", "4"], env=env, capture_output=True,
                             text=True).stdout.strip()
        best, g = expect(K, c)
        why = []
        if f" form={best} " not in out + " ":
            why.append(f"R1 want form={best}")
        if best != "x2" and f"sdf=sdf_{tagof[best]}" not in out.split(" form=")[0]:
            why.append("R1 shipped line is not its run's")
        if g is not None and g != best:
            r2.append(f"{K} {c} -> R1 {best}, global {g}: {out}")
        if c["ST_x2"] == "PASS" and c.get("RW_x2", "none").startswith("none"):
            for f in forms:
                if f != best and f" {f}=" not in out:
                    why.append(f"R3 {f} not noted")
        x2l = open(f"{T}/runs/suite/{K}_1/result_x2.txt").read() if os.path.exists(f"{T}/runs/suite/{K}_1/result_x2.txt") else ""
        if "sdf=sdf_x2" not in x2l:
            why.append("R3 result_x2.txt")
        if open(f"{T}/build/frontend/{K}/comp/handshake_transformed.mlir").read() != "x2fix\n":
            why.append("R4 fixture not restored")
        for line in open(f"{T}/runs/ran.txt"):
            t, fx = line.split()
            if fx != f"{t}fix":
                why.append(f"R5 {t} ran on {fx}")
        if "sdf_STALE" in out:
            why.append("R6 shipped a STALE result.txt left by an earlier task")
        if why:
            fails.append(f"{K} {c}: {why} :: {out}")
print(f"cases {n}, failing {len(fails)}, R1 != global {len(r2)}")
for x in fails[:40]: print("FAIL", x)
for x in r2[:12]: print("R2", x)
shutil.rmtree(T)
