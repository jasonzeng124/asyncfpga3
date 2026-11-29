#!/usr/bin/env bash
# T193: item 37 at 7 corners x 2 vector sets, 4 at a time, once the build is DONE.
cd $(dirname $0)
until grep -q DONE build.log; do sleep 20; done
grep -q 'sdf 42b4fb4c' build.log || { echo "SDF MISMATCH: not the route; stop" >> gls.log; exit 1; }
jobs=()
for vs in xor19 lc; do
  jobs+=("$vs|fastmin min|" "$vs|advA_ns band 0.20 0.31 1.0 0|" "$vs|advC_ns band 0.20 0.20 1.0 0|" "$vs|worst band|" "$vs|slowmax max|"
         "$vs|meas band 0.2305 0.2305 1 0|CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.2305,RAMB18E1_RAMB18E1=0.2305"
         "$vs|c0 band 0.222 0.222 1 0|CARRY4=0.34,SELMUX2_1=0.30,SLICE_FFX=0.222,RAMB18E1_RAMB18E1=0.222")
done
n=0
for j in "${jobs[@]}"; do
  IFS='|' read -r vs one spec <<< "$j"
  if [ -n "$spec" ]; then (VSET=$vs REGION=0 BAND_CELL_SPEC=$spec ONE="$one" ./one.sh) &
  elif [ "${one%% *}" = worst ]; then (VSET=$vs ONE="$one" ./one.sh) &
  else (VSET=$vs REGION=0 ONE="$one" ./one.sh) & fi
  n=$((n+1)); sleep 20
  [ $((n % 4)) = 0 ] && wait
done
wait; echo T193DONE >> gls.log
