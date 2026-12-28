#!/bin/bash
# shipref.sh SPEC OUTDIR -- a SHIP-ONLY vvp reference for kw_task.sh / gs_task.sh (helper complete, 2026-12-23), for a shipped
# route that was built and judged by its flow but never got an edge task (so it has no recorded ship run to pack).
# It is edge_task.sh's steps 1, 2 and its ship judge, nothing else: no knife-edge rule, no ladder, no rung below ship -- NOT an
# edge search (PROGRAM 4.1: no new edge searches).
#   1. the route rebuilt (board_rebuild.sh; the SDF md5 must be the spec's; BQ_FASM_REPORT=1 reports the trimmed fasm md5);
#   2. vectors and expected values exactly as edge_task.sh step 2 (suite_one.sh's case block; oracle_mem.sh for a benchvec file);
#   3. ship's bits by mkrung.sh from the spec's TRIMS (edge_task.sh's ship rung = the spec's trims);
#   4. ONE GLS judge of ship at the measured band, as edge_task.sh's `judge ship 0 1200000` (margin_gate.sh meas,
#      GATE_STOP_FIRST=1, GATE_TBATCH 1.2 ms, META 0), with GENSIM_SHADOW=force: bench_gate.sh runs the generator AND vvp on the
#      same image and compares them byte for byte (log, verdict, benchres, [0, 3 us] trace).  Only a PASS with shadow SAME(...)
#      is a reference (status=SHIP); anything else says why and is not one.
# OUTDIR is in edge_task.sh's layout (result.txt, rows.tsv, exp.txt, rungs/ship.txt, rungs/ship.md5, g/ship_m0/verdict.txt and
# benchres.txt), so research/data/speed/gen/suite/mkref.py OUTDIR REF packs it as a full reference: kw_task.sh's gs_task.sh
# then compares the farm's generator run with this vvp-checked run (gs=SAME), as for the references made from farm edges.
set -uo pipefail
SPEC=$(readlink -f "$1"); O=$2
R=$(cd "$(dirname "$0")/../../../.." && pwd); T=$R/research/tools/ouredge
mkdir -p "$O"; O=$(cd "$O" && pwd)
K=$(sed -n 's/^K=//p' "$SPEC" | head -1); S=$(sed -n 's/^SEED=//p' "$SPEC" | head -1)
TRS=$(sed -n 's/^TRIMS=//p' "$SPEC" | head -1); WS=$(sed -n 's/^SDF=//p' "$SPEC" | head -1); D=${K}_bench_gen
NP=$(sha256sum "$TC/openxc7/bin/nextpnr-xilinx" 2>/dev/null | cut -c1-16)
export KE_D=$D KE_K=$K OE_TC=$TC   # as edge_task.sh: mkrung.sh reads them (its own default OE_TC is npnr_a13)
log() { echo "$(date -u +%FT%TZ) $*" >> "$O/log.txt"; }
res() { echo "status=$1 kernel=$K seed=$S ${2:-} nextpnr=$NP shipref=v1" > "$O/result.txt"; log "RESULT $(cat "$O/result.txt")"; exit 0; }
log "shipref $K s$S spec $SPEC TC $TC nextpnr $NP"
# 1. the route (edge_task.sh step 1)
BQ=$O/bq; HW=$BQ/hw/bq_${K}_$S
IP=0; grep -q '^INPLACE=1' "$SPEC" && IP=1
# a resumed OUTDIR: a rebuild that already passed here (its OK line, the spec's SDF) is not built again
if grep -q "board_rebuild: $K seed $S OK" "$O/rebuild.txt" 2>/dev/null && [ "$(md5sum < "$HW/$D.sdf" 2>/dev/null | cut -c1-8)" = "$WS" ]; then
  log "rebuild reused (this OUTDIR's rebuild.txt passed)"
elif [ "$IP" = 1 ]; then
  BQ_FASM_REPORT=1 BQ_RUNS=$BQ BQ_LANE=${SR_LANE:-sr_${K}_$S} "$R/research/tools/suite/board_rebuild.sh" "$SPEC" > "$O/rebuild.txt" 2>&1 < /dev/null
else
  "$R/research/tools/rebuild_prefix.sh" "$SPEC" "$BQ" sr > "$O/rebuild.txt" 2>&1 < /dev/null
fi
grep -q "board_rebuild: $K seed $S OK" "$O/rebuild.txt" && [ "$(md5sum < "$HW/$D.sdf" | cut -c1-8)" = "$WS" ] \
  || res REBUILD-FAILED "($(tail -1 "$O/rebuild.txt" | cut -c1-160))"
