#!/bin/bash
# sta38.sh BUILD_DIR OUT -- edge38.sh's STA lines only (the same commands, the same sta.txt), for the route check
set -uo pipefail
B=$(cd "$1" && pwd); mkdir -p "$2"; O=$(cd "$2" && pwd)
R=${R:-$(cd "$(dirname "$0")/../wt" && pwd)}; STA=$R/research/tools/suite/dyn_sta.py
F=$(grep -oP "(?<=Max frequency for clock 'clk': )[0-9.]+" "$B/route/pnr.log" | tail -1)
pn=$(python3 -c "print('%.1f' % (1e6 / $F))")
sn=$(python3 "$STA" "$B/route/dynsil_top.sdf" --band 1 --paths 0 | grep -oP '(?<=period_ps )\S+')
sm=$(python3 "$STA" "$B/gls/xray.sdf" --band 1 --paths 0 | grep -oP '(?<=period_ps )\S+')
ma=$(python3 "$STA" "$B/gls/xray.sdf" --band 0.2305 --cell CARRY4=0.365,SELMUX2_1=0.32 --paths 0 | grep -oP '(?<=period_ps )\S+')
python3 "$STA" "$B/gls/xray.sdf" --band "${DYNSIL_BAND:-0.2305}" \
    --cell "${DYNSIL_BAND_CELL:-CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30}" \
    --paths 1 --json "$O/sta_meas_gls.json" > "$O/sta.txt"
mb=$(grep -oP '(?<=period_ps )\S+' "$O/sta.txt" | head -1)
echo "nextpnr $pn ps; dyn_sta: nextpnr SDF $sn, prjxray SLOW_MAX $sm, meas (dyn_corner) $ma, meas (GLS band) $mb" >> "$O/sta.txt"
