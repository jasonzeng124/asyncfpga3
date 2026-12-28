#!/usr/bin/env bash
# mkarm.sh ARM BASE_TREE [REL=SRC ...] -- a tree of symlinks to BASE_TREE, with each REL (a path under the tree) replaced by
# SRC (a file, copied) or removed (SRC = -). For running a test against another version of a few files.
set -euo pipefail
A=$1 B=$2; shift 2
rm -rf "$A"; mkdir -p "$A"
link() {   # link DIR_IN_ARM DIR_IN_BASE: symlink every entry
  for f in "$2"/* "$2"/.git; do [ -e "$f" ] || continue; ln -s "$f" "$1/$(basename "$f")"; done; }
link "$A" "$B"
for kv in "$@"; do
  rel=${kv%%=*} src=${kv#*=}
  # materialise every ancestor directory of rel as a real dir of symlinks
  p=""; IFS=/ read -ra parts <<< "$(dirname "$rel")"
  for d in "${parts[@]}"; do
    [ "$d" = . ] && continue
    p=${p:+$p/}$d
    if [ -L "$A/$p" ]; then rm "$A/$p"; mkdir "$A/$p"; [ -d "$B/$p" ] && link "$A/$p" "$B/$p"; fi
    mkdir -p "$A/$p"
  done
  rm -f "$A/$rel"
  [ "$src" = - ] || cp "$src" "$A/$rel"
done
