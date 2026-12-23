#!/usr/bin/env bash
# chk.sh <file.lean>: elaborate one file against /tmp/bot/t272/f/proj (Signoff modules built there); print errors,
# sorry warnings and `#print axioms` output; exit 1 on any error.
f=$(readlink -f "$1"); cd /tmp/bot/t272/f/proj
export PATH=$HOME/.elan/toolchains/leanprover--lean4---v4.35.0/bin:$PATH
out=$(LEAN_NUM_THREADS=1 timeout 1200 lake env lean "$f" 2>&1); rc=$?
echo "$out" | grep -E "error|sorry|axioms|depends on" | grep -v "module system" | head -40
if [ $rc -ne 0 ] || echo "$out" | grep -qE "(^|: )error"; then echo "RESULT FAIL $1 (rc=$rc)"; exit 1; else echo "RESULT OK $1"; fi
