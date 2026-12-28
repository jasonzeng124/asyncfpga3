#!/bin/bash
# keep.sh -- copy the small result files of /tmp/bot/runs/unr into research/data/unroll_collatz/ (no bitstreams, no SDFs):
# routes/NAME_{sizes.vh,sizer_rounds.txt,sizer_summary.txt,build.txt} (the sizes each route HAS, the sizer's rounds);
# flowtrim/NAME_{log.txt,sizes_trimmed.vh,cyc_untrimmed.txt,cyc_trimmed.txt,uloop_bound.txt,ft.txt}; gls/NAME*.txt
# (every GLS result line); rules/NAME_rule_A_E.txt (the sizer's last round: rule A's row and the worst E row, 0.20 / 0.31);
# builds.txt (md5 of fasm / bit / sdf, untrimmed and trimmed); rungs/ (trim_rungs.sh's rule re-runs).
U=/tmp/bot/runs/unr; R=$(cd "$(dirname "$0")/../../.." && pwd); O=$R/research/data/unroll_collatz
mkdir -p $O/routes $O/flowtrim $O/gls $O/rules $O/rungs
for b in $U/build_*.out; do n=$(basename $b .out); n=${n#build_}; H=$U/hw/$n; [ -d $H ] || continue
  cp $H/sizes.vh $O/routes/${n}_sizes.vh 2>/dev/null; cp $H/sizer_rounds.txt $O/routes/${n}_sizer_rounds.txt 2>/dev/null
  cp $H/sizer_summary.txt $O/routes/${n}_sizer_summary.txt 2>/dev/null; cp $b $O/routes/${n}_build.txt
  r=$(ls -d $U/sizer/$n/r[0-9]* 2>/dev/null | sort -V | tail -1)
  [ -n "$r" ] && for c in 0.20 0.31; do echo "== $(basename $r) $c"; grep -E '^ +A ' $r/ca/rule_$c/report.txt | grep 'uloop '; grep -E '^ +E ' $r/ca/rule_$c/report.txt | head -1; done > $O/rules/${n}_rule_A_E.txt
done
for d in $U/ft/auto/u_*; do n=${d##*/u_}; [ -f $d/it_0.txt ] || continue
  cp $d/log.txt $O/flowtrim/${n}_log.txt; cp $d/cyc_0.txt $O/flowtrim/${n}_cyc_trimmed.txt 2>/dev/null
  cp $d/cyc_0_untrimmed.txt $O/flowtrim/${n}_cyc_untrimmed.txt 2>/dev/null; cp $U/ft_$n.out $O/flowtrim/${n}_ft.txt 2>/dev/null
  cp $d/sizes_0_trim.vh $O/flowtrim/${n}_sizes_trimmed.vh 2>/dev/null; cp $d/trim_0.txt $O/flowtrim/${n}_trims.txt 2>/dev/null
  L=$(ls $d/lines_0t*_0.20.txt 2>/dev/null | sort -V | tail -1); [ -z "$L" ] && L=$d/lines_0_0.20.txt
  for c in 0.20 0.31; do f=${L%_0.20.txt}_$c.txt; echo "$(basename $f): $(grep ULOOP $f)"; done > $O/flowtrim/${n}_uloop_bound.txt
done
for g in $U/gls/*/result.txt; do n=$(basename $(dirname $g)); cp $g $O/gls/$n.txt; done
for k in $U/rulechk/*/out.txt; do n=$(basename $(dirname $k)); cp $k $O/rungs/${n}_rule.txt; done
{ for h in $U/hw/*; do n=$(basename $h); for f in collatz_bench_gen.fasm collatz_bench_gen.bit collatz_bench_gen.sdf; do
    [ -f $h/$f ] && echo "$n $(md5sum < $h/$f | cut -c1-32) $f"; done; done; } > $O/builds.txt
cp $U/toolchain.txt $O/toolchain.txt
ls $O | tr '\n' ' '; echo
# the diagnostic rungs: each search / trim_rungs log, and the rule re-run's rule A row and worst E row per rung
for f in $U/search_*.out $U/trim_rungs_*.out; do [ -f $f ] && cp $f $O/rungs/$(basename $f .out).txt; done
for K in $U/rulechk/*/r0; do n=$(basename $(dirname $K)); for c in 0.20 0.31; do echo "== $c $(cat $K/status.txt 2>/dev/null)"
  grep -E '^ +A ' $K/ca/rule_$c/report.txt 2>/dev/null | grep 'uloop '; grep -E '^ +E ' $K/ca/rule_$c/report.txt 2>/dev/null | head -1; done > $O/rungs/${n}_rule_A_E.txt; done
