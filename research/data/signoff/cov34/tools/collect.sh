#!/usr/bin/env bash
# collect.sh -- copy cov34's results into keep/: rj/ (per route and tree: result, gating, verdicts, negatives, race, racek,
# reports gzipped), gls/ (gls.log, per run: the verdict-relevant tails, LATMIN / LATCNT lines, runts.txt, mon_gen.v gzipped,
# sdf_neg.txt), neg/ (cmp files), census/ (tables, cens.log, per-route cmp files), tools/ (scripts).
K=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/cov34/keep; C=/tmp/bot/tmp/cov34
mkdir -p $K/rj $K/gls $K/neg $K/census $K/tools
for d in $C/rj/*/; do n=$(basename $d); mkdir -p $K/rj/$n
  for f in result.txt gating.tsv verdict_slow.tsv verdict_fast.tsv negative_slow.tsv negative_fast.tsv race.txt racek.txt code.txt; do
    [ -f $d/$f ] && cp $d/$f $K/rj/$n/; done
  for f in report_slow.txt report_fast.txt; do [ -f $d/$f ] && gzip -c $d/$f > $K/rj/$n/$f.gz; done
done
cp $C/gls/gls.log $K/gls/ 2>/dev/null
for d in $C/gls/run/*/; do n=$(basename $d); c=${n##*_}; [ -d $d/$c ] || continue; mkdir -p $K/gls/$n
  grep -hE '^(LATMIN|LATCNT|BENCHRES|BENCHSUMMARY|KWIN call=0 |VERDICT|BENCHSTOP)' $d/$c/run.log > $K/gls/$n/run_lines.txt 2>/dev/null
  for f in latmon.log trace.log runts.txt kwin.txt bench_sta.txt annotate.log provenance.txt; do [ -f $d/$c/$f ] && cp $d/$c/$f $K/gls/$n/; done
  [ -f $d/$c/mon_gen.v ] && gzip -c $d/$c/mon_gen.v > $K/gls/$n/mon_gen.v.gz
  [ -f $d/sdf_neg.txt ] && cp $d/sdf_neg.txt $K/gls/$n/
  grep -h 'latmon:' $d/$c.build.log > $K/gls/$n/latmon_build.txt 2>/dev/null
done
for d in $C/neg/*/; do n=$(basename $d); mkdir -p $K/neg/$n; cp $d/*.txt $K/neg/$n/ 2>/dev/null; done
cp $C/census/cens.log $C/census/*.tsv $C/census/*.txt $K/census/ 2>/dev/null
for d in $C/census/rc/*/; do n=$(basename $d); mkdir -p $K/census/rc/$n; cp $d/*.cmp.txt $K/census/rc/$n/ 2>/dev/null; done
cp $C/scripts/*.sh $C/scripts/*.py $C/scripts/manifest_desc.txt $K/tools/; rm -f $K/tools/grep_census*.sh
du -sh $K
