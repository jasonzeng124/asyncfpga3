#!/bin/bash
# mkmanifest.sh -- keep/MANIFEST.txt: path md5 what (what from keep/WHAT.tsv: path<TAB>what; else "-")
K=$SHARED/helpers/dynbuf4/keep; cd $K
{ echo "# MANIFEST helper dynbuf4 keep/ -- path  md5  what ($(date -u +%FT%TZ))"
  find . -type f ! -name MANIFEST.txt ! -name WHAT.tsv | sed 's|^\./||' | sort | while read f; do
    w=$(awk -F'\t' -v f="$f" '$1 == f {print $2}' WHAT.tsv 2>/dev/null)
    [ -z "$w" ] && w=$(awk -F'\t' -v f="$f" 'index(f, $1) == 1 && $1 ~ /\/$/ {print $2}' WHAT.tsv 2>/dev/null | head -1)
    echo "$f  $(md5sum < "$f" | cut -c1-32)  ${w:--}"; done; } > MANIFEST.txt
wc -l MANIFEST.txt
