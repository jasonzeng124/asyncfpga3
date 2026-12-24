#!/usr/bin/env bash
# xray12.sh ID... -- (scratch/dack/xray_du.sh into runs/m12/xray) the xray SDF of a lane round whose xray.sdf is gone, made
# again by research's xray_delay.py at c2d4f478bc3 from the round's routed.json + nextpnr.sdf; its arcs.tsv against the
# step's (the round's own arcs.tsv).  du_rN: runs/dack/du_py (KEEP); dv_rN: runs/v341b/divui.  CPUs 4-5, nice 10.
set -u
N=$HOME/dev2/proj/afpga-npnr; R=$N/runs/v341b/res; O=$N/runs/m12/xray; mkdir -p $O
. ~/.venvs/afpga/bin/activate; export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$N/tc/m9 PYTHONDONTWRITEBYTECODE=1
for id in "$@"; do
  I=${id#*_r}; case ${id%_r*} in du) bq=$N/runs/dack/du_py/lane/sizer/bq_divmodu_1 ;; dv) bq=$N/runs/v341b/divui/lane/sizer/bq_test_divui_1 ;; esac
  rd=$bq/r$I; [ -s $O/$id.sdf ] && { echo "$id: have $O/$id.sdf"; continue; }
  PYTHONPATH=$TC/openxc7-src/prjxray nice -n 10 taskset -c ${CPUS:-4,5} python3 $R/cells/gls/fid/xray_delay.py --routed $rd/routed.json \
    --sdf $rd/nextpnr.sdf --out $O/$id.sdf.tmp --arcs $O/$id.arcs.tsv > $O/$id.log 2>&1 && mv $O/$id.sdf.tmp $O/$id.sdf
  echo "$id rc=$? arcs.tsv $(cmp -s $O/$id.arcs.tsv $rd/arcs.tsv && echo SAME || echo DIFFER) as the step's; sdf md5 $(md5sum < $O/$id.sdf | cut -c1-8)"; rm -f $O/$id.arcs.tsv
done
