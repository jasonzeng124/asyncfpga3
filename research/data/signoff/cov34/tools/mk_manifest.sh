#!/usr/bin/env bash
# mk_manifest.sh -- keep/MANIFEST.txt: every file under keep/ with its md5 (8) and what it is (scripts/manifest_desc.txt:
# "<path glob> <tab> <description>", first match wins; a file with no description is listed as "(undescribed)").
K=/orcd/scratch/orcd/012/zjason/afpga/shared/helpers/cov34/keep; D=/tmp/bot/tmp/cov34/scripts/manifest_desc.txt
cd $K || exit 1
{ echo "# cov34 keep/ manifest, $(date -u +%FT%TZ): <path> <md5 8> <what>"
  find . -type f ! -name MANIFEST.txt | sed 's|^\./||' | LC_ALL=C sort | while read -r f; do
    desc="(undescribed)"
    while IFS=$'\t' read -r g d; do [ -z "$g" ] && continue; case "$f" in $g) desc=$d; break;; esac; done < $D
    printf '%s %s %s\n' "$f" "$(md5sum < "$f" | cut -c1-8)" "$desc"
  done; } > MANIFEST.txt
grep -c . MANIFEST.txt; grep -c undescribed MANIFEST.txt
