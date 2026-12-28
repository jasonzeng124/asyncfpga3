#!/usr/bin/env bash
# route_v2.sh NAME [EQ] -- on one route: the verdict at the fixed tree (pair minimum) and at head (sosize.patch, post-hoc;
# its min/max/vertex runs reused from the fixed one -- the twin run, the only one with install_twin, re-run), the rows whose
# (b) changes, the join dip; EQ=1: test_equal (sizer base run vs verdict, both corners) + CPU of one base run head vs fixed
set -uo pipefail
. /tmp/bot/tmp/ss/t/so_env.sh
n=$1 EQ=${2:-0}; S=/tmp/bot/tmp/ss; F=/tmp/bot/tmp/wt_sosize; H=$S/head; RD=$S/routes/$n/seed1; O=$S/v2/$n; mkdir -p $O
PX=$TC/openxc7-src/prjxray
if [ "${SKIPFIX:-0}" = 1 ]; then while kill -0 $(cat $O/fix_pid 2>/dev/null) 2>/dev/null; do sleep 10; done
else /usr/bin/time -o $O/fix_time.txt -f "%e s wall %U+%S cpu %M KB" python3 $F/research/tools/signoff_audit.py $RD --out $O/fix --corners slow,fast --jobs 1 --prjxray $PX > $O/fix_log.txt 2>&1; echo "rc $?" >> $O/fix_time.txt; fi
# head in the SAME out dir (the cached runs' specs name it), the fixed run's twin dirs and outputs set aside: only the twin
# runs (the only ones with install_twin) run again
rm -rf $O/fixsave $O/head; mkdir -p $O/fixsave/slow $O/fixsave/fast $O/head/slow $O/head/fast
for f in slow.tsv fast.tsv summary.txt netsplit.json netsplit_cands.json; do mv $O/fix/$f $O/fixsave/ 2>/dev/null; done
for c in slow fast; do mv $O/fix/$c/twin $O/fixsave/$c/; done
/usr/bin/time -o $O/head_time.txt -f "%e s wall %U+%S cpu %M KB" python3 $H/research/tools/signoff_audit.py $RD --out $O/fix --corners slow,fast --jobs 1 --reuse-runs --prjxray $PX > $O/head_log.txt 2>&1; echo "rc $?" >> $O/head_time.txt
for f in slow.tsv fast.tsv summary.txt netsplit.json netsplit_cands.json; do mv $O/fix/$f $O/head/ 2>/dev/null; mv $O/fixsave/$f $O/fix/ 2>/dev/null; done
for c in slow fast; do mv $O/fix/$c/twin $O/head/$c/; mv $O/fixsave/$c/twin $O/fix/$c/; done
grep -c '' $O/head_log.txt > /dev/null
for c in slow fast; do
  python3 - $O/head/$c.tsv $O/fix/$c.tsv $n $c <<'PY'
import csv, sys
def rd(p):
    return {r["key"]: r for r in csv.DictReader(open(p), delimiter="\t")}
h, f, n, c = rd(sys.argv[1]), rd(sys.argv[2]), sys.argv[3], sys.argv[4]
ch = [(k, h[k]["b_crpr"], f[k]["b_crpr"]) for k in f if k in h and h[k]["b_crpr"] != f[k]["b_crpr"]]
neg = lambda d: sum(1 for r in d.values() if r["status"] == "gate" and r["b_crpr"] not in ("None", "") and int(r["b_crpr"]) < 0)
ab = [k for k in f if k.split(" ")[0] in ("A", "B")]
flag = [k for k in ab if "FLAG" in f[k]["crpr_how"]]
bind = [k for k in ab if "binds:" in f[k]["crpr_how"]]
print("%s %s: rows %d (head %d), (b) changed %d, A/B rows %d, another pair binds on %d, in-net > CAP flagged %d; gating (b)<0 head %d fixed %d%s" % (
    n, c, len(f), len(h), len(ch), len(ab), len(bind), len(flag), neg(h), neg(f),
    "".join("\n    %s: head %s -> fixed %s" % x for x in ch)))
PY
done
python3 $F/research/tools/signoff_joindip.py $O/fix --out $O/joindip.tsv > $O/joindip.txt 2>&1; echo "joindip rc $?: $(tail -2 $O/joindip.txt | tr '\n' ' ' | cut -c1-300)"
python3 - $O/joindip.tsv $n <<'PY'
import csv, sys
rows = list(csv.DictReader(open(sys.argv[1]), delimiter="\t"))
nz = [r for r in rows if r.get("dip") not in (None, "", "0", "None")]
print("%s joindip: %d A'j rows, nonzero dip on %d: %s" % (sys.argv[2], len(rows), len(nz), "; ".join("%s dip %s" % (r["key"], r["dip"]) for r in nz[:8])))
PY
if [ "$EQ" = 1 ]; then
  for c in slow fast; do
    CA_FAST=1 /usr/bin/time -o $O/sz_fix_$c.time -f "%e s wall %U+%S cpu %M KB" python3 $F/research/tools/signoff_size.py $RD --corner $c --prefix bridge_i.udut. --out $O/sz_fix/rule_$c --no-size > $O/sz_fix_$c.txt 2>&1
    python3 $F/research/data/signoff/sosize/tests/test_equal.py $O/fix/$c.tsv $O/sz_fix/rule_$c | tail -1
  done
  CA_FAST=1 python3 $F/research/data/signoff/sosize/tests/run_variant.py a $RD --corner fast --prefix bridge_i.udut. --out $O/sz_nega/rule_fast --no-size > $O/sz_nega.txt 2>&1
  echo "NEG (VARIANT=a): $(python3 $F/research/data/signoff/sosize/tests/test_equal.py $O/fix/fast.tsv $O/sz_nega/rule_fast | tail -1)"
  CA_FAST=1 /usr/bin/time -o $O/sz_head_fast.time -f "%e s wall %U+%S cpu %M KB" python3 $H/research/tools/signoff_size.py $RD --corner fast --prefix bridge_i.udut. --out $O/sz_head/rule_fast --no-size > $O/sz_head_fast.txt 2>&1
  echo "$n base run CPU fast: head $(head -1 $O/sz_head_fast.time) | fixed $(head -1 $O/sz_fix_fast.time)"
fi
echo "$n: verdict fixed $(head -1 $O/fix_time.txt) | head (twin only) $(head -1 $O/head_time.txt)"
echo "$n done $(date -u +%T)"
