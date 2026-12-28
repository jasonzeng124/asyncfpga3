#!/bin/bash
# dynsta_loop.sh TREE -- land341b (re-made 12-23 after the requeue): route_body.sh's dynsta patch loop (present / applied /
# neither), under LC_ALL=C (the order route_body.sh has with dynwave's LC_ALL part), on a CLEAN COPY of the files the
# tree's research/data/static/patches/dynsta/*.patch target (the tree itself is not touched). Prints
# "N A M P k F:names set <md5-12 of cat *.patch>" -- the set md5 = route_body.sh's PMD5 (the patches= field).
set -uo pipefail
export LC_ALL=C
TR=$(cd "$1" && pwd); PS=research/data/static/patches/dynsta
C=$(mktemp -d /tmp/bot/tmp/l341b/dl.XXXXXX); mkdir -p $C/$PS; cp $TR/$PS/*.patch $C/$PS/
for f in $(grep -h '^+++ b/' $TR/$PS/*.patch | sed 's|^+++ b/||' | sort -u); do
  [ -f $TR/$f ] && { mkdir -p $C/$(dirname $f); cp -p $TR/$f $C/$f; }
done
cd $C; a=0; pr=0; nf=0; fl=""
for p in $PS/*.patch; do
  if git apply -R --check "$p" 2> /dev/null; then pr=$((pr+1))
  elif git apply --check "$p" 2> /dev/null && git apply "$p"; then a=$((a+1))
  else nf=$((nf+1)); fl="$fl F:$(basename $p)"; fi
done
echo "$a A $pr P $nf F$fl set $(cat $PS/*.patch | md5sum | cut -c1-12)"
cd /; rm -rf $C
