#!/usr/bin/env bash
# xray_du.sh ID... -- the xray SDF of a lane round whose xray.sdf was pruned, made again by xray_delay.py at
# c2d4f478bc3 (as size_step.sh and refdack.sh do), into runs/dack/xray/ID.sdf; its arcs.tsv compared with the step's.
set -u
N=$HOME/dev2/proj/afpga-npnr; R=$N/runs/v341b/res; O=$N/runs/dack/xray
. ~/.venvs/afpga/bin/activate; export XRAY_DB=$HOME/dev2/lib/xray/prjxray-db/zynq7 TC=$N/tc/m9 PYTHONDONTWRITEBYTECODE=1
for id in "$@"; do
  I=${id#*_r}; case ${id%_r*} in du) bq=$N/runs/dack/du_py/lane/sizer/bq_divmodu_1 ;; pr) bq=$N/runs/dack/pr_py/lane/sizer/bq_prime_1 ;; dm) bq=$N/runs/dack/dm_py/lane/sizer/bq_divmods_1 ;; dd) bq=$N/runs/dack/dd_py/lane/sizer/bq_digitdiv_1 ;; esac
  rd=$bq/r$I
  PYTHONPATH=$TC/openxc7-src/prjxray nice -n 10 taskset -c ${CPUS:-4,5} python3 $R/cells/gls/fid/xray_delay.py --routed $rd/routed.json \
    --sdf $rd/nextpnr.sdf --out $O/$id.sdf.tmp --arcs $O/$id.arcs.tsv > $O/$id.log 2>&1 && mv $O/$id.sdf.tmp $O/$id.sdf
  echo "$id arcs.tsv $(cmp -s $O/$id.arcs.tsv $rd/arcs.tsv && echo SAME || echo DIFFER) as the step's"; rm -f $O/$id.arcs.tsv
done
