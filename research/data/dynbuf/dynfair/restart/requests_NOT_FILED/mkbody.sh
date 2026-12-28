#!/bin/bash
# mkbody.sh NAME TASKS_TSV MILP_IN_SHA FRONTS_SHA MILP_IN_DIR MILP_OUT_DIR TIMEOUT_S < dynbuf_milp_edn.sh -- helper dynfair:
# the body of a dynbuf_milp-style request = dynbuf_milp_edn's body (dynbuf_milp's + the cbcwrap LP re-flow, model-identical
# per research/data/dynbuf/cbcwrap_check.txt) with only these names changed: the task table, the input sha256 file, the
# fronts manifest, the milp_in dir under $SHARED/dyn38, the milp_out dir under $SHARED/dyn38 and CBC's time limit.
N=$1; TB=$2; MS=$3; FM=$4; MI=$5; MO=$6; TL=$7
sed -n '/^NAME=/,$p' | sed -e "s|^NAME=dynbuf_milp_edn$|NAME=$N|" \
  -e "s|^TB=research/data/dynbuf/milp_tasks_edn.tsv; D=|TB=$TB; MS=$MS; FMS=$FM; MI=$MI; MO=$MO; D=|" \
  -e "s|  ./milp_in/\$KF/\" -e \"  ./milp_in/fixhist/\$KF/\" research/data/dynbuf/milp_in.sha256|  ./\$MI/\$KF/\" -e \"  ./\$MI/fixhist/\$KF/\" \$MS|" \
  -e "s|vec.src\" research/data/dynbuf/fronts_manifest.sha256; }|vec.src\" \$FMS; }|" \
  -e "s|MILP_TIMEOUT=300 K FX ALGO KF FR D$|MILP_TIMEOUT=$TL K FX ALGO KF FR D MI MO|" \
  -e "s|\"\$D/milp_in/\$KF/freq_vec.csv\"|\"\$D/\$MI/\$KF/freq_vec.csv\"|" \
  -e "s|\$D/milp_out/\$KF|\$D/\$MO/\$KF|g"
