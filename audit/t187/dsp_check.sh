#!/usr/bin/env bash
# T187: for every finished kernel seed whose route has DSP48E1s: period with / without prjxray's DSP arcs, 4 corners.
S=/tmp/bot/repo/audit/tools/sta_band.py
for d in /tmp/bot/t187/*/route; do k=$(basename $(dirname $d))
  for j in $d/routed_*.json; do s=$(basename $j .json | sed 's/routed_//'); x=$d/xray_$s.sdf; [ -f $x ] || continue
    grep -q 'CELLTYPE "DSP48E1' $d/routed_$s.sdf || continue
    [ -f $d/dsp_$s.txt ] || python3 -I /tmp/bot/repo/audit/tools/dsp_extra.py $j $d/routed_$s.sdf $XRAY_DB/timings/DSP_L.sdf > $d/dsp_$s.txt
    line="$k s$s"
    for c in "nextpnr|$d/routed_$s.sdf|--corner nextpnr" "xmax|$x|--corner max" "bandP|$x|--corner band --band 0.288 --cell CARRY4=1,SELMUX2_1=1,SLICE_FFX=1,RAMB18E1_RAMB18E1=1" "meas|$x|--corner band --band 0.2305 --cell CARRY4=0.365,SELMUX2_1=0.32"; do
      IFS='|' read -r nm f args <<< "$c"
      p0=$(python3 -I $S $f $args --quiet | awk '{print $2}'); p1=$(python3 -I $S $f $args --extra $d/dsp_$s.txt --quiet | awk '{print $2}')
      line="$line $nm $p0 $p1"
    done
    echo "$line"
  done
done
