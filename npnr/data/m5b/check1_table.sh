#!/usr/bin/env bash
# check1_table.sh -- M5b check 1 as markdown rows: per job, the harness semantics (runs/m5b/rc, and rcA for the memory
# rounds against the A115 references) and the flow build (fl / flA) against research's Python; flowdiff_m5b.py's summary
D=$HOME/dev2/proj/afpga-npnr/runs/m5b
row() {  # row DIR ID REFNAME
  f=$D/$1/$2/cmp.txt; [ -f "$f" ] || { echo "| $2 | $3 | $1 | (not run) | | | |"; return; }
  o=$(grep -m1 -oE "OUTCOME=\S+( \S+\))? EXACT=\S+" "$f" | sed 's/EXACT=DIFF:.*/EXACT=DIFF/')
  vr=$(grep -oE "0.20 VERIFY=\S+ DEPS=\S+ ; 0.31 VERIFY=\S+ DEPS=\S+" "$f" | head -1 | sed 's/ DEPS=[^ ]*//g; s/ ; /, /')
  v=$(grep -c "VERDICT .* SAME" "$f"); t=$(cat $D/$1/$2/time_*.txt | awk '{s+=$2} END {printf "%.0f", s}')
  echo "| $2 | $3 | $1 | ${o#OUTCOME=} | $vr | $v/2 | $t s |"
}
echo "| job | reference | run | outcome, exact files | verify rows | verdict.tsv byte-equal | rulec wall (both bands) |"
echo "|---|---|---|---|---|---|---|"
for id in $(awk '{print $1}' $HOME/dev2/proj/afpga-npnr/scratch/m5b/jobs.txt); do
  row rc $id f095e385ee
  case $id in tm_*) row rcA $id a3cb05fa07 ;; esac
done
for id in $(awk '{print $1}' $HOME/dev2/proj/afpga-npnr/scratch/m5b/jobs.txt); do
  row fl $id f095e385ee
  case $id in tm_*) row flA $id a3cb05fa07 ;; esac
done
