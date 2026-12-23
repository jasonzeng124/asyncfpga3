#!/usr/bin/env bash
# collect_gls.sh -- auditor c4: per GLS run: result line, period, bench_sta's BENCHSTA line, the plant diff, BENCHRES lines
cd /tmp/bot/t274/c4; mkdir -p out/gls
for d in gls/*/; do n=$(basename $d); [ -f $d/result.txt ] || continue
  { echo "# $n"; cat $d/result.txt; echo "period $(cat $d/period.txt)  RUNGAP: $(case $n in *_G0) echo "0 (+RUNGAP=0)";; *) echo "default 15";; esac)"
    grep -h '^BENCHSTA' $d/bench_sta.txt; echo "## plant.diff"; cat $d/plant.diff; echo "## BENCHRES"; cut -c1-400 $d/benchres.txt; } > out/gls/$n.txt
done
ls out/gls | wc -l
