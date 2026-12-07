#!/bin/bash
#CLUSTER array=1 cores=1 mem=2G time=60
# npnr retention (owner 12-07, through infra: bounded storage, "O(1) (or maybe O(log t)) rather than O(t)"; the farm
# README: keep $SHARED small). Deletes what npnr keeps on $SHARED that nothing reads any more, and prints the footprint
# before and after. Every request's results are on claude/cluster; research's requests and the board queue read none of
# these (git grep on claude/research, 12-07).
#  - state_np*.tar: the packed state of finished A/Bs (np_pack_states, 12-06). State folders without .tar are left alone.
#  - npnr/tc/*: shadow toolchains of nextpnr variants, except a18 (adopted; this branch's control). a19 was dropped 12-07.
#  - npnr/tmpl/: flow v14 templates (last used 11-30).
# Writes sizes and relative names only.
set -uo pipefail
foot() {
  echo "== $1"
  for p in "$SHARED"/state_np* "$SHARED"/npnr/* "$SHARED"/npnr/tc/*; do
    [ -e "$p" ] || continue
    echo "$(du -sm "$p" | cut -f1) MB $(find "$p" -type f | wc -l) files ${p#"$SHARED"/}"
  done
  echo "total MB (state_np* + npnr): $(du -smc "$SHARED"/state_np* "$SHARED"/npnr 2>/dev/null | tail -1 | cut -f1)"
}
{
  foot before
  for p in "$SHARED"/state_np*.tar; do [ -f "$p" ] && rm -f "$p" && echo "deleted ${p#"$SHARED"/}"; done
  for p in "$SHARED"/npnr/tc/*; do
    b=$(basename "$p"); [ "$b" = a18 ] && continue
    [ -d "$p" ] && rm -rf "$p" && echo "deleted npnr/tc/$b"
  done
  [ -d "$SHARED/npnr/tmpl" ] && rm -rf "$SHARED/npnr/tmpl" && echo "deleted npnr/tmpl"
  foot after
} > "$OUT/retention.txt" 2>&1
cat "$OUT/retention.txt"
exit 0
