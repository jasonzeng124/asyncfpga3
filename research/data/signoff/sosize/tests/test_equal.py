#!/usr/bin/env python3
"""test_equal.py VERDICT_TSV SIZER_DIR -- is the sizer's target the verdict? VERDICT_TSV: research/tools/signoff_audit.py's
<corner>.tsv of a route; SIZER_DIR: one corner's rule run on the same route (corner_audit / signoff_size --out DIR:
negative_sized.tsv, and signoff_rows.tsv when the sizer wrote one). PASS iff (1) the gating rows below 0 under the
verdict's variant (b) are exactly the sizer's rows below slack (key and margin; the sizer's own extra gate rows X / G /
U / Q / R!, which the verdict has no column for, are listed, not compared) and (2) with signoff_rows.tsv, every gating
row's margin is the verdict's (b). Prints one line per difference and a verdict line; exit 0 PASS, 1 FAIL."""
import pathlib, sys

vt, sd = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2])
hdr, *rows = [l.rstrip("\n").split("\t") for l in open(vt)]
ix = {h: i for i, h in enumerate(hdr)}
gate = {r[0]: int(r[ix["b_crpr"]]) for r in rows if r[ix["status"]] == "gate" and r[ix["b_crpr"]] not in ("None", "")}
vneg = {k: v for k, v in gate.items() if v < 0}
sneg, extra = {}, []
for l in list(open(sd / "negative_sized.tsv"))[1:]:
    f = l.rstrip("\n").split("\t")
    if len(f) < 3:
        continue
    if f[0] in ("X", "G", "U", "Q", "R!"):
        extra.append(f[0] + " " + f[2][:100])
    else:
        sneg[f[2]] = int(f[1])
bad = []
for k in sorted(set(vneg) | set(sneg)):
    if vneg.get(k) != sneg.get(k):
        bad.append("below-0 DIFFERS %-60s verdict %s sizer %s" % (k[:60], vneg.get(k), sneg.get(k)))
nall = 0
rp = sd / "signoff_rows.tsv"
if rp.exists():
    srow = {}
    for l in list(open(rp))[1:]:
        f = l.rstrip("\n").split("\t")
        srow[f[0]] = int(f[3])
    for k, v in gate.items():
        nall += 1
        if srow.get(k) != v:
            bad.append("row DIFFERS %-60s verdict %s sizer %s" % (k[:60], v, srow.get(k)))
for b in bad[:40]:
    print("  " + b)
for e in extra:
    print("  sizer-only gate row (not compared): " + e)
print("test_equal %s vs %s: %s -- verdict (b) below 0: %d, sizer below slack: %d, gating rows compared: %d, differ: %d"
      % (vt, sd, "PASS" if not bad else "FAIL", len(vneg), len(sneg), nall, len(bad)))
sys.exit(0 if not bad else 1)
