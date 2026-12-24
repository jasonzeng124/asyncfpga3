#!/usr/bin/env bash
# chk_legacy.sh ID... -- m11's hold_fix model (xray_rc::Options::v341b false): npnr-m11's xray_rc_cli --model
# before-v341b against research c100d8aad5's xray_delay.py (runs/r34/res1a, read only) on the same route (the round's
# routed.json + nextpnr.sdf): SDF and arcs.tsv byte for byte, xray.log's stats.  Also the default model again against
# v341b's reference (check 1).  Out runs/m11/xl/ (deleted once compared).  CPUs 6-7, nice 10.
set -u
N=$HOME/dev2/proj/afpga-npnr; O=$N/runs/m11/xl; mkdir -p $O; R=$N/runs/r34/res1a; CLI=$N/runs/m11/npnr/xilinx/rulec/xray_rc_cli
. ~/.venvs/afpga/bin/activate
export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 PYTHONDONTWRITEBYTECODE=1 TC=$N/tc/m9
for id in "$@"; do
  I=${id#*_r}
  case $id in tm_r*) rd=$N/runs/m5c2/tm_ref/lane/sizer/bq_test_memory_10_2/r$I ;; pr_r*) rd=$N/runs/prime/pr2/keep/r$I ;; esac
  env PYTHONPATH=$TC/openxc7-src/prjxray nice -n 10 taskset -c 6,7 python3 $R/cells/gls/fid/xray_delay.py --routed $rd/routed.json \
    --sdf $rd/nextpnr.sdf --out $O/$id.py.sdf --arcs $O/$id.py.arcs > $O/$id.py.log 2>&1; rp=$?
  nice -n 10 taskset -c 6,7 $CLI --routed $rd/routed.json --sdf $rd/nextpnr.sdf --out $O/$id.c.sdf --arcs $O/$id.c.arcs --log $O/$id.c.log --model before-v341b; rc=$?
  a=$(cmp -s $O/$id.c.sdf $O/$id.py.sdf && echo SAME || echo DIFFER); b=$(cmp -s $O/$id.c.arcs $O/$id.py.arcs && echo SAME || echo DIFFER)
  c=$(diff <(grep -v -E 'node model|nodes in|INTERCONNECT .* from prjxray' $O/$id.c.log) <(grep -v -E 'node model|nodes in|INTERCONNECT .* from prjxray' $O/$id.py.log) > /dev/null && echo SAME || echo DIFFER)
  echo "$id before-v341b vs c100d8aad5's xray_delay.py: py rc $rp, C++ rc $rc; sdf $a, arcs.tsv $b, log stats $c; DI lines C++ $(grep -c '(IOPATH DI[0-3] ' $O/$id.c.sdf) Python $(grep -c '(IOPATH DI[0-3] ' $O/$id.py.sdf); sdf md5 $(md5sum < $O/$id.c.sdf | cut -c1-8)"
  [ "${KEEP:-0}" = 1 ] || rm -f $O/$id.*
done
