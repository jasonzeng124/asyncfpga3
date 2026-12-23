#!/bin/bash
# summ_all.sh: every old-vs-newset pair (corpus usqrt r1-r4, sizer rounds runs/sr/*, dv3 route, stand-ins) -> runs/summary_scale.txt;
# every ceret dir -> runs/summary_ceret.txt
cd /tmp/bot/t270/divack3
{ for r in 1 2 3 4; do python3 scripts/cmp_prop.py corpus/usqrt_s1_x2_r$r runs/usqrt_r$r/old "corpus_usqrt_r$r REF-vs-old" | tail -1
    python3 scripts/cmp_prop.py runs/usqrt_r$r/old runs/usqrt_r$r/newset "corpus_usqrt_r$r"; python3 scripts/cmp_verify.py runs/usqrt_r$r/old runs/usqrt_r$r/newset "corpus_usqrt_r$r"; done
  for d in runs/sr/*/; do case $d in *.claim/) continue;; esac; n=$(basename $d); [ -f $d/newset/merge.txt ] || { echo "$n incomplete"; continue; }
    [ -d srcache/$n/ca ] && python3 scripts/cmp_prop.py srcache/$n/ca $d/old "$n REF-vs-old" | tail -1
    python3 scripts/cmp_prop.py $d/old $d/newset "$n"; python3 scripts/cmp_verify.py $d/old $d/newset "$n"; done
  python3 scripts/cmp_prop.py runs/dv3/old runs/dv3/newset dv3_test_divui; python3 scripts/cmp_verify.py runs/dv3/old runs/dv3/newset dv3_test_divui
} > runs/summary_scale.txt 2>&1
python3 scripts/ceret_cmp.py runs/ceret/* > runs/summary_ceret.txt 2>&1
grep -h "TOTAL" runs/summary_scale.txt | awk '{s+=$NF; n++} END {print "pairs", n, "total differences (incl REF checks)", s}'
