#!/usr/bin/env bash
# run.sh FIRST LAST T OUT JOBS -- one.sh over seeds FIRST..LAST, JOBS at a time; OUT gets one line per seed (sorted).
set -u
HERE=$(cd "$(dirname "$0")" && pwd)
F=$1; L=$2; T=$3; OUT=$4; J=${5:-8}; WD=${WD:-/tmp/pfw}
mkdir -p "$WD"
seq "$F" "$L" | xargs -P "$J" -I{} bash "$HERE/one.sh" {} "$T" "$WD" | sort -n > "$OUT"
