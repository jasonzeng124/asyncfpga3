#!/usr/bin/env bash
# threeway.sh NAME VVP_LOG CVC_LOG GEN_LOG -- one row: the three run.logs, each through norm_log.py (simulator banners only),
# compared as whole files. Prints: NAME | lines | vvp=gen (raw bytes too) | vvp=cvc | cvc=gen | first differing line if any.
# Last column: the same three as MULTISETS (each log sorted): CVC's order of lines printed in one ps (two RAMs' VIOLATION
# lines) is its own, so where in-order differs, the multiset says whether the CONTENT agrees (stage-4 RAM-clock controls).
set -uo pipefail
S=$(cd "$(dirname "$0")" && pwd); N=$1; V=$2; C=$3; G=$4; T=$(mktemp -d "${TMPDIR:-/tmp}/tw.XXXXXX"); trap 'rm -rf "$T"' EXIT
for x in V C G; do eval f=\$$x; [ -s "$f" ] || { echo "$N | missing $x log $f"; exit 1; }; python3 -I "$S/norm_log.py" "$f" > "$T/$x"; done
eq() { cmp -s "$T/$1" "$T/$2" && echo SAME || echo "DIFF@$(cmp "$T/$1" "$T/$2" 2>&1 | sed -n 's/.*line \([0-9]*\).*/\1/p')"; }
for x in V C G; do sort "$T/$x" > "$T/s$x"; done
ms() { cmp -s "$T/s$1" "$T/s$2" && echo SAME || echo "DIFF($(diff "$T/s$1" "$T/s$2" | grep -c '^<')/$(diff "$T/s$1" "$T/s$2" | grep -c '^>'))"; }
raw=$(cmp -s "$V" "$G" && echo "bytes-same" || echo "bytes-differ")
echo "$N | lines $(wc -l < "$T/V") | vvp=gen $(eq V G) ($raw) | vvp=cvc $(eq V C) | cvc=gen $(eq C G) | bench lines $(grep -cE '^(BENCH|RUNT|MEMPORT|RAMB18 |DYN)' "$T/V") | md5 $(md5sum < "$T/V" | cut -c1-8) | multiset vvp=gen $(ms V G) vvp=cvc $(ms V C) cvc=gen $(ms C G)"
