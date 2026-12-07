#!/bin/bash
#CLUSTER array=1 cores=1 mem=2G time=30
# npnr retention, second pass (np_retention_1 left these): the first builds' leftovers in $SHARED/npnr -- src/ (a
# nextpnr source tree, 1.4 GB, 4491 files), nextpnr-xilinx.base, cmake.log, make.log. No request since np_build_a10
# reads them (every build clones into $RUNS/src; git grep on claude/npnr and claude/research, 12-07). Keeps npnr/tc/a18.
# Prints sizes before and after; relative names only.
set -uo pipefail
foot() { echo "== $1"; for p in "$SHARED"/npnr/*; do [ -e "$p" ] && echo "$(du -sm "$p" | cut -f1) MB $(find "$p" -type f | wc -l) files ${p#"$SHARED"/}"; done; echo "total MB npnr: $(du -sm "$SHARED/npnr" | cut -f1)"; }
{
  foot before
  for b in src nextpnr-xilinx.base cmake.log make.log; do
    [ -e "$SHARED/npnr/$b" ] && rm -rf "$SHARED/npnr/$b" && echo "deleted npnr/$b"
  done
  foot after
} > "$OUT/retention.txt" 2>&1
cat "$OUT/retention.txt"
exit 0
