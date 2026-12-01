#!/usr/bin/env bash
# T249: own GLS of item 61's steps 11 / 7 / 6 / 5 (own step fasms from t248/run.sh on the own base rebuild t249_lfbase
# at 0e3a2cbe03; the base sdf, as margin_step.sh) at margin_gate.sh's meas band (LUT / routing 0.2305, CARRY4 0.365,
# F7 0.32, FF 0.40, RAMB 0.30), kernels/lfsrfind/vec.hex, TBATCH 60 us (the item's bound), own monitors; own C
# oracle (t195/scalar_check.py) on each GLS log. Research's GLS: 11 / 9 / 8 / 7 PASS 10/10, 6 FAIL 2/10, 5 FAIL 1/10.
set -u
A=/tmp/bot/repo/audit; K=lfsrfind; T=${K}_bench_gen; R=/tmp/bot/wt-t205-0e3a2cbe03
while [ ! -f /tmp/bot/t248/all.done ]; do sleep 60; done
rm -rf /tmp/bot/t65/t205_lfmg_* /tmp/bot/t65/work_t205_lfmg_*
one() { local L=$1 NAME=lfmg_$1; local O=/tmp/bot/t205_out/$NAME
  mkdir -p $O; cp -f /tmp/bot/t205_out/t249_lfbase/$T.sdf $O/; cp -f /tmp/bot/t248/lf_$L/$T.fasm /tmp/bot/t248/lf_$L/${T}_routed.json $O/
  ln -sfn /tmp/bot/t205_bld/t249_lfbase /tmp/bot/t205_bld/$NAME
  # the GLS netlist is read back from the bit (build_ps.sh ... bit): the step's own bit from its fasm, as T229
  local DB=$TC/openxc7/share/nextpnr/prjxray-db/zynq7 PX=$TC/openxc7-src/prjxray PT=xc7z010clg400-1
  PYTHONPATH=$PX:$TC/openxc7/lib/python python3 $PX/utils/fasm2frames.py --db-root $DB --part $PT $O/$T.fasm > $O/$T.frames 2> $O/frames.log
  $TC/openxc7/bin/xc7frames2bit --part_file $DB/$PT/part.yaml --part_name $PT --frm_file $O/$T.frames --output_file $O/$T.bit > $O/bit.log 2>&1
  ( source $A/t186/cluster/env.sh; export RWT=/tmp/bot/t205_bld/$NAME; HH=t205_$NAME
    mkdir -p $G/$HH; cp -f $O/$T.sdf $O/$T.fasm $O/$T.bit $O/${T}_routed.json $G/$HH/; cp $RWT/cells/build/hw/$T/${K}_kernel_bench.v $G/$HH/ 2>/dev/null
    export PS_MON_GEN=$A/t205/mon_all.py
    HWD=$HH GLS_SDF_FIELD=band VECF=$R/kernels/lfsrfind/vec.hex BAND_CHAIN=0.2305 BAND_REST=0.2305 \
      BAND_CELL_SPEC=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30 SCAT=0 REGION=0 TBATCH=60000 \
      timeout 9000 bash $A/t186/cluster/gate_mem.sh $K meas
    GL=$G/${HH}_meas.log; python3 -I $A/t205/strip_mon.py $GL /tmp/bot/t249_gls_$L.log "xsdb_bench_vec: bit - vec ../kernels/lfsrfind/vec.hex"
    r=$(python3 -I $A/t195/scalar_check.py $K $R/kernels/$K/$K.c $HOME/dynamatic/include /tmp/bot/t249_gls_$L.log /tmp/bot/t249_wd_$L 2>&1 | tail -1)
    echo "UCMPI0=$L GLS: $(echo "$r" | cut -c1-120) | HANG $(grep -c HANG $GL) | latmin $(grep -o 'latmin=[0-9]*' $GL | cut -d= -f2 | tr '\n' ' ')| verdict $(grep -oE 'VERDICT: [A-Z ]+[A-Z]' $GL | sort -u | tr '\n' ' ')" >> $A/t249/gls_own.txt
  ) > /tmp/bot/t249_gls_run_$L.log 2>&1; }
: > $A/t249/gls_own.txt
for L in 11 7 6 5; do one $L & done; wait; echo DONE > /tmp/bot/t249_gls.done
