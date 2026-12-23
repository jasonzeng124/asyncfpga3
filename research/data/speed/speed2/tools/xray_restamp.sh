#!/bin/bash
# xray_restamp.sh [--fix] [NAME...] -- find routed-file cache entries (rcache.py, $RCACHE_DIR else $SHARED/rcache) whose
# r/xray.sdf was made by pre-0647ce6577 xray_delay.py code (no "/* FAST_MAX n */" comment) but is stamped with THIS
# checkout's cells/gls/fid md5 (r/xray_tool.txt): BUILD-pinned fills by board_rebuild.sh before speed2's fix.  A hit
# trusts the stamp and keeps that file.  --fix re-stamps such an entry's r/xray_tool.txt ("restamped-no-FAST_MAX-<old>"),
# so the next hit's board_rebuild.sh sees other code, makes r/xray.sdf again with this checkout's code and updates the
# entry (its own path: "r/xray.sdf made again, entry updated").  The route's members are not touched.  Run from a
# checkout at the code the hits will use.  One line per entry: OK / BAD / FIXED / SKIP (no r/xray.sdf) / ERROR.
set -uo pipefail
R=$(git rev-parse --show-toplevel) || exit 1; cd "$R" || exit 1
RC=research/tools/rcache/rcache.py
FIX=0; [ "${1:-}" = --fix ] && { FIX=1; shift; }
D=${RCACHE_DIR:-${SHARED:?}/rcache}
XT=$(cat cells/gls/fid/*.py 2>/dev/null | md5sum | cut -c1-16)
T=$(mktemp -d "${TMPDIR:-/tmp}/xrs.XXXXXX") || exit 1; trap 'rm -rf "$T"' EXIT
NAMES=("$@"); [ ${#NAMES[@]} -gt 0 ] || NAMES=($(cd "$D" && ls -- o_*.rc 2>/dev/null | sed 's/\.rc$//'))
n=0; bad=0
for N in "${NAMES[@]}"; do
  n=$((n+1)); rm -f "$T"/x.sdf "$T"/x.txt
  if ! RCACHE_DIR=$D python3 "$RC" get "$N" "r/xray.sdf=$T/x.sdf" "r/xray_tool.txt=$T/x.txt" > "$T/get.txt" 2>&1; then
    [ -f "$T/x.sdf" ] || { echo "SKIP  $N ($(tail -1 "$T/get.txt" | cut -c1-100))"; continue; }
  fi
  st=$(cat "$T/x.txt" 2>/dev/null); c=$(grep -c 'FAST_MAX' "$T/x.sdf" 2>/dev/null)
  if [ "$st" = "$XT" ] && [ "${c:-0}" = 0 ]; then
    bad=$((bad+1))
    if [ $FIX = 1 ]; then
      echo "restamped-no-FAST_MAX-$st" > "$T/new.txt"
      RCACHE_DIR=$D python3 "$RC" addfile "$N" "r/xray_tool.txt=$T/new.txt" > "$T/add.txt" 2>&1 \
        && echo "FIXED $N (stamp $st, 0 FAST_MAX comments)" || echo "ERROR $N addfile: $(tail -1 "$T/add.txt" | cut -c1-100)"
    else echo "BAD   $N (stamp $st = this code, 0 FAST_MAX comments)"; fi
  else echo "OK    $N (stamp ${st:-none}, $c FAST_MAX comments)"; fi
done
echo "# $n entries, $bad with this code's stamp and no FAST_MAX comment (code $XT, dir ${D/#$SHARED/\$SHARED})"
