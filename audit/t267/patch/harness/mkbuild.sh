#!/bin/bash
# mkbuild.sh B "pn sn sm ma mb" [NCALLS] -- a fake build38/gls38 image for edge38.sh (route.txt, pnr.log, sdfs, vec, est, sta.cfg)
set -euo pipefail
B=$1; read -r pn sn sm ma mb <<< "$2"; N=${3:-10}
mkdir -p "$B/route" "$B/gls" "$B/mem"
echo "kern seed 3: nextpnr Fmax x MHz" > "$B/route/route.txt"
F=$(python3 -c "
pn = '$pn'
# an Fmax string whose '%.1f' % (1e6 / F) is pn
for d in range(6, 14):
    f = ('%.' + str(d) + 'f') % (1e6 / float(pn))
    if '%.1f' % (1e6 / float(f)) == pn: print(f); break
else: raise SystemExit('no Fmax for ' + pn)")
echo "Info: Max frequency for clock 'clk': $F MHz (PASS at 1.00 MHz)" > "$B/route/pnr.log"
: > "$B/route/dynsil_top.sdf"; : > "$B/gls/xray.sdf"; echo vvp > "$B/gls/run_baked.vvp"
echo "$sn $sm $ma $mb" > "$B/sta.cfg"
: > "$B/vec.exp"; : > "$B/est.txt"
for j in $(seq 0 $((N - 1))); do x=$(printf '%08x' $((j * 7 + 3))); echo "$x" >> "$B/vec.exp"; echo "  call $j args $j cycles $((10 + j)) result $x C $x ok" >> "$B/est.txt"; done
cp "$B/vec.exp" "$B/vec.hex"; echo 10 > "$B/tcall.hex"; echo 2 > "$B/nwords"; echo "" > "$B/memgeo"
