#!/bin/bash
# mkpatch.sh BASETREE NEWTREE FILE... -- a `git apply` patch taking BASETREE's FILEs to NEWTREE's (paths repo-relative)
set -uo pipefail
B=$1; N=$2; shift 2
for f in "$@"; do
  diff -u --label "a/$f" --label "b/$f" "$B/$f" "$N/$f"
done
exit 0
