#!/bin/bash
# neg_ours.sh KIND BASE -- a negative control on one of OUR routes (split netlist), BASE = an ours_gate.sh draw dir.
# The edit targets the first gate-level SLICE_LUTX of netlist_split.v with a TA1O6 parameter (a cell both gates see).
#   s_missing_instance: annot.sdf, that cell's INSTANCE -> c_999999
#   s_missing_port:     annot.sdf, that cell's (IOPATH A1 O6 -> (IOPATH A9 O6
#   s_value:            netlist_split.v, that cell's TA1O6 + 1 ps
#   s_ic_rewire:        netlist_split.v, that cell's .A1(wK) -> the ICBUF's input net (zero wire delay, gsplit-bug shape)
# iverilog's split gate = bench_gate.sh's pre-patch GATE_ANNOTATE: gsplit of netlist.v (unchanged by every edit here, so
# the base's netlist_split_annot.v is reused), gsplit_sdf cut of annot.sdf, iverilog tb_gate + vvp.
set -uo pipefail
K=$1; B=$2
SH=/orcd/scratch/orcd/012/zjason/afpga/shared; WT=$SH/helpers/gen_annot/wt; G=$WT/cells/gls
export TMPDIR=/tmp/bot/tmp/gen_annot
N=/tmp/bot/tmp/gen_annot/negs/$(basename $(dirname $(dirname $B)))/$K; rm -rf $N; mkdir -p $N; cd $N
for f in routed.sdf routed.json names.map netlist.v netlist_split_annot.v netlist_split.v.class.tsv ps_vec.hex; do ln -s $B/$f .; done
cp $B/annot.sdf $B/netlist_split.v .
ls $B/runt_mon.v $B/mon_gen.v $B/bundle_mon.v 2>/dev/null | xargs -r -I{} ln -s {} .
python3 - "$K" > edit.txt <<'PY'
import re, sys
k = sys.argv[1]
ns = open('netlist_split.v').read()
m = re.search(r"(?m)^  SLICE_LUTX #\((.*?)\) (c_\d+) \((.*)\);$", ns)
while not re.search(r"\.TA1O6\(\d+\)", m.group(1)):
    m = re.compile(r"(?m)^  SLICE_LUTX #\((.*?)\) (c_\d+) \((.*)\);$").search(ns, m.end())
c = m.group(2); line = m.group(0)
if k in ("s_missing_instance", "s_missing_port"):
    a = open('annot.sdf').read()
    i = a.index("(INSTANCE %s)" % c)
    if k == "s_missing_instance":
        a = a[:i] + "(INSTANCE c_999999)" + a[i + len("(INSTANCE %s)" % c):]
    else:
        j = a.index("(IOPATH A1 O6", i); a = a[:j] + "(IOPATH A9 O6" + a[j + len("(IOPATH A1 O6"):]
    open('annot.sdf', 'w').write(a); print("%s: annot.sdf %s" % (k, c))
elif k == "s_value":
    v = int(re.search(r"\.TA1O6\((\d+)\)", line).group(1))
    nl = line.replace(".TA1O6(%d)" % v, ".TA1O6(%d)" % (v + 1)); print("s_value: netlist_split.v %s TA1O6 %d -> %d" % (c, v, v + 1))
    open('netlist_split.v', 'w').write(ns.replace(line, nl))
elif k == "s_ic_rewire":
    w = re.search(r"\.A1\((w\d+)\)", line).group(1)
    src = re.search(r"\.I\((\w+)\), \.O\(%s\)\);" % w, ns).group(1)
    nl = line.replace(".A1(%s)" % w, ".A1(%s)" % src); print("s_ic_rewire: netlist_split.v %s .A1(%s) -> .A1(%s)" % (c, w, src))
    open('netlist_split.v', 'w').write(ns.replace(line, nl))
PY
python3 $G/ps/gsplit_sdf.py annot.sdf netlist_split_annot.v annot_split.sdf > gsplit_sdf.log
mkdir ivl; cp annot_split.sdf ivl/annot.sdf
( cd ivl && iverilog -gspecify -I. -o gate.vvp $G/tb_gate.v ../netlist_split_annot.v $G/prims.v $G/ps/ps7_bench.v > gate_build.log 2>&1
  vvp gate.vvp > ../annotate_ivl.log 2>&1; echo "vvp rc=$?" >> ../annotate_ivl.log; rm -f gate.vvp )
nw=$(grep -ciE 'SDF (WARNING|ERROR)' annotate_ivl.log); dn=$(grep -c ANNOTATE_DONE annotate_ivl.log)
IV=PASS; { [ "$dn" = 0 ] || [ "$nw" != 0 ]; } && IV=FAIL
python3 $WT/research/data/speed/gen/annot_gate.py . netlist_split.v netlist_split.v.class.tsv > annotate.log 2>&1; grc=$?
gw=$(grep -ciE 'SDF (WARNING|ERROR)' annotate.log); gd=$(grep -c ANNOTATE_DONE annotate.log)
GV=PASS; { [ "$gd" = 0 ] || [ "$gw" != 0 ]; } && GV=FAIL
{ echo "== $K ($(basename $(dirname $(dirname $B))))"; cat edit.txt
  echo "iverilog split gate (pre-patch GATE_ANNOTATE): $IV  ANNOTATE_DONE=$dn SDF warn/err lines=$nw  $(cat gsplit_sdf.log)  $(grep -iE 'SDF (WARNING|ERROR)|^WARNING' annotate_ivl.log | head -2 | sed 's#/orcd[^ ]*/##' | cut -c1-200 | tr '\n' '|') $(grep 'vvp rc' annotate_ivl.log)"
  echo "generator gate:  $GV  ANNOTATE_DONE=$gd SDF warn lines=$gw rc=$grc  $(grep '^SDF WARNING' annotate.log | head -3 | cut -c1-220 | tr '\n' '|')"
  echo "                 $(grep '^GENANNOT [DR]' annotate.log | cut -c1-400)"; } > summary.txt
cat summary.txt