log "rebuilt: $(grep 'board_rebuild: ' "$O/rebuild.txt" | tail -3 | tr '\n' ' ' | cut -c1-300)"
# 2. vectors and expected values (edge_task.sh step 2, verbatim)
CASE=$(sed -n '/^case \$K in$/,/^esac$/p' "$R/research/tools/suite/suite_one.sh")
V=""; OC=""
read -r V OC <<< "$(eval "$CASE"; echo "$V ${OR// /@}")"; OC=${OC//@/ }
[ -n "$V" ] && [ -f "$R/$V" ] || res NO-ORACLE "(no vector file for $K)"
ME=""
if head -1 "$R/$V" | grep -q '^// benchvec'; then
  ( cd "$R" && ORACLE_RUNS=2 ORACLE_MEMOUT="$O/memexp.txt" research/tools/suite/oracle_mem.sh "$K" "$V" ) \
    > "$O/exp.txt" 2> "$O/oracle.err" || res NO-ORACLE
  ME=$O/memexp.txt
else
  ( cd "$R" && $OC < "$V" ) > "$O/exp.txt" 2> "$O/oracle.err" &&
    [ "$(grep -c . "$O/exp.txt")" = "$(grep -c . "$R/$V")" ] || res NO-ORACLE
fi
log "vectors $V ($(grep -c . "$O/exp.txt") calls${ME:+, arrays checked})"
# 3. ship's bits: the spec's trims (edge_task.sh: ship_trims.txt -> ladder.py's rungs/ship.txt)
mkdir -p "$O/rungs" "$O/g/ship_m0"
if [ -n "$TRS" ] && [ "$TRS" != - ]; then cp "$R/$TRS" "$O/rungs/ship.txt"; else : > "$O/rungs/ship.txt"; fi
"$T/mkrung.sh" "$SPEC" "$HW" "$O/rungs/ship.txt" "$O/h/ship" > "$O/h_ship.txt" 2>&1
[ -s "$O/h/ship/md5.txt" ] || res FLOW-FAILED "(mkrung.sh made no ship bits: $(tail -1 "$O/h_ship.txt" | cut -c1-120))"
cp "$O/h/ship/md5.txt" "$O/rungs/ship.md5"
log "ship bits: $(head -1 "$O/h/ship/md5.txt")"
# 4. the ship judge (edge_task.sh's judge ship 0 1200000) with the forced vvp shadow
W=$O/g/ship_m0
( [ -n "$ME" ] && export GATE_MEMEXP=$ME
  GENSIM_SHADOW=force GATE_STOP_FIRST=1 GATE_PLUSARGS= GATE_TBATCH=1200000 "$R/research/tools/margin/margin_gate.sh" "$O/h/ship" "$K" "$R/$V" \
    "$O/exp.txt" "$W/meas" meas < /dev/null 2>&1 | tail -1 ) > "$W/verdict.txt"
{ grep -E '^(BENCHRES|MEMPORT|RUNT)' "$W/meas/env/run.log"; echo "RAMB18 lines: $(grep -c '^RAMB18' "$W/meas/env/run.log")"; } > "$W/benchres.txt" 2>/dev/null
cp "$W/meas/env/kwin.txt" "$W/kwin.txt" 2>/dev/null
ST=$(head -1 "$W/meas/env.simstamp.txt" 2>/dev/null); ST=${ST:-sim=none shadow=-}
LS=$(python3 - "$W/benchres.txt" <<'PY'
import re, sys
per = {}
for l in open(sys.argv[1]):
    d = dict(re.findall(r"(\w+)=(\S+)", l))
    if l.startswith("BENCHRES") and "batch" in d and "latmin" in d:
        per[int(d["batch"])] = int(d["latmin"]) * 12
print(sum(per.values()) if per else "NA")
PY
)
printf '%s\t%s\t%s\t%s\t%s\t%s\n' ship 0 "$(head -1 "$W/verdict.txt" | cut -c1-160)" "$LS" "$(awk '{print $4}' "$O/h/ship/md5.txt")" "$ST" > "$O/rows.tsv"
find "$W/meas" -type f \( -name '*.vvp' -o -name 'netlist*.v' -o -name '*.sdf' -o -name '*.json' -o -name '*.fasm' -o -name 'delays.bin' \) -delete 2>/dev/null
find "$W/meas" -type d -name fid -exec rm -rf {} + 2>/dev/null
CY=$(head -1 "$W/verdict.txt" | sed -n 's/.* cycles \([0-9]*\).*/\1/p')
FA=$(sed -n 's/.*fasm \([0-9a-f]*\).*/\1/p' "$O/h/ship/md5.txt" | head -1)
KW=$(sed -n 's/.* kwin=\([^ ]*\).*/\1/p' "$W/kwin.txt" 2>/dev/null | head -1)
INFO="lat_ship=$LS cyc_ship=${CY:-NA} fasm_ship=$FA sdf=$WS kwin_meas=${KW:-NA} $ST"
head -1 "$W/verdict.txt" | grep -q '^PASS ' || res SHIP-FAILED "($(head -1 "$W/verdict.txt" | cut -c1-120)) $INFO"
case "$ST" in *"shadow=SAME("*) ;; *) res SHADOW-NOT-SAME "$INFO";; esac
res SHIP "$INFO"
