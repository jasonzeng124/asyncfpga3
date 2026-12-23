#!/bin/bash
# corpus_one.sh NAME: extract a rulepar corpus round, check its knobs match ca_round.sh's env/argv, run old + newset, compare.
B=/tmp/bot/t270/divack3; cd $B; N=$1; C=corpus/$N; O=runs/corpus/$N
if [ ! -d $C/in ]; then mkdir -p $C && timeout 900 tar -xJf $SHARED/helpers/rulepar/keep/corpus/$N.tar.xz -C $C --strip-components=1 || { echo "$N extract failed"; exit 1; }; fi
[ -d $C/in/seed1 ] || { echo "$N: no in/seed1 ($(ls $C | tr '\n' ' '))"; exit 1; }
E=$(grep '^env ' $C/knobs.txt); W="env BD_SKEW_MUXN=1 BD_SKEW_E_JOIN= BD_SKEW_E_JOIN_DEPTH=1 PYTHONHASHSEED=1 CA_FAST=1 BD_RAM_GUARD_PS=400 BD_SKEW_STEER_SELF=1 CA_JOINAWARE=1 BD_SKEW_AND_JOIN=1 CA_SIZERULE=1 CA_BENCHCAP=1 CA_CELL_BAND=m36 CA_PAD_STALL_PS=10 CA_JOBS=1"
[ "$E" = "$W" ] || echo "$N: KNOBS DIFFER: $E"
grep -q -F "argv python3 TREE/research/tools/corner_audit.py RUN/in/seed1 --prefix bridge_i.udut. --band BAND --inst-rx '\.chain\.g\[\d+\]\.u\$:0.20' --guard-lo 0.90 --guard-hi 1.10 --out RUN/rule_BAND" $C/knobs.txt || echo "$N: ARGV DIFFERS: $(grep ^argv $C/knobs.txt)"
for v in old newset; do [ -f $O/$v/merge.txt ] || bash scripts/ca_round.sh $v $B/$C $O/$v; done
{ python3 scripts/cmp_prop.py $C $O/old "corpus_$N REF-vs-old" | tail -n 1
  python3 scripts/cmp_prop.py $O/old $O/newset "corpus_$N"; python3 scripts/cmp_verify.py $O/old $O/newset "corpus_$N"; } > $O/cmp.txt 2>&1
cat $O/cmp.txt
cat $O/old/time_*.txt $O/newset/time_*.txt | awk '{print "'$N' " $0}'
