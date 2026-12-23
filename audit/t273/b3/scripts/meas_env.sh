#!/bin/bash
# meas_env.sh NAME K S CPU -- auditor: GLS env at the meas band (margin_gate.sh meas) for a built route, + own STA + bench_sta
N=$1; K=$2; S=$3; CPU=$4; O=/tmp/bot/t273/b3/sta/$N; R=/tmp/bot/t273/b3/rs; G=$R/cells/gls
export TMPDIR=/tmp/bot/t273/b3/tmp TC=$SHARED/research_tc/npnr_a18; PX=$TC/openxc7-src/prjxray; H=/tmp/bot/t273/b3/bq/hw/bq_${K}_$S; D=${K}_bench_gen
rm -rf $O/meas
env GLS_SDF_FIELD=band GLS_SDF_BAND=0.2305 GLS_SDF_BAND_CELL=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30 \
  GLS_SDF=$O/xray.sdf GLS_MODEL=fid PS_DESIGN=$D PS_HOST=ps7_bench.v PYTHONPATH=$PX PS_NO_RUN=1 taskset -c $CPU $G/ps/build_ps.sh $H $O/meas "" bit > $O/meas.build.log 2>&1 || { echo FAIL; exit 1; }
/tmp/bot/t273/b3/tools/rdata2.sh $O meas $H/${D}_routed.json
python3 $G/ps/bench_sta.py $O/meas $H/${D}_routed.json --period 12000 --top 100000 > $O/bs_meas_all.txt 2>&1
python3 -I /tmp/bot/t273/b3/tools/cmp_bs.py $O/aud_meas.endpoints.tsv $O/bs_meas_all.txt 12000 > $O/cmp_meas.txt
