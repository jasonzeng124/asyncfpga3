#!/usr/bin/env bash
# snapw.sh SD OUT STOPFILE -- lfsr helper: copy the sizer dir SD's round-common files (dip.tsv, race_lines.txt) into OUT on
# each change (every 0.3 s), numbered, with an index of the round dirs and status files present then; ends when STOPFILE
# exists (or after 3 h).
SD=$1; OUT=$2; STOP=$3; mkdir -p $OUT; n=0; declare -A last
end=$(( $(date +%s) + 10800 ))
while [ ! -e "$STOP" ] && [ $(date +%s) -lt $end ]; do
  for f in dip.tsv race_lines.txt; do
    [ -f "$SD/$f" ] || continue
    m=$(md5sum < "$SD/$f" | cut -c1-32)
    if [ "${last[$f]:-}" != "$m" ]; then
      last[$f]=$m; n=$((n + 1)); cp "$SD/$f" "$OUT/$(printf %03d $n)_$f"
      echo "$(printf %03d $n) $(date -u +%T) $f $m rounds=$(cd "$SD" && ls -d r* 2>/dev/null | tr '\n' ,) status=$(cd "$SD" && ls r*/status.txt 2>/dev/null | cut -d/ -f1 | tr '\n' ,)" >> "$OUT/index.txt"
    fi
  done
  sleep 0.3
done
