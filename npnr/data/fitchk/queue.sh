#!/usr/bin/env bash
# queue.sh -- fitchk's routes. Waits for the fitchk build (build/fitchk: npnr-a21 + an env-gated, read-only dump of
# predictDelay per connection), then under one hold of scratch/arm.lock at nice 10, one job at a time:
#   1. research's build38.sh with TC=tc/a21 for mul_example s2 (front_v22) and share_test_2 s1 (front), from the clocked
#      audit's staged export (runs/clocked/shared, read only), in the research tree runs/fitchk/rtree (ec1908c88c's
#      cells + research/tools + the holddyn/clocked rtree's local diff, identical files), laid out as dynsta_route.sh
#      lays it out, so fasm / npsdf compare with the audit's a21 rows (e71f3953af2f / b5eb1f6247fe);
#   2. the fitchk binary alone on build38's synthesized netlist with build38's arguments and NEXTPNR_FITCHK=conn.tsv:
#      its fasm must equal tc/a21's (the dump only reads).
# Then, outside the lock: xray_delay.py (the async lanes' version, research 08a76303) on all four routes.
set -uo pipefail
D=$HOME/dev2/proj/afpga-npnr; F=$D/runs/fitchk; R=$F/rtree; S0=$D/scratch/fitchk
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TMPDIR=$F/tmp
for v in $(env | grep -oE '^NEXTPNR_[A-Z0-9_]*'); do unset "$v"; done
unset DYN38_ABC9 XRAY_DSP_REG BD_NPNR_REQUIRE XRAY_DB_ORDER
mkdir -p "$F/tmp" "$F/np"
while [ ! -e "$D/build/fitchk/build.done" ]; do [ -e "$D/build/fitchk/build.failed" ] && { echo "build failed"; exit 1; }; sleep 15; done
FB=$D/build/fitchk/nextpnr-xilinx
CHIPDB=$D/tc/base/openxc7/xc7z010clg400.bin
npsdf() { python3 -c "import sys; sys.stdout.write(open(sys.argv[1]).read().replace(sys.argv[2], 'OUT'))" "$1" "$2" | md5sum | cut -c1-12; }
STOP=$(date -u -d 'today 22:20' +%s)
exec 9> "$D/scratch/arm.lock"; flock 9
echo "lock taken $(date -u +%FT%TZ)"
for spec in 152:mul_example:2:front_v22:e71f3953af2f 174:share_test_2:1:front:b5eb1f6247fe; do
  IFS=: read -r N K S FR WANT <<< "$spec"
  [ "$(date -u +%s)" -lt "$STOP" ] || { echo "STOP time reached: $N not run"; continue; }
  O=$F/t$N; B=$O/dyn38/${K}_s$S
  if [ ! -s "$B/route/dynsil_top_routed.json" ]; then
    rm -rf "$O"; mkdir -p "$O/dyn38"
    t0=$(date +%s)
    ( cd "$R" && TC=$D/tc/a21 nice -n 10 research/tools/dyn38/build38.sh "$D/runs/clocked/shared/dyn38/$FR/$K" "$K" "$B" "$S" ) > "$O/build.log" 2>&1
    rc=$?
    fm=$(md5sum < "$B/route/dynsil_top.fasm" | cut -c1-12)
    echo "build38 $N $K s$S rc $rc $(( $(date +%s) - t0 )) s: fasm $fm (want $WANT: $([ "$fm" = "$WANT" ] && echo SAME || echo DIFFERS)) npsdf $(npsdf "$B/route/dynsil_top.sdf" "$O") json $(md5sum < "$B/route/dynsil_top.json" | cut -c1-12) routed $(md5sum < "$B/route/dynsil_top_routed.json" | cut -c1-12) sdf $(md5sum < "$B/route/dynsil_top.sdf" | cut -c1-12); $(tail -1 "$B/route/route.txt")" | tee "$O/info.txt"
  fi
  RT=$B/route; W=$F/np/$N; rm -rf "$W"; mkdir -p "$W"
  t0=$(date +%s)
  ( cd "$W" && NEXTPNR_FITCHK=$W/conn.tsv nice -n 10 timeout 1800 "$FB" --chipdb "$CHIPDB" --xdc "$RT/dynsil_top.xdc" --ignore-loops --seed "$S" \
      --freq 250 --timing-allow-fail --json "$RT/dynsil_top.json" --write routed.json --sdf np.sdf --fasm np.fasm > pnr.log 2>&1 )
  rc=$?
  fm=$(md5sum < "$W/np.fasm" | cut -c1-12)
  echo "fitchk np $N rc $rc $(( $(date +%s) - t0 )) s: binary $(sha256sum < "$FB" | cut -c1-16) fasm $fm (want $WANT: $([ "$fm" = "$WANT" ] && echo SAME || echo DIFFERS)) sdf $(md5sum < "$W/np.sdf" | cut -c1-12) routed $(md5sum < "$W/routed.json" | cut -c1-12) conn $(wc -l < "$W/conn.tsv")" | tee "$W/info.txt"
done
flock -u 9; exec 9>&-
echo "lock released $(date -u +%FT%TZ)"
# the judge: the async lanes' xray_delay.py (research 08a76303, md5 2fd18943), lane2.sh's command
XD=$F/xray_delay_08a7.py
xr() { ( PYTHONPATH=$D/tc/a21/openxc7-src/prjxray nice -n 10 python3 "$XD" --routed "$1" --sdf "$2" --out "$3" ) > "$3.log" 2>&1; echo "xray $3 rc $? md5 $(md5sum < "$3" | cut -c1-12)"; }
mkdir -p "$F/xr"
xr "$D/runs/m5/cl_fk/lane/hw/bq_countloop_1/countloop_bench_gen_routed.json" "$D/runs/m5/cl_fk/lane/hw/bq_countloop_1/countloop_bench_gen.sdf" "$F/xr/cl_fk.xray.sdf"
echo "  lane's own xray.sdf: $(md5sum < "$D/runs/m5/cl_fk/lane/r/bq_countloop_1/xray.sdf" | cut -c1-12)"
xr "$D/runs/m5c2/tm_ref/lane/hw/bq_test_memory_10_2/test_memory_10_bench_gen_routed.json" "$D/runs/m5c2/tm_ref/lane/hw/bq_test_memory_10_2/test_memory_10_bench_gen.sdf" "$F/xr/tm_ref.xray.sdf"
echo "  lane's own xray.sdf: $(md5sum < "$D/runs/m5c2/tm_ref/lane/r/bq_test_memory_10_2/xray.sdf" | cut -c1-12)"
xr "$F/t152/dyn38/mul_example_s2/route/dynsil_top_routed.json" "$F/t152/dyn38/mul_example_s2/route/dynsil_top.sdf" "$F/xr/m152.xray.sdf"
xr "$F/t174/dyn38/share_test_2_s1/route/dynsil_top_routed.json" "$F/t174/dyn38/share_test_2_s1/route/dynsil_top.sdf" "$F/xr/s174.xray.sdf"
echo "queue done $(date -u +%FT%TZ)"
