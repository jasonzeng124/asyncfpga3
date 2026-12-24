#!/bin/bash
# racehole 17:00Z runs, CPU 18 only (caller: taskset -c 18). Item 2 real-route arms, then item 3 Dynamatic rebuilds.
set -u
SH=/orcd/scratch/orcd/012/zjason/afpga/shared
export SHARED=$SH
export TMPDIR=/tmp/bot/tmp/rh_tmp/t COLUMNS=1000; mkdir -p "$TMPDIR"
L=/tmp/bot/tmp/rh_tmp/run17; mkdir -p "$L"
log() { echo "$(date -u +%FT%TZ) $*" >> "$L/log.txt"; }
unset AUTO_RACE_Z AUTO_RACE_KAPPA
WH=/tmp/bot/tmp/wt_rh_head; WP=/tmp/bot/tmp/wt_rh_pat; WD=/tmp/bot/tmp/wt_rh_dyn
PART=${1:-all}

if [ "$PART" = all ] || [ "$PART" = item2 ]; then
cd "$WH" || exit 1
TC=$SH/research_tc/npnr_a18 BD_NPNR_REQUIRE=a18 BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$L/tc_a18.txt" 2>&1
rc=$?; log "toolchain a18 rc=$rc nextpnr=$(sha256sum $SH/research_tc/npnr_a18/openxc7/bin/nextpnr-xilinx | cut -c1-16)"
[ "$rc" = 0 ] || { log "toolchain a18 FAILED: no item-2 run"; exit 1; }
export TC=$SH/research_tc/npnr_a18 RUNS=/tmp/bot/tmp/rh_runs
mkdir -p "$RUNS"
SP=research/data/tripfuse/board_cutall/binary_search_s1.spec
sed 's/ AUTO_RACE_Z=[^ ]*//' "$WH/$SP" > "$L/binary_search_s1_noz.spec"
grep -c 'AUTO_RACE_Z' "$L/binary_search_s1_noz.spec" >> "$L/log.txt"
log "A: HEAD rejudge_static.sh, spec as shipped"
rm -rf "$L/A"; research/tools/static/rejudge_static.sh "$SP" "$L/A" > "$L/A.out" 2>&1; log "A rc=$? $(cat "$L/A/result.txt" 2>/dev/null | cut -c1-400)"
H=$RUNS/bq/hw/bq_binary_search_1; RD=$RUNS/bq/r/bq_binary_search_1
log "B: HEAD rejudge_rule.sh, spec without AUTO_RACE_Z"
rm -rf "$L/B"; (cd "$WH" && research/tools/static/rejudge_rule.sh "$H" "$RD" "$L/binary_search_s1_noz.spec" "$L/B") > "$L/B.out" 2>&1
log "B rc=$? $(cut -c1-400 "$L/B/result.txt" 2>/dev/null)"
log "C: patched rejudge_rule.sh, spec without AUTO_RACE_Z"
rm -rf "$L/C"; (cd "$WP" && research/tools/static/rejudge_rule.sh "$H" "$RD" "$L/binary_search_s1_noz.spec" "$L/C") > "$L/C.out" 2>&1
log "C rc=$? $(cut -c1-400 "$L/C/result.txt" 2>/dev/null)"
log "D: patched rejudge_rule.sh, spec as shipped"
rm -rf "$L/D"; (cd "$WP" && research/tools/static/rejudge_rule.sh "$H" "$RD" "$WP/$SP" "$L/D") > "$L/D.out" 2>&1
log "D rc=$? $(cut -c1-400 "$L/D/result.txt" 2>/dev/null)"
fi

if [ "$PART" = all ] || [ "$PART" = item3 ]; then
cd "$WD" || exit 1
NT=$SH/research_tc/npnr_a21
TC=$NT BD_NPNR_REQUIRE=a21 BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$L/tc_a21.txt" 2>&1
rc=$?; log "toolchain a21 rc=$rc nextpnr=$(sha256sum $NT/openxc7/bin/nextpnr-xilinx | cut -c1-16)"
[ "$rc" = 0 ] || { log "toolchain a21 FAILED: no item-3 run"; exit 1; }
export BD_NPNR_REQUIRE=a21 TC=$NT NP_WANT=e5015ac1c00ecc25 XRAY_DB_ORDER=1 DYNSTA_U_FRAC=0.03 DYNSTA_HOLD_U_PS=0 KEEP_BUILD=1
unset NEXTPNR_ROUTER_CRITW NEXTPNR_ASYNC_PREDICT DYN38_ABC9 XRAY_DSP_REG DYNSTA_FULL_GLS DYNSTA_GLS_CHECK
for row in ${ROWS:-117 239 193 198}; do
  [ "$(date +%s)" -lt "${STOP:-9999999999}" ] || { log "STOP before dyn row $row"; break; }
  IFS=$'\t' read -r _ K S F FR MF ENV REF _ _ < <(grep -v '^#' research/data/static/dyn_routes.tsv | awk -F'\t' -v n="$row" '$1 == n')
  O=$L/dyn_$row; rm -rf "$O"; mkdir -p "$O"
  log "dyn row $row: $K s$S $F $FR (REF dropped: NP_WANT is a21)"
  research/tools/static/dynsta_route.sh "$K" "$S" "$F" "$FR" "$MF" "$ENV" "$O" "" > "$O/log.txt" 2>&1
  log "dyn row $row rc=$? $(tr ' ' '\n' < "$O/result.txt" 2>/dev/null | grep -E '^(status|hold|fasm_md5|npsdf_md5|untimed)=' | tr '\n' ' ')"
done
fi
log "DONE $PART"
