#!/usr/bin/env bash
# sz_v2c.sh NAME -- the sizer side again with the FINAL signoff_size.py (dip gate fixes): base runs at both corners
# (--no-size), test_equal vs the verdict, merge + the dip gate on the pair, its joindip vs the verdict's joindip, NEG
# (VARIANT=a) at FAST, CPU of one FAST base run head vs fixed (back to back, same CPU)
set -uo pipefail
. /tmp/bot/tmp/ss/t/so_env.sh
n=$1; S=/tmp/bot/tmp/ss; F=/tmp/bot/tmp/wt_sosize; H=$S/head; RD=$S/routes/$n/seed1; O=$S/v2/$n
export BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 \
  CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 TMPDIR=/tmp/bot/tmp/ss COLUMNS=1000 CA_JOBS=1
export TC=$SHARED/research_tc/npnr_a18
rm -rf $O/sz2 $O/sz2_head; mkdir -p $O/sz2
md5sum $F/research/tools/signoff_size.py $F/research/tools/signoff_audit.py | sed "s|$F/||"
for c in slow fast; do
  CA_FAST=1 /usr/bin/time -o $O/sz2_$c.time -f "%e s wall %U+%S cpu %M KB" python3 $F/research/tools/signoff_size.py $RD --corner $c --prefix bridge_i.udut. --out $O/sz2/rule_$c --no-size > $O/sz2_$c.txt 2>&1
  python3 $F/research/data/signoff/sosize/tests/test_equal.py $O/fix/$c.tsv $O/sz2/rule_$c | tail -1
done
python3 $F/research/tools/auto/merge_rules.py $O/sz2/rule $O/sz2/rule_slow $O/sz2/rule_fast > /dev/null
echo "merged negative rows before the dip gate: $(tail -n +2 $O/sz2/rule/negative_sized.tsv | grep -c .)"
python3 $F/research/tools/signoff_size.py --dip-gate $O/sz2 $O/sz2/rule/negative_sized.tsv $O/sz2/rule/dip.tsv; echo "dip gate rc $?"
echo "after: $(tail -n +2 $O/sz2/rule/negative_sized.tsv | grep -c .) negative rows; dip.tsv lines $(grep -c . $O/sz2/rule/dip.tsv)"
python3 - $O/sz2/jd/joindip.tsv $O/joindip.tsv <<'PY'
import csv, sys
a, b = [{r["key"]: r for r in csv.DictReader(open(p), delimiter="\t")} for p in sys.argv[1:3]]
cols = ["dip", "a_slow", "a_fast", "b_slow", "b_fast", "b_dip", "verdict_b", "note"]
diff = [k for k in set(a) | set(b) if k not in a or k not in b or any(a[k][c] != b[k][c] for c in cols)]
print("sizer-side joindip vs the verdict's: %d vs %d A'j rows, %d differ in %s %s" % (len(a), len(b), len(diff), cols, diff[:4]))
PY
CA_FAST=1 python3 $F/research/data/signoff/sosize/tests/run_variant.py a $RD --corner fast --prefix bridge_i.udut. --out $O/sz2_nega/rule_fast --no-size > $O/sz2_nega.txt 2>&1
echo "NEG (VARIANT=a): $(python3 $F/research/data/signoff/sosize/tests/test_equal.py $O/fix/fast.tsv $O/sz2_nega/rule_fast | tail -1)"
CA_FAST=1 /usr/bin/time -o $O/sz2_head_fast.time -f "%e s wall %U+%S cpu %M KB" python3 $H/research/tools/signoff_size.py $RD --corner fast --prefix bridge_i.udut. --out $O/sz2_head/rule_fast --no-size > $O/sz2_head_fast.txt 2>&1
echo "$n base run CPU fast: head $(head -1 $O/sz2_head_fast.time) | fixed $(head -1 $O/sz2_fast.time)"
echo "$n sz2 done $(date -u +%H:%M:%S)"
