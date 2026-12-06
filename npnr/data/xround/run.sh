#!/bin/bash
# run.sh: cross-round reuse measurement. For nest3 s1's x34 baseline rounds 3/4 and 6/7: xray_delay again (size_step
# deleted xray.sdf), then corner_audit (wt/xr1 = r6x + XR instrumentation) at band 0.31 with CA_XR_DUMP, each pair with the
# same delta pins (sources of the arcs that differ between the pair's arcs.tsv). Outputs compared with the sizer's own.
P=$HOME/dev2/proj/afpga-npnr; S=$P/scratch/tl/k/nest3_s1/tlb/sizer; X=$P/scratch/xr/n3; T=$P/wt/xr1; tc=$P/tc/x34
. ~/.venvs/afpga/bin/activate; export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7
mkdir -p $X
python3 - $S $X <<'PY'
import sys
S, X = sys.argv[1], sys.argv[2]
def load(p):
    d = {}
    for ln in open(p):
        f = ln.rstrip("\n").split("\t")
        if f[0] in ("IC", "IO"): d[(f[0], f[1], f[2])] = tuple(f[3:])
    return d
for a, b in ((3, 4), (6, 7)):
    A, B = load("%s/r%d/arcs.tsv" % (S, a)), load("%s/r%d/arcs.tsv" % (S, b))
    ks = {k for k in set(A) | set(B) if A.get(k) != B.get(k)}
    pins = sorted({k[1] for k in ks})
    open("%s/delta_%d_%d.txt" % (X, a, b), "w").write("\n".join(pins) + "\n")
    print("delta r%d->r%d: %d arcs, %d source pins" % (a, b, len(ks), len(pins)))
PY
one() {   # round, delta file
  r=$1; D=$X/r$r; mkdir -p $D/ca/seed1/pnr
  PYTHONPATH=$tc/openxc7-src/prjxray nice -n 10 python3 $T/cells/gls/fid/xray_delay.py --routed $S/r$r/routed.json \
    --sdf $S/r$r/nextpnr.sdf --out $D/xray.sdf --arcs $D/arcs.tsv > $D/xray.log 2>&1 || { echo "xray r$r FAILED"; return; }
  ln -sf $D/xray.sdf $D/ca/seed1/pnr/soak_xray.sdf; ln -sf $S/r$r/routed.json $D/ca/seed1/pnr/soak_routed.json
  cp $S/r$r/sizes.vh $D/ca/seed1/pnr/sizes.vh
  cmp -s $D/arcs.tsv $S/r$r/arcs.tsv && echo "r$r arcs SAME" || echo "r$r arcs DIFF"
  CA_XR_DUMP=$D/xr CA_XR_DELTA=$2 BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 \
  BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 \
  CA_PAD_STALL_PS=10 CA_JOBS=1 /usr/bin/time -f "r$r %e %U %S" -o $D/time nice -n 10 \
    python3 $T/research/tools/corner_audit.py $D/ca/seed1 --prefix bridge_i.udut. --band 0.31 \
      --inst-rx '\.chain\.g\[\d+\]\.u$:0.20' --guard-lo 0.90 --guard-hi 1.10 --out $D/ca/rule_0.31 > $D/ca_0.31.txt 2>&1
  for f in verify.txt report.txt lines.tsv sizes.vh negative_sized.tsv; do
    cmp -s <(sed "s#$D#OUT#g" $D/ca/rule_0.31/$f) <(sed "s#$S/r$r#OUT#g" $S/r$r/ca/rule_0.31/$f) && echo "r$r $f SAME" || echo "r$r $f DIFF"; done
  echo "r$r done $(cat $D/time)"
}
one 3 $X/delta_3_4.txt > $X/r3.out 2>&1 & one 4 $X/delta_3_4.txt > $X/r4.out 2>&1 &
one 6 $X/delta_6_7.txt > $X/r6.out 2>&1 & one 7 $X/delta_6_7.txt > $X/r7.out 2>&1 &
wait; cat $X/r?.out; echo "ALL DONE $(date -u)"
