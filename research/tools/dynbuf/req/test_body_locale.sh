#!/bin/bash
# test_body_locale.sh BODY [PATCH...] -- run from the root of a SCRATCH worktree (it is reset with git checkout / git clean
# after each run; never in a shared tree). Runs BODY's lines up to its PMD5= line (toolchain check, the dynsta patch loop,
# the set md5) twice, under LC_ALL=C and LC_ALL=en_US.utf8, each time on a clean tree + PATCHes (git apply: the landing
# being simulated), and compares OUT/patches.txt (the apply order) and PMD5. en_US collation ignores '_' and '.', so a body
# without its own `export LC_ALL=C` applies dyn_sta_check.patch before dyn_sta.patch and stamps another PMD5 (helper
# dynfair, 12-23). PASS = identical order and PMD5 under both locales (exit 0); FAIL = they differ (exit 1).
set -uo pipefail
BODY=$(readlink -f "$1"); shift
locale -a 2>/dev/null | grep -qx 'en_US.utf8' || { echo "no en_US.utf8 locale here: cannot test"; exit 2; }
N=$(grep -n '^PMD5=' "$BODY" | head -1 | cut -d: -f1); [ -n "$N" ] || { echo "no PMD5= line in $BODY"; exit 2; }
PRE=$(grep -n '^NAME=' "$BODY" | head -1 | cut -d: -f1)
T=$(mktemp -d); reset() { git checkout -q -- . && git clean -fdq research/tools cells; }
for L in C en_US.utf8; do
  reset; for p in "$@"; do git apply "$p" || { echo "patch $p does not apply"; exit 2; }; done
  mkdir -p "$T/$L"
  { sed -n "${PRE},${N}p" "$BODY"; echo 'echo "PMD5=$PMD5"'; } > "$T/$L/prefix.sh"
  OUT=$T/$L env LC_ALL=$L LANG=$L bash "$T/$L/prefix.sh" > "$T/$L/stdout.txt" 2>&1
  echo "LC_ALL=$L: $(grep '^PMD5=' "$T/$L/stdout.txt"), order: $(sed 's|.*/||' "$T/$L/patches.txt" | tr '\n' ' ')"
done
reset; for p in "$@"; do git apply "$p"; done
if cmp -s "$T/C/patches.txt" "$T/en_US.utf8/patches.txt" && [ "$(grep '^PMD5=' "$T/C/stdout.txt")" = "$(grep '^PMD5=' "$T/en_US.utf8/stdout.txt")" ] \
   && grep -q '^PMD5=.' "$T/C/stdout.txt"; then echo "TEST PASS: same order and PMD5 under C and en_US.utf8"; rm -rf "$T"; exit 0
else echo "TEST FAIL: order or PMD5 differs between C and en_US.utf8 (files in $T)"; exit 1; fi
