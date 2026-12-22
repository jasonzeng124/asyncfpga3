#!/bin/bash
# keep_evidence.sh SRC_CA NAME -- copy one rule-rerun dir's small outputs into keep/evidence/NAME (lines.tsv,
# negative_sized.tsv, sizes.vh, report.txt per rule_<band>_<arm>; ca_*.txt; done.txt; ACKCUT digest of each
# non-ctl arm's CA_DEBUG_FOREIGN log).
src=$1; dst=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/ackscan/keep/evidence/$2; mkdir -p $dst
cp $src/done.txt $src/ca_*.txt $dst/
for r in $src/rule_*; do b=$(basename $r); mkdir -p $dst/$b; cp $r/lines.tsv $r/negative_sized.tsv $r/sizes.vh $r/report.txt $dst/$b/; done
for f in $src/foreign_*.log; do b=$(basename $f .log); case $b in *_ctl) continue;; esac
  { echo "# ACKCUT lines where a cut applied (all others: 'no ack site (through storage only)'), counts:"
    grep ACKCUT $f | grep -v "no ack site" | cut -d: -f1 | sort | uniq -c
    echo "# first 20 such lines:"; grep ACKCUT $f | grep -v "no ack site" | head -20; } > $dst/${b}_ackcut.txt; done
