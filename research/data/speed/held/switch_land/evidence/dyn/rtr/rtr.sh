#!/bin/bash
# rtr.sh -- (a) for a RUN-TIME refusal on the Dynamatic side (no checked route has one): a copy of the xbingcd s1 route whose
# gensim.bin is a stub that prints the generator's first lines and exits 4 with a named refusal on stderr.
#   1. sweep38.sh (switch_land) at 8035: the row must be vvp's (PASS, as xbt's), column 14 vvp/fallback(GENSIM-REFUSED_run:...)
#   2. the same in a dg_task.sh-like copy (edge38.sh / sweep38.sh / judge38.py only, no vvp38.sh): the pre-switch row,
#      VERDICT GENSIM-REFUSED run, the generator's log back in place, column 14 vvp/fallback-FAILED(...)
SHARED=/orcd/scratch/orcd/012/zjason/afpga/shared; R=/tmp/bot/tmp/genbar/wts; X=/tmp/bot/tmp/genbar/sw/dyn/rtr
export SHARED TMPDIR=/tmp/bot/tmp/genbar DYN38_J=1
rm -rf $X; mkdir -p $X; cp -a /tmp/bot/tmp/genbar/sw/dyn/xb $X/b; rm -rf $X/b/gensim_cache
cat > $X/stub.sh <<'ST'
#!/bin/bash
echo "PSSTART stub"; echo "gensim: stub run" >&2; echo "rt_ext: RAMB18 cascade at t=1234 not covered" >&2; exit 4
ST
chmod +x $X/stub.sh; echo "$X/stub.sh" > $X/b/gls/gensim.bin
cd $R || exit 1
echo "== 1. switch_land sweep38.sh"; research/tools/dyn38/sweep38.sh $X/b $X/s1 8035 > $X/s1.out 2>&1; echo "rc $?"
cat $X/s1/sweep.tsv; ls $X/s1; head -2 $X/s1/p8035_m0.gensim_refused.log; head -1 $X/s1/p8035_m0.judge
C=$X/gt; mkdir -p $C/research/tools/dyn38 $C/research/tools/eventgraph
cp research/tools/dyn38/edge38.sh research/tools/dyn38/sweep38.sh research/tools/dyn38/judge38.py $C/research/tools/dyn38/
cp research/tools/eventgraph/gensim.sh $C/research/tools/eventgraph/; ln -s $R/cells $C/cells; ln -s $R/research/tools/suite $C/research/tools/suite
echo "== 2. dg_task.sh-like copy (no vvp38.sh)"; $C/research/tools/dyn38/sweep38.sh $X/b $X/s2 8035 > $X/s2.out 2>&1; echo "rc $?"
cat $X/s2/sweep.tsv; ls $X/s2; head -2 $X/s2/p8035_m0.log; cat $X/s2/p8035_m0.judge; tail -1 $X/s2/p8035_m0.err
