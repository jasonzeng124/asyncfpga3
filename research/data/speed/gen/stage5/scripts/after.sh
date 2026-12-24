#!/bin/bash
# after.sh FILE PATTERN -- cmd...: wait until FILE contains a line matching PATTERN, then run cmd
F=$1; P=$2; shift 3
until grep -q "$P" "$F" 2>/dev/null; do sleep 5; done
exec "$@"
