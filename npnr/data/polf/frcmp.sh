#!/usr/bin/env bash
# frcmp.sh ID... -- rule F' (npnr-polf's Ctx::rule_fprime, PROVISIONAL) against research's own diagnostic of the same
# premise, research/data/signoff/polf/tools/frdiag.py (P3: "the mirror of rule F", sign-off twin, guard 0; run at the
# polf tree runs/polf/res, which has shortest_to_pol), per FASTRISE line of the reference route runs/polf/ref/ID at both
# corners.  C++: rulec_size --signoff C --base-only --no-elem-arc (frdiag's walk has no elem_arc) and the base run's F'
# rows (so-dump base.tsv, margin b); then the full run's F' gaps / vacuous lines from cmppolf.sh's full run if present.
# Out runs/polf/fr/ID_C.{fr.tsv,cpp.tsv,cmp.txt}; summary lines in runs/polf/fr.log.  CPUs 6-7, nice 10.
set -u
N=$HOME/dev2/proj/afpga-npnr; O=$N/runs/polf/fr; S=$N/scratch/polf; B=$N/runs/polf/npnr/xilinx/rulec/rulec_size
mkdir -p $O
. ~/.venvs/afpga/bin/activate
export PYTHONDONTWRITEBYTECODE=1
for id in "$@"; do
  R=$N/runs/polf/ref/$id
  for c in slow fast; do
    W=$O/wd_${id}_$c; rm -rf $W; mkdir -p $W
    nice -n 10 taskset -c 6,7 python3 $S/tools/frdiag.py $N/runs/polf/res $R/route/pnr/soak_xray.sdf $R/route/pnr/soak_routed.json $c $W \
      > $O/${id}_$c.fr.tsv 2> $O/${id}_$c.fr.err
    D=$O/cpp_${id}_$c; rm -rf $D; mkdir -p $D
    nice -n 10 taskset -c 6,7 $B --signoff $c --xray $R/route/pnr/soak_xray.sdf --json $R/route/pnr/soak_routed.json \
      --sizes $R/route/pnr/sizes.vh --out $D/out --netsplit $R/rule_$c/netsplit.json --so-dump $D/dump --py-round \
      --line-order cpython --set-order cpython --route $R/route --prefix bridge_i.udut. --pad-stall 10 --base-only \
      --no-elem-arc > $D/log 2>&1
    grep "^F' " $D/dump/base.tsv | awk -F'\t' '{sub(/^F. /,"",$1); print $1"\t"$5}' | sort > $O/${id}_$c.cpp.tsv
    python3 - "$O/${id}_$c.fr.tsv" "$O/${id}_$c.cpp.tsv" > $O/${id}_$c.cmp.txt <<'PY'
import sys
fr = {}; na = {}
for ln in open(sys.argv[1]):
    if ln.startswith("#"): continue
    w = ln.rstrip("\n").split("\t")
    if len(w) < 9: na[w[1]] = w[3] if len(w) > 3 else "?"; continue
    fr[w[1]] = (w[7], w[8])          # margin_pol, margin_blind
cp = dict(l.rstrip("\n").split("\t") for l in open(sys.argv[2]))
eq = [b for b in fr if b in cp and fr[b][0] != "NA" and int(float(cp[b])) == int(fr[b][0])]
ne = [b for b in fr if b in cp and fr[b][0] != "NA" and int(float(cp[b])) != int(fr[b][0])]
fr_na_walk = [b for b in fr if fr[b][0] == "NA"]
only_fr = [b for b in fr if b not in cp and fr[b][0] != "NA"]
only_cp = [b for b in cp if b not in fr]
mins = [int(float(v)) for v in cp.values()]
print("frdiag lines %d (margin %d, walk NA %d, other NA %d); C++ F' rows %d" % (len(fr) + len(na), len(fr) - len(fr_na_walk), len(fr_na_walk), len(na), len(cp)))
print("equal %d, differ %d, frdiag-only %d, C++-only %d; C++ min margin %s; frdiag pol < blind on %d lines" % (
    len(eq), len(ne), len(only_fr), len(only_cp), min(mins) if mins else "n/a",
    sum(1 for b in fr if fr[b][0] != "NA" and fr[b][1] != "NA" and int(fr[b][0]) != int(fr[b][1]))))
for b in ne[:5]: print("  DIFF", b, "frdiag", fr[b][0], "c++", cp[b])
for b in only_fr[:3]: print("  FRDIAG ONLY", b, fr[b])
for b in only_cp[:3]: print("  C++ ONLY", b, cp[b])
for b in list(na)[:3] + fr_na_walk[:3]: print("  NA", b, na.get(b, "walk NA"), "C++:", cp.get(b, "no row"))
PY
    echo "$(date -u +%T) $id $c: $(tr '\n' ' ' < $O/${id}_$c.cmp.txt | cut -c1-400)" >> $N/runs/polf/fr.log
    rm -rf $W $D/out/signoff_m*.sdf
  done
done
