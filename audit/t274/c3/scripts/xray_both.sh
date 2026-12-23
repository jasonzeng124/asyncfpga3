#!/usr/bin/env bash
# xray_both.sh ROUTE_DIR -- HEAD xray_delay.py and patched xray_delay.py on the UNTRIMMED route; md5s; diff minus DI lines.
set -uo pipefail
R=$1; B=/tmp/bot/t274/c3; CPU=${CPU:-48}
export PYTHONPATH=$TC/openxc7-src/prjxray XRAY_DB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7 TMPDIR=$B/work/tmp; mkdir -p $TMPDIR
J=$(ls $R/hw/*_routed.json); S=$(ls $R/hw/*.sdf)
mkdir -p $R/x
taskset -c $CPU python3 $B/rs/cells/gls/fid/xray_delay.py --routed $J --sdf $S --out $R/x/head.sdf > $R/x/head.log 2>&1; echo "head rc $?"
taskset -c $CPU python3 $B/trees/patched/cells/gls/fid/xray_delay.py --routed $J --sdf $S --out $R/x/pat.sdf --arcs $R/x/pat_arcs.tsv > $R/x/pat.log 2>&1; echo "pat rc $?"
echo "cache r/xray.sdf $(md5sum < $R/r/xray.sdf | cut -c1-8) head $(md5sum < $R/x/head.sdf | cut -c1-8) pat $(md5sum < $R/x/pat.sdf | cut -c1-8)"
echo "pat minus 'IOPATH DI' lines == head: $(diff <(grep -v 'IOPATH DI' $R/x/pat.sdf) $R/x/head.sdf > /dev/null && echo YES || echo NO)"
echo "IOPATH DI lines: head $(grep -c 'IOPATH DI' $R/x/head.sdf) pat $(grep -c 'IOPATH DI' $R/x/pat.sdf)"
grep carry4 $R/x/pat.log
