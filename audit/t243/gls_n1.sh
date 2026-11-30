#!/usr/bin/env bash
# T243: item 57's two-port image_resize route (own rebuild tp_image_resize, research's port-B patch already applied in
# its private copy) in the audit's GLS at ONE transaction per call: image_resize's a[i][j] = c - a[i][j] is its own
# inverse, so at 2 per call the right array is the fill itself (the board agent's finding, 885f74af59); 1 checks c - a.
set -u
K=image_resize; NAME=tp_image_resize; TG=n1; A=/tmp/bot/repo/audit; T=${K}_bench_gen; O=/tmp/bot/t205_out/$NAME
source $A/t186/cluster/env.sh
export RWT=/tmp/bot/t205_bld/$NAME; HH=t205_$NAME
grep -q PORTB $RWT/cells/gls/prims.v || { echo "port-B patch missing"; exit 1; }
export PS_MON_GEN=$A/t235/mon_tp_all.py NRUNS=1
HWD=$HH GLS_SDF_FIELD=band VECF=/tmp/bot/wt-r240/research/data/suite/vec/$K.hex BAND_CHAIN=0.2305 BAND_REST=0.2305 \
  BAND_CELL_SPEC=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.2305,RAMB18E1_RAMB18E1=0.2305 SCAT=0 REGION=0 TBATCH=4000000 \
  timeout 9000 bash $A/t219/gate_mem_n.sh $K $TG
echo DONE > $A/t243/gls_n1.done
