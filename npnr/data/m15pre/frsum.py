#!/usr/bin/env python3
# frsum.py CXDIR REFDIR -- m15pre check 1 (F' and elem_arc on): from cmp15.sh's kept base-run rows (CXDIR/{p1,full}_C.base.tsv,
# rulec_size --so-dump base.tsv: key rule status a b credit how) per corner: rule F' rows of the full run (count, min margin
# b, rows below 0, F'? / F'-unmeasured gaps in the full run's verdict.tsv), and rule F rows that elem_arc moves (full
# against p1 = --no-fprime --no-elem-arc: rows moved, the moves' range, sign changes, any upward move); and the
# verdict / sizes / negative_sized of full against p1 (F' gates only, so a difference beyond the F' rows is reported).
import sys, os
cx, ref = sys.argv[1], sys.argv[2]
def rows(p):
    d = {}
    if not os.path.exists(p): return None
    for ln in open(p):
        if ln.startswith("#") or ln.startswith("key\t"): continue
        w = ln.rstrip("\n").split("\t")
        if len(w) < 5: continue
        d[w[0]] = (w[1], w[2], float(w[4]) if w[4] not in ("", "None", "nan") else None)
    return d
for c in ("slow", "fast"):
    p1, fu = rows(f"{cx}/p1_{c}.base.tsv"), rows(f"{cx}/full_{c}.base.tsv")
    if p1 is None or fu is None:
        print(f"{c}: base rows missing"); continue
    fp = {k: v for k, v in fu.items() if v[0] == "F'"}
    fpb = [v[2] for v in fp.values() if v[2] is not None]
    gaps = [k for k, v in fu.items() if k.startswith("F'?") or v[0] == "F'?"]
    vd = f"{cx}/full_{c}/verdict.tsv"
    vgap = sum(1 for ln in open(vd) if "F'-unmeasured" in ln) if os.path.exists(vd) else -1
    vfp = sum(1 for ln in open(vd) if "\tF'\t" in ln) if os.path.exists(vd) else -1
    f1 = {k: v for k, v in p1.items() if v[0] == "F"}
    f2 = {k: v for k, v in fu.items() if v[0] == "F"}
    common = [k for k in f1 if k in f2 and f1[k][2] is not None and f2[k][2] is not None]
    mv = [(k, f2[k][2] - f1[k][2]) for k in common if abs(f2[k][2] - f1[k][2]) > 1e-9]
    up = [m for m in mv if m[1] > 0]
    sign = [k for k in common if (f1[k][2] < 0) != (f2[k][2] < 0)]
    only = len(set(f1) ^ set(f2))
    print(f"{c}: F' rows {len(fp)} (min {min(fpb) if fpb else 'NA'}, below 0: {sum(1 for b in fpb if b < 0)}), F' gaps in rows {len(gaps)}, "
          f"verdict F'-unmeasured {vgap}, verdict F' gating lines {vfp}; F rows {len(f1)}: elem_arc moves {len(mv)}"
          + (f" (range {min(m[1] for m in mv):.0f} .. {max(m[1] for m in mv):.0f} ps)" if mv else "")
          + f", upward {len(up)}, sign changes {len(sign)}, rows in one run only {only}")
    for f in ("verdict.tsv", "sizes.vh", "negative_sized.tsv"):
        a, b = f"{cx}/p1_{c}/{f}", f"{cx}/full_{c}/{f}"
        if not (os.path.exists(a) and os.path.exists(b)): continue
        la = [l for l in open(a) if not l.startswith("#")]; lb = [l for l in open(b) if not l.startswith("#")]
        if f == "sizes.vh":
            la = [l for l in la if "define" in l]; lb = [l for l in lb if "define" in l]
        nb = [l for l in lb if "\tF'\t" not in l and not l.startswith("F' ")]
        print(f"   {c} {f} full vs p1: {'SAME' if la == lb else ('SAME but the F rows' if la == nb else 'DIFFER (%d vs %d lines)' % (len(la), len(lb)))}")
