#!/bin/bash
# neg_collect.sh -- auditor's NEGs for research/tools/static/collect_rejudge.py (--local) and kernel_table.py on a COPY of
# the rj_ship_{a,ar,x8} result.txt files (/tmp/bot/t272/cl read-only).  Each variant: copy, plant, collect, table; print the
# planted kernels' table status.  Variants:
#   base   unmodified copy (must equal the table from origin/claude/cluster)
#   P      planted failures, one per CLEAN kernel: NO-CHECK, RULE-FAILED (judge crash), empty result.txt, truncated
#          result.txt, missing result.txt, crash text after the status line, CLEAN on unchecked bits, CLEAN under another
#          rule code (memory kernel), a non-memory kernel's task dir removed
#   M1     two task dirs' result.txt swapped (a task whose route differs from its routes line): mul_example s2 (NOT-CLEAN)
#          <-> binary_search s2 (CLEAN); each file's own kernel= / seed= says which route it is
#   M2     routes_rj_a.tsv renumbered as mkroutes_rj.py would if one more route sorted in after lfsrfind s1 x2 (task 167):
#          every later task maps to the line after its own
set -uo pipefail
A=/tmp/bot/t272/a2; R=$A/rs; CL=/tmp/bot/t272/cl/results; W=$A/work/neg; TS=$R/research/tools/static
rm -rf "$W"; mkdir -p "$W"
CMD=$(cat $A/work/kt_cmd_full.txt)
copy() { local d=$W/$1/res; for q in rj_ship_a rj_ship_ar rj_ship_x8; do for t in $(ls $CL/$q | grep -E '^[0-9]+$'); do
  mkdir -p $d/$q/$t; [ -f $CL/$q/$t/result.txt ] && cp $CL/$q/$t/result.txt $d/$q/$t/; done; done
  cp $R/research/data/reaudit/routes_rj_{a,ar,x8}.tsv $W/$1/; }
