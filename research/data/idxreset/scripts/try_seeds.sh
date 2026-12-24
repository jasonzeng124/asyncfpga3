#!/bin/bash
# try_seeds.sh TAG DRAWS SPEC... -- build_draw.sh on each spec in turn until one builds (its rebuild rc=0)
WD=$SHARED/helpers/idxreset; TAG=$1; DRAWS=$2; shift 2
for sp in "$@"; do
  mv "$WD/out_$TAG" "$WD/out_${TAG}_prev_$(date -u +%H%M%S)" 2>/dev/null
  "$WD/scripts/build_draw.sh" "$TAG" "$sp" "$DRAWS"
  grep -q "^rebuild rc=0" "$WD/out_$TAG/log.txt" && exit 0
done
exit 1
