#!/bin/bash
# racehole item-1 extension, CPU 18 only (caller: taskset -c 18): rebuild seed 1 of kernel-table groups the rcache
# census did not reach (board_rebuild.sh, the spec's pins + SDF md5 checked), then race_find's discovery (disc_census_v2)
# on the rebuilt nextpnr SDF. Stops starting new routes at STOP (epoch seconds).
set -u
SH=/orcd/scratch/orcd/012/zjason/afpga/shared
export SHARED=$SH TMPDIR=/tmp/bot/tmp/rh_tmp/t COLUMNS=1000; mkdir -p "$TMPDIR"
L=/tmp/bot/tmp/rh_tmp/run17; mkdir -p "$L"
log() { echo "$(date -u +%FT%TZ) $*" >> "$L/log_b.txt"; }
STOP=${STOP:?}
WH=/tmp/bot/tmp/wt_rh_head; cd "$WH" || exit 1
export TC=$SH/research_tc/npnr_a18 RUNS=/tmp/bot/tmp/rh_runs BQ_RUNS=/tmp/bot/tmp/rh_runs/bq BQ_LANE=rhb
TC=$TC BD_NPNR_REQUIRE=a18 BD_TOOLCHAIN_LOG=/dev/null cells/verify/toolchain.sh > "$L/tc_a18_b.txt" 2>&1
rc=$?; log "toolchain a18 rc=$rc nextpnr=$(sha256sum $TC/openxc7/bin/nextpnr-xilinx | cut -c1-16)"
[ "$rc" = 0 ] || exit 1
for k in ${KS:-single_loop vector_rescale test_memory_18 sumi3_mem dot2 nested_loop iir if_loop_2 fir test_memory_10 if_loop_1 image_resize share_test_1}; do
  [ "$(date +%s)" -lt "$STOP" ] || { log "STOP reached before $k"; break; }
  sp=$(awk -F'\t' -v k="$k" '$1==k && $2==1 {print $5; exit}' /tmp/bot/tmp/rh_tmp/spec_sdf.tsv)
  ws=$(sed -n 's/^SDF=//p' "$sp" | head -1)
  log "$k s1 $sp (spec sdf $ws)"
  t0=$(date +%s)
  research/tools/suite/board_rebuild.sh "$sp" > "$L/rb_$k.txt" 2>&1; rc=$?
  H=$BQ_RUNS/hw/bq_${k}_1; sdf=$H/${k}_bench_gen.sdf
  got=$(md5sum "$sdf" 2>/dev/null | cut -c1-8)
  log "$k rc=$rc sdf=${got:-none} wall=$(( $(date +%s) - t0 )) $(grep '^board_rebuild:' "$L/rb_$k.txt" | grep -E 'OK|rcache|refuse|FAIL' | tail -2 | tr '\n' ' ' | cut -c1-300)"
  if [ "$got" = "$ws" ]; then
    python3 /tmp/bot/tmp/rh_tmp/tools/disc_census_v2.py "$sdf" "b_${k}_s1_${ws}_x2" >> "$L/census_b.txt" 2>&1
    log "$k census: $(grep '^ROUTE b_'"$k"'_' "$L/census_b.txt" | tail -1 | cut -c1-250)"
  else log "$k: SDF is not the spec's: not censused"; fi
  rm -rf "$H" "$BQ_RUNS/r/bq_${k}_1" "$BQ_RUNS/sizer/bq_${k}_1"
done
log "DONE"
