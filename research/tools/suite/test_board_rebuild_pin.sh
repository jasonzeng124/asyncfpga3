#!/usr/bin/env bash
# test_board_rebuild_pin.sh SPEC -- board_rebuild.sh's BUILD / PIN refusals (helper repro, 2026-12-23).
# SPEC: a spec with BUILD and PIN (research/tools/suite/pin_spec.py --write) whose route has an entry in the routed-file
# cache ($RCACHE_DIR, else $SHARED/rcache).  The entry is copied into a private cache dir first: nothing here writes the
# shared cache, and nothing is routed.
#   CONTROL  SPEC as it is                                   -> exit 0, "seed S OK" (cache hit + every check after it)
#   NEG 1    PIN mlir one hex digit off                      -> exit 1, "REFUSED: no handshake MLIR with the pinned md5"
#   NEG 2    SIZES = a copy with one more line               -> exit 1, "REFUSED: SIZES"
#   NEG 3    TRIMS = a copy with one more line (or a file where the spec pins none) -> exit 1, "REFUSED: TRIMS"
#   NEG 4    PIN npnr another sha                            -> exit 1, "REFUSED: $TC's nextpnr"
#   NEG 5    BUILD a commit that is not in the clone         -> exit 1, "REFUSED: BUILD"
#   NEG 6    the spec's MLIR = a copy with one more line     -> exit 1, "REFUSED: no handshake MLIR" (MLIR=path specs)
# Each NEG must also leave no build log and no cache read (refused before both).  Prints PASS/FAIL per case; exit 0 iff
# every case is as stated.  Work files: build/pin_test/ (untracked) and a temp dir.
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd); SPEC=$(readlink -f "$1"); cd "$R"
get() { sed -n "s/^$1=//p" "$2" | head -1; }
K=$(get K "$SPEC"); S=$(get SEED "$SPEC"); Z=$(get SIZES "$SPEC"); TR=$(get TRIMS "$SPEC"); M=$(get MLIR "$SPEC")
[ -n "$(get BUILD "$SPEC")" ] && [ -n "$(get PIN "$SPEC")" ] || { echo "test: $SPEC has no BUILD / PIN"; exit 2; }
T=$(mktemp -d "${TMPDIR:-/tmp}/pintest.XXXXXX"); P=build/pin_test; rm -rf "$P"; mkdir -p "$P"
export RCACHE_DIR_SRC=${RCACHE_DIR:-${SHARED:-}/rcache}; export RCACHE_DIR=$T/rc BQ_RUNS=$T/runs BQ_LANE=pintest
export BQ_FASM_REPORT=1   # as kw_task.sh / ship_bit.sh run it: a spec with the placeholder FASM 00000000 is checked by its sdf
mkdir -p "$RCACHE_DIR"
NAME=$(python3 research/tools/rcache/rcache.py key-ours "$SPEC" 2>/dev/null | tail -1)
[ -f "$RCACHE_DIR_SRC/$NAME.rc" ] || { echo "test: no cache entry $NAME in $RCACHE_DIR_SRC (pick a cached route)"; exit 2; }
cp "$RCACHE_DIR_SRC/$NAME.rc" "$RCACHE_DIR/"
fails=0
run() {   # run CASE SPECFILE WANT_EXIT WANT_TEXT
  local c=$1 f=$2 we=$3 wt=$4 out rc t0 nb
  rm -rf "$BQ_RUNS"; t0=$(date +%s)
  out=$(research/tools/suite/board_rebuild.sh "$f" 2>&1); rc=$?
  nb=$(ls "$BQ_RUNS"/*.build.txt "$BQ_RUNS"/*.rcache.txt 2>/dev/null | wc -l)
  if [ "$rc" = "$we" ] && echo "$out" | grep -qF -- "$wt" && { [ "$we" = 0 ] || [ "$nb" = 0 ]; }; then
    echo "PASS $c (exit $rc, $(( $(date +%s) - t0 )) s): $(echo "$out" | tail -1 | cut -c1-170)"
  else
    echo "FAIL $c (exit $rc, want $we; build/cache files $nb): $(echo "$out" | tail -2 | tr '\n' ' ' | cut -c1-250)"; fails=$((fails + 1))
  fi
}
mk() { sed "$2" "$SPEC" > "$P/$1.spec"; echo "$P/$1.spec"; }
run CONTROL "$SPEC" 0 "board_rebuild: $K seed $S OK"
pm=$(get PIN "$SPEC" | sed -n 's/.*mlir:\([0-9a-f]*\).*/\1/p'); pm2=$(echo "$pm" | tr '0-9a-f' '1-9a-f0')
run "NEG 1 (PIN mlir $pm -> $pm2)" "$(mk n1 "s/mlir:$pm/mlir:$pm2/")" 1 "REFUSED: no handshake MLIR with the pinned md5"
{ cat "$Z"; echo "// pin_test: one more line"; } > "$P/sizes.vh"
run "NEG 2 (SIZES + 1 line)" "$(mk n2 "s#^SIZES=.*#SIZES=$P/sizes.vh#")" 1 "REFUSED: SIZES"
if [ "$TR" != - ] && [ -n "$TR" ]; then { cat "$TR"; echo "BD_SZ_PIN_TEST=1"; } > "$P/trims.txt"; else echo "BD_SZ_PIN_TEST=1" > "$P/trims.txt"; fi
run "NEG 3 (TRIMS altered)" "$(mk n3 "s#^TRIMS=.*#TRIMS=$P/trims.txt#")" 1 "REFUSED: TRIMS"
run "NEG 4 (PIN npnr another binary)" "$(mk n4 's/npnr:[0-9a-f]*/npnr:e5015ac1c00ecc25/')" 1 "REFUSED: \$TC's nextpnr"
run "NEG 5 (BUILD not a commit)" "$(mk n5 's/^BUILD=.*/BUILD=0123456789abcdef0123456789abcdef01234567/')" 1 "REFUSED: BUILD"
if [ "$M" != - ] && [ -n "$M" ]; then
  { git show "$(get BUILD "$SPEC"):$M" 2>/dev/null || cat "$M"; echo "// pin_test: one more line"; } > "$P/in.mlir"
  run "NEG 6 (MLIR file altered)" "$(mk n6 "s#^MLIR=.*#MLIR=$P/in.mlir#")" 1 "REFUSED: no handshake MLIR"
fi
rm -rf "$T" "$P"; git -C "$R" worktree prune
echo "test_board_rebuild_pin: $([ $fails = 0 ] && echo ALL PASS || echo "$fails FAILED")"
[ $fails = 0 ]
