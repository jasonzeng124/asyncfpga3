#!/bin/bash
# regen.sh TREE OUTROOT -- exp38.py of TREE on every dynbuf kernel/base-front (kf_base.txt), sequential
T=$1; O=$2; mkdir -p "$O"
while read kf; do k=${kf%@*}; f=${kf#*@}
  rm -rf "$O/$f@$k"
  ( cd "$T" && TMPDIR=/tmp/bot/tmp/cf timeout 600 python3 research/tools/dyn38/exp38.py "$SHARED/dyn38/$f/$k" "$k" "$O/$f@$k" ) > "$O/$f@$k.log" 2>&1
  echo "$f@$k rc $?"
done < /tmp/bot/tmp/ctlfix/kf_base.txt
