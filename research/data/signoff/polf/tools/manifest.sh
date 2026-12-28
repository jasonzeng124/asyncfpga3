#!/bin/bash
# manifest.sh DIR DESCFILE -- MANIFEST.txt for DIR: path, md5, description (from DESCFILE: "path<TAB>description" lines;
# a directory prefix ending in / describes every file below it that has no line of its own).
D=$1; F=$2
cd "$D" || exit 1
{
  echo "# MANIFEST of helpers/polf/keep (path, md5, what it is); written $(date -u +%FT%TZ)"
  find . -type f ! -name MANIFEST.txt | sed 's|^\./||' | sort | while read -r p; do
    m=$(md5sum "$p" | cut -c1-32)
    d=$(awk -F'\t' -v p="$p" '$1==p {print $2; exit}' "$F")
    if [ -z "$d" ]; then
      d=$(awk -F'\t' -v p="$p" 'substr($1,length($1))=="/" && index(p,$1)==1 {print $2; exit}' "$F")
    fi
    printf '%s\t%s\t%s\n' "$p" "$m" "${d:-?}"
  done
} > MANIFEST.txt
grep -c $'\t?$' MANIFEST.txt
