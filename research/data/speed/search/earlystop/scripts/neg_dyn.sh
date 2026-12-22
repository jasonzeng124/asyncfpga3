#!/bin/bash
# neg_dyn.sh B P MS REF_LOG -- negative controls on a PASSING Dynamatic run (period P, META MS; REF_LOG = that run's log from
# the stop arm's sweep): the binary run as sweep38.sh's one() runs it, with
#  N1: +STOPEXP = a defective table (judge38.py --stoptab's, call 0's expected result XOR 0x5a5a5a5a) -- a stop rule that
#      stops a passing run; judged by judge38.py: must be "VERDICT GENSIM-FAILED stop rule ..." (exit 2), never FAIL;
#  N1b: N1's log with " stopped=1" taken out of DYNSUMMARY (the guard cannot see the stop): judge38.py says FAIL -- the word a
#      guard-less stop gives a passing run;
#  N2: +STOPEXP = the real table: no stop; the log byte-identical to REF_LOG.
set -u
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; WD=$SHARED/helpers/earlystop; R=$WD/wt; D=$R/research/tools/dyn38
B=$1 P=$2 MS=$3 REF=$4; N=$B/neg; rm -rf $N; mkdir -p $N
NW=$(cat "$B/nwords"); TCM=$(python3 -c "print(max(int(x, 16) for x in open('$B/tcall.hex').read().split()))")
python3 $D/judge38.py --stoptab $N/stop38.txt - "$B" "$B/est.txt"
awk '$1 == "call" && $2 == 0 && $3 != "-" {$3 = sprintf("%08x", xor(strtonum("0x" $3), 0x5a5a5a5a))} {print}' $N/stop38.txt > $N/stop38_bad.txt
diff $N/stop38.txt $N/stop38_bad.txt
for t in bad good; do
  tab=$N/stop38.txt; [ $t = bad ] && tab=$N/stop38_bad.txt
  M=$N/mem_$t; mkdir -p $M
  ( cd "$B/gls" && GENSIM_BENCH_SRC=$B/host/dynsil_ps7.v GENSIM_TB_SRC=$R/cells/gls/ps/tb_ps.v "$R/research/tools/eventgraph/gensim.sh" run . \
        +FCLK_PS="$P" +NWORDS="$NW" +VECFILE="$B/vec.hex" +TCFILE="$B/tcall.hex" \
        +TCALL="$TCM" +MEMDIR="$B/mem" +MEMOUT="$M" +META_SEED="$MS" +TEND=200000000 +STOPEXP=$tab > $N/$t.log 2> $N/$t.err ); echo "$t rc=$?"
  python3 $D/judge38.py $N/$t.log "$B" "$B/est.txt" --memout "$M" > $N/$t.judge; echo "$t judge rc=$?: $(head -1 $N/$t.judge)"
done
grep -E "^DYNSTOP|^DYNSUMMARY" $N/bad.log
sed 's/ stopped=1$//' $N/bad.log > $N/bad_noguard.log
python3 $D/judge38.py $N/bad_noguard.log "$B" "$B/est.txt" --memout "$N/mem_bad" > $N/bad_noguard.judge; echo "N1b judge rc=$?: $(head -1 $N/bad_noguard.judge)"
sed "s|$B/host/|<B>/host/|; s|$N/mem_good|<M>|" $N/good.log > $N/good.norm; sed "s|$(dirname $(dirname $REF))/[^/]*/host/|<B>/host/|" $REF > /dev/null
cmp $N/good.log $REF && echo "N2 log == REF_LOG (byte-identical)" || echo "N2 log differs from REF_LOG (paths? see diff)"
