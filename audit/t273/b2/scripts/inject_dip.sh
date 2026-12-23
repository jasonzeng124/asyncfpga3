#!/usr/bin/env bash
# inject_dip.sh NAME -- the join dip's fail-closed path on BOTH sides, apples to apples, from the same planted input:
# B = b_redo.sh (signoff_verdict.sh 48-121, joindip re-run) on a copy of work/land/NAME/B; the sizer = merge_rules.py +
# signoff_size.py --dip-gate (size_step.sh 35-40 / rule() 194-198, incl. the J! fallback) on copies of work/land/NAME/sz.
# Cases (each on the FAST corner's inputs, first A'j row): d0 none; d1 the row's aj_dip record deleted (joindip: "no dip
# record at FAST" -> FAIL closed); d2 the row's b_crpr = nan in the corner TSV (joindip crashes); d3 aj_dip key removed
# from the twin result (joindip exits "has no aj_dip"); d4 the row's FAST (b) lowered by 10000 in both tsv columns and the
# aj_dip pair margins (a real negative gate value, if the record keeps its consistency -- else it fails closed).
set -uo pipefail
N=$1; B=/tmp/bot/t273/b2; L=$B/trees/land; W=$B/tmp/injdip_$N; rm -rf $W; mkdir -p $W
SRC=$B/work/land/$N
plant() {  # plant CASE FILE_TSV FILE_JSON -- edit the copies
  python3 - "$1" "$2" "$3" <<'PY'
import csv, json, sys
case, tp, jp = sys.argv[1:4]
rows = list(csv.reader(open(tp), delimiter="\t")); h = rows[0]
ik, ia, ib, ist = h.index("key"), h.index("a_nocrpr"), h.index("b_crpr"), h.index("status")
aj = [r for r in rows[1:] if r[ik].startswith("A'j ") and r[ist] == "gate"]
key = aj[0][ik]; par = key.split(" ", 1)[1]
J = json.load(open(jp)); R = J["r"]
if case == "d1":
    R["aj_dip"].pop(par)
elif case == "d2":
    for r in rows[1:]:
        if r[ik] == key: r[ib] = "nan"
elif case == "d3":
    R.pop("aj_dip")
elif case == "d4":
    for r in rows[1:]:
        if r[ik] == key: r[ia] = str(int(r[ia]) - 10000); r[ib] = str(int(r[ib]) - 10000)
    def low(o):
        if isinstance(o, dict):
            for k in o:
                if k in ("m", "margin"): o[k] = o[k] - 10000 if isinstance(o[k], (int, float)) else o[k]
                else: low(o[k])
        elif isinstance(o, list):
            for x in o: low(x)
    low(R["aj_dip"][par])
csv.writer(open(tp, "w"), delimiter="\t", lineterminator="\n").writerows(rows)
json.dump(J, open(jp, "w"))
print(key)
PY
}
for d in d0 d1 d2 d3 d4; do
  cp -a $SRC/B $W/B_$d; mkdir -p $W/sz_$d; cp -a $SRC/sz/rule_slow $SRC/sz/rule_fast $W/sz_$d/
  k=-; if [ $d != d0 ]; then
    k=$(plant $d $W/B_$d/fast/fast.tsv $W/B_$d/fast/fast/twin/result.json)
    plant $d $W/sz_$d/rule_fast/jd/fast.tsv $W/sz_$d/rule_fast/jd/fast/twin/result.json > /dev/null
  fi
  bt=$($B/scripts/b_redo.sh $W/B_$d 2> $W/B_$d.err | tail -1); [ -n "$bt" ] || bt="(no line -> suite_one NO-CHECK)"
  python3 $L/research/tools/auto/merge_rules.py $W/sz_$d/rule $W/sz_$d/rule_slow $W/sz_$d/rule_fast
  python3 $L/research/tools/signoff_size.py --dip-gate $W/sz_$d $W/sz_$d/rule/negative_sized.tsv $W/sz_$d/rule/dip.tsv > $W/sz_$d.dip.txt 2>&1 \
    || printf 'J!\t-1\tJ! the join dip gate did not run (see joindip.txt)\tunfixable\n' >> $W/sz_$d/rule/negative_sized.tsv
  n=$(tail -n +2 $W/sz_$d/rule/negative_sized.tsv | grep -c .)
  echo "$N $d [$k] B: $bt"
  echo "      sizer: rows $n; dip/J! rows: $(grep -cE "joindip|^J!" $W/sz_$d/rule/negative_sized.tsv) ($(grep -E "joindip|^J!" $W/sz_$d/rule/negative_sized.tsv | cut -f1,2,3 | tr '\t' ' ' | head -2 | cut -c1-120 | tr '\n' '|')); B joindip: $(tail -1 $W/B_$d/joindip.log 2>/dev/null | cut -c1-100)"
done
