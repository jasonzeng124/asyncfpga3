#!/bin/bash
# variant.sh N KS MODE -- xray_delay + clock_crpr + hold_fast --crpr on rebuilt route rb/rN with prjxray-db overlay MODE
N=$1; KS=$2; M=$3; H=/tmp/bot/t270/hold; R=$H/wt1; B=$H/rb/r$N/dyn38/$KS/gls; X=$H/rb/r$N/v_$M
mkdir -p $X; export PYTHONPATH=$HOME/dev2/lib/fpgatoolchain/openxc7-src/prjxray; export XRAY_DB=$H/dbv/$M/zynq7
timeout 1500 python3 $R/cells/gls/fid/xray_delay.py --routed $B/san_routed.json --sdf $B/san.sdf --out $X/xray.sdf --arcs $X/arcs.tsv > $X/xray.log 2>&1 || { echo "$KS $M xray_delay FAILED"; exit 1; }
timeout 1500 python3 $R/research/tools/static/clock_crpr.py $B/san_routed.json --out $X/crpr.json --arcs $X/arcs.tsv > $X/crpr.log 2>&1 || echo "$KS $M clock_crpr rc!=0"
timeout 1500 python3 $R/research/tools/static/hold_fast.py $X/xray.sdf --arcs $X/arcs.tsv --crpr $X/crpr.json > $X/hold.txt 2>&1
echo "=== $KS db=$M"; grep -E "^  (same|crpr|nocrpr|exact) |verdict" $X/hold.txt | cut -c1-200
cmp -s $X/xray.sdf $B/xray.sdf && echo "  (SDF identical to the unpatched one)" || echo "  (SDF differs from the unpatched one: $(diff <(tr ' ' '\n' < $B/xray.sdf) <(tr ' ' '\n' < $X/xray.sdf) | grep -c '^>') tokens)"
rm -f $X/xray.sdf.gz
