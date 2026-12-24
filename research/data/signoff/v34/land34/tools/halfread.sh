#!/usr/bin/env bash
# halfread.sh TREE -- part 5b's check that research/data/gls_halfread/test_halfread.sh still gives patched PASS 11/11 /
# NEG FAIL 7/11 on the stack TREE: twoloops s1 x8 (rcache hw from benchclk.sh, sdf 74c3cb5c) SLOW_MAX env at 12 ns built
# as benchclk v2's tools/mkenv.sh does (TREE's cells/gls), ENV's netlist_split.v = the UNPATCHED gsplit (ed1103290f^),
# then test_halfread.sh TREE ENV ROUTED OUT VEC EXP fires.
set -uo pipefail
W=$(cd "$1" && pwd); O=/tmp/bot/tmp/l34/hr; HW=/tmp/bot/tmp/l34/bc/bq/hw/bq_twoloops_1; D=twoloops_bench_gen; G=$W/cells/gls
export TMPDIR=/tmp/bot/tmp/l34t TC=$SHARED/research_tc/npnr_a18 COLUMNS=1000 PYTHONDONTWRITEBYTECODE=1; PX=$TC/openxc7-src/prjxray
rm -rf $O; mkdir -p $O; cd $O
taskset -c 19-21 bash -c ". $G/ps/gls_cache.sh; G=$G PX=$PX gls_xray_sdf $HW $D $O/xray.sdf $O/xray.log" || { echo "XRAY-FAILED"; exit 1; }
env GLS_SDF_FIELD=band GLS_SDF_BAND=1.0 GLS_SDF_BAND_CELL=CARRY4=1.0,SELMUX2_1=1.0,SLICE_FFX=1.0,RAMB18E1_RAMB18E1=1.0 \
  GLS_SDF=$O/xray.sdf GLS_MODEL=fid PS_DESIGN=$D PS_HOST=ps7_bench.v PYTHONPATH=$PX PS_NO_RUN=1 \
  taskset -c 19-21 "$G/ps/build_ps.sh" "$HW" "$O/env" "" bit > "$O/env.build.log" 2>&1 || { echo "BUILD-FAILED $(tail -1 $O/env.build.log)"; exit 1; }
(cd "$O/env" && python3 "$G/ps/gen_kwin_mon.py" . kwin_mon.v > kwin_mon.log 2>&1) || { echo "KWINMON-FAILED"; exit 1; }
mkdir -p $O/old; git -C /tmp/bot/tmp/wt_l34h archive ed1103290f^ cells/gls | tar -x -C $O/old
(cd "$O/env" && taskset -c 19-21 python3 $O/old/cells/gls/ps/gsplit.py . "$HW/${D}_routed.json" netlist_split.v kwin_mon.v > gsplit_old.log 2>&1) || { echo "OLD-GSPLIT-FAILED $(tail -1 $O/env/gsplit_old.log)"; exit 1; }
echo "env: sdf $(md5sum < $O/xray.sdf | cut -c1-8) netlist_baked $(md5sum < $O/env/netlist_baked.v | cut -c1-8) old split $(md5sum < $O/env/netlist_split.v | cut -c1-8)"
taskset -c 19-21 bash $W/research/data/gls_halfread/test_halfread.sh $W $O/env $HW/${D}_routed.json $O/t $W/kernels/twoloops/vec.hex $W/kernels/twoloops/vec.exp fires
echo "test_halfread rc $? $(date -u +%T)"
