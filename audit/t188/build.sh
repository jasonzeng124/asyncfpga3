#!/bin/bash
# T188 own build, no lake, no mathlib: compile the import closure file by file into a fresh out dir.
# usage: build.sh <srcroot (formal/lean or a copy)> <outdir> module...
set -e
L=$HOME/.elan/toolchains/leanprover--lean4---v4.35.0/bin/lean
SRC=$1; OUT=$2; shift 2
mkdir -p $OUT
echo "lean: $L ($($L --version)) md5 $(md5sum < $L | cut -c1-8)"
for m in "$@"; do
  f=$SRC/$(echo $m|tr . /).lean; o=$OUT/$(echo $m|tr . /).olean
  mkdir -p $(dirname $o)
  echo "== $m  (src md5 $(md5sum < $f | cut -c1-8))"
  /usr/bin/time -f "%es %MKB" env LEAN_PATH=$OUT $L -j4 -DautoImplicit=false --root=$SRC -o $o $f
done
