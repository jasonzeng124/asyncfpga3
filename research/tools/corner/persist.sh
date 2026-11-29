#!/usr/bin/env bash
# persist.sh restore|sync|loop OUTROOT NAME -- keep the corner restatement's small results on $SHARED, which outlives the
# cluster job's /tmp.  A requeue wipes /tmp without warning (2026-11-29: twice in two hours, and each time the local
# corner runs of research/tools/corner/launch.sh were lost with it).  Only result files are kept, never route builds:
#   ours:      rows_*.tsv, rows_skip.tsv, *.done, pc/*.out (P per route and corner), bq/*.rebuild.txt (the rebuild's
#              own OK line and md5s), and the same under fit/;
#   Dynamatic: dyn/*.tsv (one row per seed), dyn/work/K/route/sta_*.json and xray_*.log (the timed critical paths).
#   restore  $SHARED/local_corner/NAME -> OUTROOT; rows that say REBUILD-FAILED are dropped, so that the route is tried
#            again (a kill mid-rebuild writes one; a real failure just fails again), and a Dynamatic kernel whose run did
#            not end (no dyn/K.done, which launch.sh writes when dyn_corner.sh exits 0) is dropped and runs again.
#   sync     OUTROOT -> $SHARED/local_corner/NAME (rsync, small files only).
#   loop     sync every ${PERSIST_EVERY:-120} s until killed.
set -uo pipefail
ACT=$1; OR=$2; NAME=$3
R=$(cd "$(dirname "$0")/../../.." && pwd)
[ -n "${SHARED:-}" ] && [ -d "$SHARED" ] || { echo "persist: no \$SHARED"; exit 2; }
S=$SHARED/local_corner/$NAME
mkdir -p "$S" "$OR"
INC=(--include='*/' --include='rows_*.tsv' --include='rows_*.tsv.done' --include='rows_skip.tsv' --include='pc/*.out'
     --include='bq/*.rebuild.txt' --include='dyn/*.tsv' --include='dyn/*.done' --include='dyn/work/*/route/sta_*.json'
     --include='dyn/work/*/route/xray_*.log' --include='lists/*.txt' --exclude='*' --prune-empty-dirs)
case $ACT in
  sync) rsync -a "${INC[@]}" "$OR/" "$S/";;
  loop) while :; do rsync -a "${INC[@]}" "$OR/" "$S/" 2>/dev/null; sleep "${PERSIST_EVERY:-120}"; done;;
  restore)
    rsync -a "${INC[@]}" "$S/" "$OR/"
    for f in "$OR"/rows_[0-9]*.tsv "$OR"/fit/rows_[0-9]*.tsv; do
      [ -f "$f" ] || continue
      n=$(grep -c 'REBUILD-FAILED' "$f"); [ "$n" -gt 0 ] && echo "persist: $f: $n REBUILD-FAILED row(s) dropped"
      grep -v 'REBUILD-FAILED' "$f" > "$f.tmp"; mv "$f.tmp" "$f"
    done
    rm -f "$OR"/rows_*.tsv.done "$OR"/fit/rows_*.tsv.done "$OR"/dyn/ALL.done
    for f in "$OR"/dyn/*.tsv; do
      [ -f "$f" ] || continue; k=$(basename "$f" .tsv)
      [ -f "$OR/dyn/$k.done" ] || { echo "persist: dyn $k unfinished ($(grep -cP "^\Q$k\E\t[0-9]+\t" "$f") seed rows), dropped"; rm -f "$f"; }
    done
    echo "persist: restored from $S: $(cat "$OR"/rows_[0-9]*.tsv 2>/dev/null | wc -l) route rows, $(cat "$OR"/fit/rows_[0-9]*.tsv 2>/dev/null | wc -l) fit rows, $(ls "$OR"/dyn/*.tsv 2>/dev/null | wc -l) Dynamatic kernels";;
  *) echo "persist.sh restore|sync|loop OUTROOT NAME"; exit 2;;
esac