run() { local v=$1 d=$W/$1
  ( cd $R && python3 $TS/collect_rejudge.py --local $d/res/rj_ship_a=$d/routes_rj_a.tsv $d/res/rj_ship_ar=$d/routes_rj_ar.tsv \
      $d/res/rj_ship_x8=$d/routes_rj_x8.tsv > $d/rejudge.tsv )
  local c=${CMD//\/tmp\/bot\/t272\/a2\/work\/kt2\/rejudge.tsv/$d/rejudge.tsv}
  c=${c//--md \/tmp\/bot\/t272\/a2\/work\/kt2\/kernel_table.md/--md $d/kernel_table.md}
  c=${c//--tsv \/tmp\/bot\/t272\/a2\/work\/kt2\/kernel_table.tsv/--tsv $d/kernel_table.tsv}
  ( cd $R && eval "$c" > $d/kt.log 2>&1 )
  echo "## $v: $(tail -1 $d/kt.log)"; }
st() { awk -F'\t' -v k="$2" 'NR == 1 {for (i = 1; i <= NF; i++) h[$i] = i} $1 == k {print "   " k ": " $h["status"] " | rejudge " $h["rejudge"] " | " substr($h["why"], 1, 160)}' $W/$1/kernel_table.tsv; }
line() { tail -1 "$1"; }

copy base; run base
diff <(cut -f1-7 $W/base/kernel_table.tsv) <(cut -f1-7 $A/work/kt/kernel_table.tsv) > /dev/null && echo "   base == table from origin/claude/cluster (columns 1-7)" || echo "   base DIFFERS from the cluster table"
diff <(cut -f2- $W/base/rejudge.tsv) <(cut -f2- $A/work/kt/rejudge.tsv) > /dev/null && echo "   base rejudge.tsv == cluster rejudge.tsv (all but req)" || echo "   base rejudge.tsv DIFFERS"

copy P; P=$W/P/res
f=$P/rj_ship_a/2/result.txt;   line $f | sed 's/^status=CLEAN/status=NO-CHECK/; s/ bits=[^ ]*/ bits=NA/' > $f.n && mv $f.n $f          # binary_search s2: NO-CHECK
f=$P/rj_ship_a/124/result.txt; line $f | sed 's/^status=CLEAN/status=RULE-FAILED/; s/ reason=[^ ]*/ reason=rule()_returned_1/' > $f.n && mv $f.n $f   # collatz s1 p8: judge crashed
: > $P/rj_ship_a/17/result.txt                                                                                         # gather s1: empty
f=$P/rj_ship_a/25/result.txt;  head -c 60 $f > $f.n && mv $f.n $f                                                      # if_loop_1 s1: truncated
rm -f $P/rj_ship_a/29/result.txt                                                                                       # if_loop_2 s1: no result
f=$P/rj_ship_a/37/result.txt;  echo "Traceback (most recent call last): rejudge_rule.sh killed" >> $f                  # image_resize s1: crash after the line
f=$P/rj_ship_a/46/result.txt;  line $f | sed 's/ bits=[^ ]*/ bits=unchecked/' > $f.n && mv $f.n $f                      # memsum s2: CLEAN, bits unchecked
f=$P/rj_ship_a/47/result.txt;  line $f | sed 's/ rule_code=[^ ]*/ rule_code=0123456789ab/' > $f.n && mv $f.n $f        # memsum s3: CLEAN, another rule code
rm -rf $P/rj_ship_ar/25                                                                                                # crcu8 s1 u4 (non-memory): task dir gone
run P
for k in binary_search collatz gather if_loop_1 if_loop_2 image_resize memsum crcu8; do st P $k; done
awk -F'\t' '$1 == "kernel" || $3 == "CLEAN" {printf "%s ", $1} END {print ""}' $W/P/kernel_table.tsv | sed 's/^kernel /   CLEAN kernels left: /'

copy M1; M=$W/M1/res
cp $M/rj_ship_a/50/result.txt $W/M1/t50; cp $M/rj_ship_a/2/result.txt $M/rj_ship_a/50/result.txt; cp $W/M1/t50 $M/rj_ship_a/2/result.txt
run M1
for k in mul_example binary_search; do st M1 $k; done
echo "   files say: task 50 now: $(grep -o ' kernel=[^ ]* seed=[^ ]*' $M/rj_ship_a/50/result.txt); task 2 now: $(grep -o ' kernel=[^ ]* seed=[^ ]*' $M/rj_ship_a/2/result.txt)"

copy M2
awk -F'\t' 'BEGIN {OFS = "\t"} /^#/ {print; next} $1 + 0 == 168 {print "168", "h", "lfsrfind", "1", "x4", "research/data/kwin/cpl/specs/lfsrfind_s1.spec", "research/data/kwin/cpl/ref/lfsrfind_s1_x4.ref", "cpl", "no", "-", "a"}
  $1 + 0 >= 168 {$1 = $1 + 1} {print}' $R/research/data/reaudit/routes_rj_a.tsv > $W/M2/routes_rj_a.tsv
run M2
diff <(cut -f1-3 $W/base/kernel_table.tsv) <(cut -f1-3 $W/M2/kernel_table.tsv) | grep '^[<>]' | sed 's/^/   /'
for k in lfsrfind sqrtsub quadrec twoloops varshift xorshift; do st M2 $k; done
awk -F'\t' '$2 == 178 || $2 == 179 || $2 == 182 || $2 == 191' $W/M2/rejudge.tsv | cut -f1-7 | sed 's/^/   M2 row: /'
for t in 178 179 182 191; do echo "   task $t's own file: $(grep -o ' kernel=[^ ]* seed=[^ ]*' $W/M2/res/rj_ship_a/$t/result.txt) status $(cut -d' ' -f1 $W/M2/res/rj_ship_a/$t/result.txt)"; done
