#!/bin/bash
# assemble_smax.sh [OURS_OUT DYN_OUT] -- the headline's SLOW_MAX column (PROGRAM 2026-12-03 20:30): ours = smax_ours tasks
# 1-148, Dynamatic = smax_dyn tasks 1-146 (both at prjxray SLOW_MAX for every arc, the same checkout's GLS; the meas-band
# controls, smax_ours 149 / smax_dyn 147, are printed apart and kept out of the column). Reads the farm's out dirs
# (default $SHARED/../req/NAME/out/T/result.txt; tasks still running are MISSING). Writes research/data/headline38/
# {ours_smax,dyn_smax}.tsv, table_smax.txt, and per kernel the SLOW_MAX ratio beside v25's measured-band ratio (table_v25s.txt:
# v25 with share_test_2's Dynamatic edge). Adds the local rows of research/data/headline38/smax/local.
set -uo pipefail
cd "$(dirname "$0")/../../.."; H=research/data/headline38
OO=${1:-$SHARED/../req/smax_ours/out}; DO=${2:-$SHARED/../req/smax_dyn/out}
# The farm removes a collected request's out dir (smax_dyn's was gone by 2026-12-10 17:55 UTC; read then, it gave 5 of 150
# Dynamatic rows and no warning). Then read the result.txt files the farm pushed to claude/cluster (results/NAME/T/).
fromgit() { local d; d=$(mktemp -d); git fetch -q origin claude/cluster 2>/dev/null
  for t in $(git ls-tree --name-only origin/claude/cluster "results/$1/" | xargs -n1 basename); do
    mkdir -p "$d/$t"; git show "origin/claude/cluster:results/$1/$t/result.txt" > "$d/$t/result.txt" 2>/dev/null; done; echo "$d"; }
[ -d "$OO" ] || { OO=$(fromgit smax_ours); echo "ours: no farm out dir, read claude/cluster results/smax_ours ($(git rev-parse --short origin/claude/cluster))"; }
[ -d "$DO" ] || { DO=$(fromgit smax_dyn); echo "dyn: no farm out dir, read claude/cluster results/smax_dyn ($(git rev-parse --short origin/claude/cluster))"; }
TMP=$(mktemp -d)
for t in $(seq 1 148); do printf 'smax\t%s\t%s\n' "$t" "$(head -1 $OO/$t/result.txt 2>/dev/null)"; done > $TMP/ours.txt
# share_test_2 (no farm task: it had no Dynamatic row until the S9 DSP cascade model) was run locally, both sides
# (research/data/headline38/smax/local/README.md)
for f in $H/smax/local/ours_*/result.txt; do printf 'local\t%s\t%s\n' "$(basename $(dirname $f))" "$(head -1 $f)"; done >> $TMP/ours.txt
python3 - "$TMP/ours.txt" > $H/ours_smax.tsv <<'PY'
import re, sys
keys = "status kernel seed edge first_fail removed lat_ship lat_edge ratio cyc_ship cyc_edge ship_repro ke nextpnr runs".split()
print("part\ttask\t" + "\t".join(keys))
for l in open(sys.argv[1]):
    p, t, r = (l.rstrip("\n").split("\t", 2) + [""])[:3]
    d = dict(re.findall(r"(\w+)=(\S+)", r))
    if d.get("corner", "smax") != "smax": d = {"status": "WRONG-CORNER"}
    if not d: d = {"status": "MISSING"}
    print("\t".join([p, t] + [d.get(k, "NA") for k in keys]))
PY
mkdir -p $TMP/dyn
for t in $(seq 1 146); do f=$DO/$t/result.txt
  # a farm task that failed on its node (smax_dyn 18: FAILED in 3 s, empty log) was rerun locally with the same task.sh at the
  # request's commit; its outputs are in research/data/headline38/smax/local/smax_dyn_T
  [ -f $f ] || { [ -f research/data/headline38/smax/local/smax_dyn_$t/result.txt ] && f=research/data/headline38/smax/local/smax_dyn_$t/result.txt; }
  [ -f $f ] || continue
  grep -q ' band=1.0$' $f || { echo "dyn task $t not at band 1.0: $(cut -c1-100 $f)" >&2; continue; }
  k=$(grep -oP 'kernel=\K\S+' $f); s=$(grep -oP 'seed=\K\S+' $f); mkdir -p $TMP/dyn/${k}_s$s; cp $f $TMP/dyn/${k}_s$s/; done
for f in $H/smax/local/dyn_*/result.txt; do grep -q ' band=1.0$' $f || { echo "local $f not at band 1.0" >&2; continue; }
  k=$(grep -oP 'kernel=\K\S+' $f); s=$(grep -oP 'seed=\K\S+' $f); mkdir -p $TMP/dyn/${k}_s$s; cp $f $TMP/dyn/${k}_s$s/; done
research/tools/dyn38/collect38.sh $TMP/dyn > $H/dyn_smax.tsv 2> $TMP/dyn_sum.txt
echo "controls (meas band; must equal v25's fill s1 rows):"
echo "  ours 149: $(head -1 $OO/149/result.txt 2>/dev/null | grep -oE 'status=\S+|edge=\S+|first_fail=\S+|lat_edge=\S+|corner=\S+' | tr '\n' ' ')"
echo "  dyn  147: $(head -1 $DO/147/result.txt 2>/dev/null | grep -oE 'status=\S+|edge_ps=\S+|first_fail_ps=\S+|band=\S+' | tr '\n' ' ')"
echo "ours rows: $(awk -F'\t' 'NR>1{print $3}' $H/ours_smax.tsv | sort | uniq -c | tr '\n' ' ')"
echo "dyn rows:  $(awk -F'\t' 'NR>1{print $3}' $H/dyn_smax.tsv | sort | uniq -c | tr '\n' ' ') of 150 (146 farm + share_test_2 s1-4 local)"
python3 research/tools/headline38/table38.py $H/ours_smax.tsv $H/dyn_smax.tsv > $H/table_smax.txt
tail -4 $H/table_smax.txt
python3 - $H/table_v25s.txt $H/table_smax.txt <<'PY'
import sys, re
def rat(f):
    d = {}
    for l in open(f):
        c = [x.strip() for x in l.split("|")]
        if len(c) > 5 and c[1] and not c[1].startswith("kernel") and not c[1].startswith("---"):
            m = re.search(r"([0-9.]+)", c[5])
            if m: d[c[1]] = float(m.group(1))
    return d
a, b = rat(sys.argv[1]), rat(sys.argv[2])
print("kernel  ours/Dyn meas(v25, table_v25s)  SLOW_MAX  smax/meas")
for k in sorted(a):
    if k in b: print("%-20s %.3f %.3f %.3f" % (k, a[k], b[k], b[k] / a[k]))
PY
rm -rf $TMP
