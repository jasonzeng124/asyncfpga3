#!/bin/bash
#CLUSTER array=1 cores=1 mem=2G time=90
# npnr housekeeping (PROGRAM 2026-12-02, Engaging's file limit): pack each finished npnr state folder on $SHARED into one
# .tar beside it and remove the folder: state_np_ab_* (flow v14 A/B campaign, finished 11-30, ~45k files) and this week's
# race A/B states (state_npre, state_npre_b, state_npre_c; finished 12-06). Nothing reads them: their results are on
# claude/cluster. A tar that does not list back completely leaves its folder in place. Writes counts only.
set -uo pipefail
{
  echo "files under SHARED/state_np* before: $(find "$SHARED" -maxdepth 1 -name 'state_np*' -type d -exec find {} -type f \; 2>/dev/null | wc -l)"
  for d in "$SHARED"/state_np_ab_* "$SHARED"/state_npre "$SHARED"/state_npre_b "$SHARED"/state_npre_c; do
    [ -d "$d" ] || continue
    b=$(basename "$d"); n=$(find "$d" -type f | wc -l)
    if tar -cf "$SHARED/$b.tar.part" -C "$SHARED" "$b" && [ "$(tar -tf "$SHARED/$b.tar.part" | grep -vc '/$')" -ge "$n" ]; then
      mv "$SHARED/$b.tar.part" "$SHARED/$b.tar" && rm -rf "$d" && echo "packed $b: $n files -> $b.tar"
    else
      rm -f "$SHARED/$b.tar.part"; echo "KEPT $b ($n files): tar failed or incomplete"
    fi
  done
  echo "files under SHARED/state_np* after: $(find "$SHARED" -maxdepth 1 -name 'state_np*' -type d -exec find {} -type f \; 2>/dev/null | wc -l)"
} > "$OUT/pack.txt" 2>&1
cat "$OUT/pack.txt"
exit 0
