#!/bin/bash
# rejudge_static.sh SPEC OUT [REF] [BUILD_TREE] -- re-judge ONE shipped route with THIS checkout's static rule, without
# sizing it again (PROGRAM 4.3 / 5 item 2; helper reaudit 2026-12-23).  The route is the spec's; the rule is the checkout's.
#   SPEC        the route's board spec (board_rebuild.sh's format: K, SEED, SIZES, TRIMS, MLIR, ENV, INPLACE, SDF, FASM)
#   OUT         a directory for the result and the rows
#   REF         (optional, '-' = none) the route's packed vvp reference (research/data/speed/gen/suite/ref*/): when the
#               spec's FASM is the placeholder 00000000, the trimmed bits must be the reference's "rungmd5 ship ... fasm"
#   BUILD_TREE  (optional, default this checkout) a checkout whose board_rebuild.sh rebuilds the route: for a route whose
#               circuit this checkout no longer emits (its fixture or bdc changed since), a worktree at the commit that
#               recorded the spec.  The spec is read from BUILD_TREE (same repo path).  Only the build moves; the rule is
#               always this checkout's.
# 1. board_rebuild.sh (BQ_FASM_REPORT=1): the route from the routed-file cache or a build; the SDF md5 must be the spec's,
#    the trimmed fasm the spec's (or, for the placeholder, the reference's ship fasm; with neither, bits=unchecked).  Any
#    failure: REBUILD-FAILED with board_rebuild's reason -- never judged, never CLEAN.
# 2. research/tools/static/rejudge_rule.sh on the rebuilt route: the checkout's rule, no sizing (see its header).
# result.txt: rejudge_rule.sh's line (status=CLEAN|NOT-CLEAN|RULE-FAILED ...) with sdf= fasm= bits= rebuild= build_tree=,
# or status=REBUILD-FAILED|NO-CHECK with the reason, the rule code and the nextpnr.  rebuild.txt: board_rebuild's output.
set -uo pipefail
R=$(cd "$(dirname "$0")/../../.." && pwd)
SPEC=$(readlink -f "$1"); O=$2; REF=${3:--}; BT=${4:-$R}
[ "$REF" != - ] && REF=$(readlink -f "$REF")
BT=$(cd "$BT" && pwd); BSPEC=$BT/${SPEC#$R/}
mkdir -p "$O"; O=$(cd "$O" && pwd)
TC=${TC:-$HOME/dev2/lib/fpgatoolchain}; export TC
RUNS=${RUNS:-$HOME/runs}; export RUNS
T0=$(date +%s)
get() { sed -n "s/^$1=//p" "$SPEC" | head -1; }
K=$(get K); S=$(get SEED); WS=$(get SDF); WF=$(get FASM)
D=${K}_bench_gen
log() { echo "$(date -u +%FT%TZ) $*" >> "$O/log.txt"; }
CODE=$("$R/research/tools/static/rule_code.sh" "$R")
NP=$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" 2>/dev/null | cut -c1-16); NP=${NP:-NONE}
BTH=$(git -C "$BT" rev-parse --short=10 HEAD 2>/dev/null || echo NONE)
SDF=NA FA=NA BITS=NA RB=NA
fin() {   # fin STATUS REASON
  echo "status=$1 kernel=$K seed=$S sdf=$SDF fasm=$FA bits=$BITS rebuild=$RB build_tree=$BTH gating=NA reason=$(echo "${2:--}" | tr -s ' \t' '__' | cut -c1-240) $CODE nextpnr=$NP rj=v1 wall_s=$(( $(date +%s) - T0 ))" > "$O/result.txt"
  log "RESULT $(cat "$O/result.txt")"; exit 0; }
[ -n "$K" ] && [ -n "$S" ] && [ -n "$WS" ] && [ -n "$WF" ] || fin NO-CHECK "spec lacks a key: $SPEC"
# The build tree's spec must name the same route: the same identity keys (not BIT / BITCFG; FASM may still be the
# placeholder 00000000 there -- the spec's FASM was filled later, 8ead0266fc for v29's seed-1 specs -- and the check
# below is against THIS spec's FASM) and the same SIZES / TRIMS / MLIR file contents.
keys() { grep -E '^(K|SEED|SIZES|TRIMS|MLIR|ENV|INPLACE|SDF)=' "$1" | sort; }
[ -f "$BSPEC" ] && [ "$(keys "$SPEC")" = "$(keys "$BSPEC")" ] || fin NO-CHECK "the build tree's spec ($BSPEC) is not this checkout's"
BF=$(sed -n 's/^FASM=//p' "$BSPEC" | head -1)
[ "$BF" = "$WF" ] || [ "$BF" = 00000000 ] || fin NO-CHECK "the build tree's spec names fasm $BF, this checkout's $WF"
for key in SIZES TRIMS MLIR; do v=$(get $key)
  [ -z "$v" ] || [ "$v" = - ] || [ "$BT" = "$R" ] || cmp -s "$R/$v" "$BT/$v" || fin NO-CHECK "the build tree's $key file ($v) differs from this checkout's"; done
log "rejudge $K s$S spec $SPEC ref $REF build_tree $BT ($BTH) TC $TC nextpnr $NP $CODE"
BD_TOOLCHAIN_LOG=/dev/null "$R/cells/verify/toolchain.sh" > "$O/toolchain.txt" 2>&1 || fin NO-CHECK "toolchain.sh FAILED"

# 1. the route (board_rebuild.sh: the cache or a build, every md5 checked)
export BQ_RUNS=$RUNS/bq BQ_LANE=${BQ_LANE:-rj} BQ_FASM_REPORT=1
( cd "$BT" && research/tools/suite/board_rebuild.sh "$BSPEC" ) > "$O/rebuild.txt" 2>&1; rc=$?
RB=$(sed -n 's/^board_rebuild: rcache \(hit\|filled\|not cached\|entry\).*/\1/p' "$O/rebuild.txt" | head -1 | tr ' ' _); RB=${RB:-none}
[ "$rc" = 0 ] || fin REBUILD-FAILED "$(grep '^board_rebuild:' "$O/rebuild.txt" | grep -v 'rcache' | tail -1)"
SDF=$(sed -n 's/^board_rebuild: .* OK -- sdf \([0-9a-f]*\),.*/\1/p' "$O/rebuild.txt" | tail -1)
FA=$(sed -n 's/^board_rebuild: .* OK -- .*trimmed fasm \([0-9a-f]*\),.*/\1/p' "$O/rebuild.txt" | tail -1)
[ "$SDF" = "$WS" ] || fin REBUILD-FAILED "sdf ${SDF:-none} is not the spec's $WS"
if [ "$WF" != 00000000 ]; then
  [ "$FA" = "$WF" ] && BITS=spec || fin REBUILD-FAILED "trimmed fasm ${FA:-none} is not the spec's $WF"
else
  RF=""; [ "$REF" != - ] && RF=$(sed -n 's/^rungmd5 ship .*fasm \([0-9a-f]*\).*/\1/p' "$REF" | head -1)
  if [ -n "$RF" ]; then [ "$FA" = "$RF" ] && BITS=ref || fin REBUILD-FAILED "trimmed fasm $FA is not the reference's ship fasm $RF"
  else BITS=unchecked; fi
fi
H=$BQ_RUNS/hw/bq_${K}_$S; RD=$BQ_RUNS/r/bq_${K}_$S
# The prjxray SDF the rule reads is made by repo code after the route (cells/gls/fid's xray_delay.py, which 0647ce6577's
# xray_fastmax changed): THIS checkout's, as board_rebuild.sh does on a cache hit (r/xray_tool.txt = that code's md5).  A
# build tree at built_at made it with its own code: it is made again here from the untrimmed route.
XT=$(cat "$R"/cells/gls/fid/*.py 2>/dev/null | md5sum | cut -c1-16)
XO=$(cat "$RD/xray_tool.txt" 2>/dev/null || echo none); XRAY=kept
if [ "$XO" != "$XT" ]; then
  PYTHONPATH=$TC/openxc7-src/prjxray python3 "$R/cells/gls/fid/xray_delay.py" --routed "$H/${D}_routed.untrimmed.json" \
    --sdf "$H/$D.sdf" --out "$RD/xray.sdf.rj" > "$O/xray_rj.log" 2>&1 && mv "$RD/xray.sdf.rj" "$RD/xray.sdf" \
    || fin RULE-FAILED "this checkout's xray_delay.py failed on the route ($(tail -1 "$O/xray_rj.log"))"
  echo "$XT" > "$RD/xray_tool.txt"; XRAY=remade
fi
log "xray.sdf: $XRAY (code $XT; the route's was $XO)"

# 2. the rule
"$R/research/tools/static/rejudge_rule.sh" "$H" "$RD" "$SPEC" "$O" "sdf=$SDF fasm=$FA bits=$BITS rebuild=$RB build_tree=$BTH xray=$XRAY:$XT" \
  > "$O/rule.out" 2>&1
[ -s "$O/result.txt" ] && grep -q '^status=' "$O/result.txt" || fin RULE-FAILED "rejudge_rule.sh left no result ($(tail -1 "$O/rule.out"))"
sed -i "s/ wall_s=[0-9]*$/ wall_s=$(( $(date +%s) - T0 ))/" "$O/result.txt"
exit 0
