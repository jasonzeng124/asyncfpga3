#!/bin/bash
# my re-run of the default-wrapper RTL check on every non-VAL store row of the scan (226 rows, env '-'), then port B on
# the rows whose default fails; one job at a time per worker, 2 workers
S=/tmp/bot/t272/a4/scripts/rtl_only.sh
one() { # k front pb
  local k=$1 fr=$2 pb=$3
  local o=/tmp/bot/t272/a4/rtl/full/$(echo "$k-$fr-$pb" | tr '/' '_')
  if [ "$pb" = 1 ]; then WRAP38_PORTB=1 nice bash $S "$SHARED/dyn38/$fr/$k" "$k" "$o" 1 > "$o.log" 2>&1; else env -u WRAP38_PORTB nice bash $S "$SHARED/dyn38/$fr/$k" "$k" "$o" 1 > "$o.log" 2>&1; fi
  local rc=$?
  echo -e "$k\t$fr\t$pb\t$rc\t$(head -1 $o/rtl/judge.txt 2>/dev/null | grep -o 'collision=[0-9]* \|VERDICT [A-Z]*' | tr '\n' ' ')\t$(tail -1 $o.log | cut -c1-100)"
  rm -rf "$o"
}
export -f one; export S
mkdir -p /tmp/bot/t272/a4/rtl/full
grep -v '^#' /tmp/bot/t272/a4/rs/research/data/dynbuf/rtl_scan.tsv | awk -F'\t' '$4=="-" {print $1" "$3" 0"}' > /tmp/bot/t272/a4/rtl/full/jobs0.txt
xargs -P 2 -L 1 bash -c 'one "$@"' _ < /tmp/bot/t272/a4/rtl/full/jobs0.txt > /tmp/bot/t272/a4/rtl/full/res0.tsv
awk -F'\t' '$5 !~ /VERDICT PASS/ {print $1" "$2" 1"}' /tmp/bot/t272/a4/rtl/full/res0.tsv > /tmp/bot/t272/a4/rtl/full/jobs1.txt
xargs -P 2 -L 1 bash -c 'one "$@"' _ < /tmp/bot/t272/a4/rtl/full/jobs1.txt > /tmp/bot/t272/a4/rtl/full/res1.tsv
echo done
