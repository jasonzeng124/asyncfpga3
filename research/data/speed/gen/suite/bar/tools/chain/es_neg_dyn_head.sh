#!/bin/bash
# es_neg_dyn.sh -- earlystop's scripts/neg_dyn.sh (results/dyn/neg_dyn_xbingcd_8035.out) re-run on the RE-CUT chain applied at HEAD d8b4c087c4 (helper genbar): a COPY of
# the earlystop helper's xbingcd s1 x2 build dir, its generator binary REBUILT here by the re-cut tree's gensim.sh (as gls38.sh
# step 5 builds it; the copied gensim_cache is removed first), then N1 / N1b / N2 exactly as neg_dyn.sh (R = the re-cut tree).
set -u
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; R=/tmp/bot/tmp/genbar/wtc; D=$R/research/tools/dyn38
export TMPDIR=/tmp/bot/tmp/genbar
SRC=/tmp/bot/tmp/earlystop/dyn/xbingcd_s1; REF=/tmp/bot/tmp/earlystop/dyn/xbingcd_stop/sweep/p8035_m0.log; P=8035 MS=0
B=/tmp/bot/tmp/genbar/es/xbingcd_s1; rm -rf $B; mkdir -p $(dirname $B); cp -a $SRC $B; rm -rf $B/gensim_cache $B/neg
# the build dir's absolute path is inside some files (gensim.bin, host paths): rebuild the binary for THIS copy
( cd $B/gls && rm -f gensim.bin delays.bin && GENSIM_HOST=dyn38 GENSIM_DYN_HOST=$B/host/dynsil_ps7.v GENSIM_DYN_MEM=$B/gls/dyn38_mem.v \
  "$R/research/tools/eventgraph/gensim.sh" build "$B/gls" netlist_baked.v "$B/gensim_cache" > $B/gls/gensim_rebuild.log 2>&1 ); echo "rebuild rc=$? $(tail -1 $B/gls/gensim_rebuild.log)"
echo "binary: $(cat $B/gls/gensim.bin)"
N=$B/neg; mkdir -p $N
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
cmp $N/good.log $REF && echo "N2 log == REF_LOG (byte-identical)" || { echo "N2 log differs from REF_LOG raw; with the build dir path normalised:"; cmp <(sed "s|$B|<B>|g" $N/good.log) <(sed "s|$SRC|<B>|g" $REF) && echo "N2 log == REF_LOG (byte-identical after path normalisation)"; }
