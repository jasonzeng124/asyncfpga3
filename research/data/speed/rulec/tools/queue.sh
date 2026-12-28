#!/bin/bash
# queue.sh LISTFILE -- gen_round.sh for each line (NAME SRC KIND NEXTPNR NOTE...), one after another
while read -r n s k np note; do [[ -z "$n" || $n == \#* ]] && continue
  /tmp/bot/tmp/rulepar/corpus/gen_round.sh "$n" "$s" "$k" "$np" "$note"; done < "$1"
