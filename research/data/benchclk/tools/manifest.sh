#!/bin/bash
# manifest.sh DIR: one line per file under DIR (except MANIFEST.txt): md5 path description (from DESC file lines "path<TAB>text")
D=$1; DESC=$2
cd "$D" || exit 1
{ echo "# keep/ of helper benchclk ($(date -u +%FT%TZ)); md5 (first 12) path description"
  find . -type f ! -name MANIFEST.txt | sed 's|^\./||' | sort | while read -r f; do
    d=$(awk -F'\t' -v f="$f" '$1 == f {print $2}' "$DESC")
    [ -n "$d" ] || d=$(awk -F'\t' -v f="$f" 'index(f, $1) == 1 && substr($1, length($1)) == "/" {print $2}' "$DESC" | head -1)
    printf "%s  %s  %s\n" "$(md5sum < "$f" | cut -c1-12)" "$f" "$d"
  done; } > MANIFEST.txt
