#!/usr/bin/env bash
# inject.sh SRC_OUT -- failure-mode injections into B's DECISION step (signoff_verdict.sh lines 48-121 verbatim =
# b_redo.sh, NOJD=1: joindip.tsv / joindip.rc taken as they are in the copy) on copies of a real B OUT (lfsr_s1).
# Baseline b0: the real OUT with both corners' gate rows emptied (summary "B gate rows 0 (-)", gate.tsv header only) and
# every joindip row passing (b_dip = 100, verdicts pass) -> must say CLEAN/CLEAN. Each case breaks one thing.
# Column 2 = suite_one.sh's reading (lines 281 / 292): PASS-able only on "so_slow=CLEAN(... so_fast=CLEAN(...";
# no line -> so_*=NO-CHECK(signoff_verdict.sh_printed_no_line).
set -uo pipefail
S=$1; B=/tmp/bot/t273/b2; W=$B/tmp/inject; rm -rf $W; mkdir -p $W
base() { rm -rf $W/$1; cp -a $S $W/$1; for c in slow fast; do
  sed -i -E "s/; B gate rows [0-9]+ \([^)]*\)/; B gate rows 0 (-)/" $W/$1/$c/summary.txt; head -1 $W/$1/$c/${c}_gate.tsv > $W/$1/$c/t && mv $W/$1/$c/t $W/$1/$c/${c}_gate.tsv; done
  awk -F'\t' 'BEGIN{OFS="\t"} NR>1{$7=100;$8=100;$9="pass";$10="pass"} {print}' $W/$1/joindip.tsv > $W/$1/t && mv $W/$1/t $W/$1/joindip.tsv; echo 0 > $W/$1/joindip.rc; }
jd() { awk -F'\t' -v r="$2" -v e="$3" 'BEGIN{OFS="\t"} NR==r{n=split(e,kv,";"); for(i=1;i<=n;i++){split(kv[i],p,"="); $(p[1])=p[2]}} {print}' $W/$1/joindip.tsv > $W/$1/t && mv $W/$1/t $W/$1/joindip.tsv; }
run() { local t s; t=$(NOJD=1 $B/scripts/b_redo.sh $W/$1 2> $W/$1.err | tail -1)
  case $t in "so_slow="*" so_fast="*) s=NOT-CLEAN;; *) t="(no line -> suite_one NO-CHECK/NO-CHECK)"; s=NOT-CLEAN;; esac
  case $t in "so_slow=CLEAN("*") so_fast=CLEAN("*")") s=CLEAN-PASSABLE;; esac
  printf '%-26s %-14s %s  %s\n' "$1" "$s" "$t" "$(grep -v '^$' $W/$1.err 2>/dev/null | tail -1 | cut -c1-90)"; }
base b0; run b0
base i1_twin_crash_fast; echo 1 > $W/i1_twin_crash_fast/fast.rc; rm -f $W/i1_twin_crash_fast/fast/summary.txt
  echo "signoff_audit: run /x/fast/twin failed: RuntimeError" >> $W/i1_twin_crash_fast/fast.log
  rm -f $W/i1_twin_crash_fast/joindip.rc $W/i1_twin_crash_fast/joindip.tsv; run i1_twin_crash_fast   # (as signoff_verdict: no joindip when a corner failed)
base i2_missing_corner; grep -v '^fast:' $W/i2_missing_corner/fast/summary.txt | grep -v '^  by rule' > $W/t; mv $W/t $W/i2_missing_corner/fast/summary.txt; run i2_missing_corner
base i3_empty_summary; : > $W/i3_empty_summary/slow/summary.txt; : > $W/i3_empty_summary/fast/summary.txt; run i3_empty_summary
base i4_no_B_field; for c in slow fast; do sed -i -E 's/; B gate rows [0-9]+ \([^)]*\)//' $W/i4_no_B_field/$c/summary.txt; done; run i4_no_B_field
base i5a_nan_gate_count; sed -i -E 's/; B gate rows 0 \(-\)/; B gate rows nan (-)/' $W/i5a_nan_gate_count/slow/summary.txt; run i5a_nan_gate_count
base i5b_nan_bdip; jd i5b_nan_bdip 2 "8=nan"; run i5b_nan_bdip
base i5c_nan_bslow; jd i5c_nan_bslow 2 "5=nan"; run i5c_nan_bslow
base i5d_nan_worst; sed -i -E 's/\(b\) ([0-9]+) \(worst [^)]*\)/(b) \1 (worst nan)/' $W/i5d_nan_worst/slow/summary.txt; run i5d_nan_worst
base i6_joindip_crash; echo 1 > $W/i6_joindip_crash/joindip.rc; echo "signoff_joindip: x has no aj_dip" > $W/i6_joindip_crash/joindip.log; rm -f $W/i6_joindip_crash/joindip.tsv; run i6_joindip_crash
base i7_dip_failclosed; jd i7_dip_failclosed 2 "2=;7=;8=;9=FAIL;10=FAIL;17=no dip record at FAST (planted)"; run i7_dip_failclosed
base i8_dip_neg_slow; jd i8_dip_neg_slow 2 "2=105;5=100;6=200;7=-5;8=-5;9=FAIL;10=FAIL"; run i8_dip_neg_slow
base i9_min_exit2; sed -i -E 's/audit exits min \[([0-9]+), /audit exits min [2, /' $W/i9_min_exit2/slow/summary.txt; run i9_min_exit2
base i10_zero_rows; sed -i -E 's/^fast: [0-9]+ gating rows/fast: 0 gating rows/' $W/i10_zero_rows/fast/summary.txt; run i10_zero_rows
base i11_joindip_empty; head -1 $W/i11_joindip_empty/joindip.tsv > $W/t && mv $W/t $W/i11_joindip_empty/joindip.tsv; run i11_joindip_empty
base i12_no_joindip_rc; rm -f $W/i12_no_joindip_rc/joindip.rc; run i12_no_joindip_rc
base i13_gate_tsv_missing_N0; rm -f $W/i13_gate_tsv_missing_N0/slow/slow_gate.tsv; run i13_gate_tsv_missing_N0
base i14_gate_tsv_rows_N0; printf 'A\t-50\tA bridge_i.udut.x\tplanted\n' >> $W/i14_gate_tsv_rows_N0/slow/slow_gate.tsv; run i14_gate_tsv_rows_N0
base i15_twin_exit_None; sed -i -E 's/twin \[([0-9]+), ([0-9]+), ([0-9]+)\]/twin [\1, \2, None]/' $W/i15_twin_exit_None/slow/summary.txt; run i15_twin_exit_None
