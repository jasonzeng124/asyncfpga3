#!/bin/bash
# regen.sh N KS -- xray_delay --arcs + clock_crpr for rebuilt route rb/rN (KS = kernel_sS), into rb/rN/x/
N=$1; KS=$2; R=/tmp/bot/t270/hold/wt1; B=/tmp/bot/t270/hold/rb/a18_r$N/dyn38/$KS; X=/tmp/bot/t270/hold/rb/a18_r$N/x
mkdir -p $X; export PYTHONPATH=$HOME/dev2/lib/fpgatoolchain/openxc7-src/prjxray
timeout 1200 python3 $R/cells/gls/fid/xray_delay.py --routed $B/gls/san_routed.json --sdf $B/gls/san.sdf --out $X/xray_arcs.sdf --arcs $X/arcs.tsv > $X/xray_arcs.log 2>&1
cmp -s $X/xray_arcs.sdf $B/gls/xray.sdf && echo "sdf identical" || echo "SDF DIFFERS"
timeout 1200 python3 $R/research/tools/static/clock_crpr.py $B/gls/san_routed.json --out $X/crpr.json --arcs $X/arcs.tsv > $X/crpr.log 2>&1; echo "crpr rc=$?"
