#!/usr/bin/env bash
# prune_lane.sh DIR... -- a finished lane's bulk goes once its summary rows exist (afpga 12-23: runs/ under ~20 GB).
# For each DIR (a lane folder under runs/<campaign>/, e.g. runs/m5b/cl_fA):
#   - refuses unless DIR/info.txt has the lane's "lane rc=" line (the summary rows are written);
#   - skips DIR if DIR/KEEP exists (a route kept whole as a test input, e.g. for a rule re-run on its round files);
#   - writes DIR/outputs.md5: md5 and size of every .json / .sdf / .bit / .fasm / *arcs.tsv under DIR, so routes stay comparable;
#   - deletes the .json / .sdf / .bit and the rounds' arcs.tsv dumps (rebuildable); other TSVs, logs, status and fasm stay;
#   - removes the lane's repo checkouts (DIR/**/wt/vb_*) with git worktree remove --force, never rm.
# Prints one line per DIR: MB before and after.
set -uo pipefail
rc=0
for O in "$@"; do
  O=$(readlink -f "$O")
  case "$O" in */afpga-npnr/runs/*/*) ;; *) echo "prune_lane: $O is not a lane under runs/<campaign>/: refused"; rc=1; continue;; esac
  [ -f "$O/KEEP" ] && { echo "prune_lane: $O has KEEP: skipped"; continue; }
  grep -q "lane rc=" "$O/info.txt" 2>/dev/null || { echo "prune_lane: $O has no 'lane rc=' in info.txt: refused"; rc=1; continue; }
  b=$(du -sm "$O" | cut -f1)
  for W in $(find "$O" -maxdepth 4 -path '*/wt/vb_*' -type d -prune 2>/dev/null); do
    C=$(git -C "$W" rev-parse --path-format=absolute --git-common-dir 2>/dev/null) || continue
    git -C "$(dirname "$C")" worktree remove --force "$W" || { echo "prune_lane: worktree remove FAILED for $W"; rc=1; }
  done
  find "$O" -type f \( -name '*.json' -o -name '*.sdf' -o -name '*.bit' -o -name '*.fasm' -o -name '*arcs.tsv' \) -printf '%P\t%s\n' 2>/dev/null | sort |
    while IFS=$'\t' read -r p s; do printf '%s  %s  %s\n' "$(md5sum < "$O/$p" | cut -c1-32)" "$s" "$p"; done >> "$O/outputs.md5"
  find "$O" -type f \( -name '*.json' -o -name '*.sdf' -o -name '*.bit' -o -name '*arcs.tsv' \) -delete
  echo "prune_lane: $O $b MB -> $(du -sm "$O" | cut -f1) MB"
done
exit $rc
