#!/bin/bash
# run_all.sh OUT [CPUS] -- PROGRAM 13 a (helper h13a): the whole measurement from a worktree root (OTHERS=1: the
# supplementary scope, every other OK pick of table_all).
# Needs: research/data/dynbuf/dynamatic_est_fifo.patch applied to research/tools/suite/dynamatic_est.py (loops.py checks),
# DYNAMATIC_DIR (components.json; dynamatic-opt is not run), $SHARED/dyn38 staged fronts (read only), iverilog,
# research/data/dynbuf/table_all.tsv (md5 b564dbedb26f) and research/data/gapbreak/gapbreak.tsv.
set -e
OUT=${1:?OUT}; CPUS=${2:-18-20}; T=research/tools/h13a
TA=${TABLE_ALL:-research/data/dynbuf/table_all.tsv}
mkdir -p $OUT/run $OUT/rtl $OUT/cf $OUT/tab $OUT/neg
python3 $T/designs.py research/data/gapbreak/gapbreak.tsv $TA $SHARED/dyn38 ${OTHERS:+--others} > $OUT/designs.tsv
awk -F'\t' '!/^#/{print $1, $2, "om"; print $1, $3, "pick"}' $OUT/designs.tsv > $OUT/run/jobs.txt
# 1. per loop, both designs (est.txt reproduced call by call or exit 1)
cat $OUT/run/jobs.txt | xargs -P3 -L1 sh -c 'taskset -c '$CPUS' python3 '$T'/loops.py $0 $1 '$OUT'/run/$0.$2.json > '$OUT'/run/$0.$2.log 2>&1; echo "$0 $2 exit $?"' > $OUT/run/exits.txt
grep -c "exit 0" $OUT/run/exits.txt
# 2. the same per-loop counts on Dynamatic's exported Verilog
cat $OUT/run/jobs.txt | xargs -P3 -L1 sh -c 'taskset -c '$CPUS' sh '$T'/rtl_one.sh $0 $1 $2 '$OUT'/run '$OUT'/rtl' > $OUT/rtl/all.txt 2>&1
grep -c " 0 differ \[" $OUT/rtl/all.txt
# 3. slack-FIFO counterfactuals of every pick
awk '$3=="pick"{print $1, $2}' $OUT/run/jobs.txt | xargs -P3 -L1 sh -c 'for m in nofifo fifo1; do python3 '$T'/cf.py $m $1 '$OUT'/cf/$0.$m > '$OUT'/cf/$0.$m.cf; taskset -c '$CPUS' python3 '$T'/loops.py $0 '$OUT'/cf/$0.$m '$OUT'/cf/$0.$m.json > '$OUT'/cf/$0.$m.log 2>&1 || true; done'
# 4. tables
python3 $T/table.py $OUT/designs.tsv $OUT/run research/data/pipe/phase2/data/census_gain.tsv $OUT/tab
python3 $T/cf_table.py $OUT/designs.tsv $OUT/run $OUT/cf $OUT/tab/loops.tsv $OUT/tab
# 5. negative controls (each must exit 1; on the 36's dot2 / binary_search)
[ -n "$OTHERS" ] && exit 0
d=$(awk '$1=="dot2" && $3=="pick"{print $2}' $OUT/run/jobs.txt)
{ echo "== N1 loops.py --neg-cycles"; python3 $T/loops.py dot2 $d $OUT/neg/n1.json --neg-cycles; echo "exit $?"
  echo "== N2 table.py --neg-backs binary_search"; python3 $T/table.py $OUT/designs.tsv $OUT/run research/data/pipe/phase2/data/census_gain.tsv $OUT/neg/t2 --neg-backs binary_search | tail -1; echo "exit ${PIPESTATUS[0]}"
  echo "== N3 table.py --neg-swap binary_search"; python3 $T/table.py $OUT/designs.tsv $OUT/run research/data/pipe/phase2/data/census_gain.tsv $OUT/neg/t3 --neg-swap binary_search | tail -1; echo "exit ${PIPESTATUS[0]}"
  echo "== N4 rtl_check.py --neg"; python3 $T/rtl_check.py dot2 $d $OUT/run/dot2.pick.json $OUT/rtl/dot2.pick.trace --neg; echo "exit $?"
} > $OUT/neg/neg.txt 2>&1 || true
cat $OUT/neg/neg.txt
