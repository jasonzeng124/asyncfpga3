#!/bin/bash
# after val_scan2.sh: regenerate the VAL section of out/rtl_rescan.txt and the VAL sentence of README row 3
A=/tmp/bot/t272/a4; V=$A/rtl/val
python3 -I - <<'PY' > $A/work/val_cmp.txt
scan = {}
for l in open("/tmp/bot/t272/a4/rs/research/data/dynbuf/rtl_scan.tsv"):
    if l.startswith("#"): continue
    x = l.rstrip("\n").split("\t")
    if x[3] == "VAL": scan[(x[0], x[2])] = x
V = "/tmp/bot/t272/a4/rtl/val/"
r0 = {}
for f in ("res0_part1.tsv", "r0_a.tsv", "r0_b.tsv", "r0_c.tsv"):
    for l in open(V + f):
        x = l.rstrip("\n").split("\t"); r0[(x[0], x[1])] = x
r1 = {}
for f in ("res1_early.tsv", "res1.tsv"):
    try:
        for l in open(V + f):
            x = l.rstrip("\n").split("\t"); r1[(x[0], x[1])] = x
    except FileNotFoundError: pass
agree = dis = nd = npb = 0
for k, x in r0.items():
    mine = "default" if "VERDICT PASS" in x[4] else ("portb" if k in r1 and "VERDICT PASS" in r1[k][4] else "refuse")
    nd += mine == "default"; npb += mine == "portb"
    if mine == scan[k][8]: agree += 1
    else: dis += 1; print("DISAGREE", k, mine, scan[k][8])
print("VAL %d of %d re-scanned, %d agree, %d disagree (%d default PASS, %d default COLLISION -> port B PASS)" % (len(r0), len(scan), agree, dis, nd, npb))
PY
L=$(tail -1 $A/work/val_cmp.txt)
{ sed '/^## VAL rows/,$d' $A/out/rtl_rescan.txt; echo "## VAL rows (st/tree = filed tree copy; dynsta_route.sh's VAL block; scripts/val_scan.sh, val_scan2.sh, val_pb_early.sh), default wrapper:"; cat $V/res0_part1.tsv $V/r0_a.tsv $V/r0_b.tsv $V/r0_c.tsv; echo "## VAL port B on the default failures (val_pb_early.sh):"; cat $V/res1_early.tsv; echo "## VAL port B, final pass (val_scan2.sh):"; cat $V/res1.tsv; echo "## VAL comparison with rtl_scan.tsv: $L"; { grep DISAGREE $A/work/val_cmp.txt || true; }; } > $A/out/rtl_rescan.tmp && mv $A/out/rtl_rescan.tmp $A/out/rtl_rescan.txt
python3 -I - "$L" <<'PY'
import re, sys
p = "/tmp/bot/t272/a4/out/README.md"; s = open(p).read()
s = re.sub(r"VAL rows \(151; my scratch copy of the filed tree, with dynsta_route\.sh's VAL block\): [^|]*?(as the scan says|test_memory_18 x13)\.",
           "VAL rows (151; my scratch copy of the filed tree, with dynsta_route.sh's VAL block): " + sys.argv[1] + "; the port-B rows are test_memory_10 x20 and test_memory_18 x13.", s)
if "142 of 151" not in sys.argv[1] and "151 of 151" in sys.argv[1]:
    s = re.sub(r"Status: FINAL \(12-23\), except[^\n]*", "Status: FINAL (12-23). All re-scans complete.", s)
open(p, "w").write(s)
PY
echo "$L"
