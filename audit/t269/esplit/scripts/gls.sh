#!/usr/bin/env bash
# T269 esplit: full-stack GLS of the rebuilt v30 prime s1 route (netlist decoded from OUR trimmed bitstream, flow v30's
# cells/gls/ps/build_ps.sh "bit" mode + gsplit harness, GLS_MODEL=fid, the route's own prjxray SDF from xray_delay.py),
# adapted from audit/t186/cluster/gate_mem.sh / t182/gate_split.sh (paths fixed for this node).  The caller exports the
# delay corner: GLS_SDF_FIELD=min|max|band (+ GLS_SDF_BAND*, GLS_SCATTER*, and for a split GLS_SCALE_INST=BEL:f,...).
# Monitors: audit/t104/mon_both1.py (t83 steer monitor: per bd_steer LUT, min over req rises of t(req rise) - t(last select
# change) at the LUT pins, and select changes while req=1; t104 latch monitor).
# usage: gls.sh TAG VECFILE   -> /tmp/bot/t269/esplit/g/TAG.log (+ work dir g/work_TAG)
set -u
TAG=$1; VEC=$(readlink -f $2); R=/tmp/bot/t269/esplit/src; HW=/tmp/bot/t269/esplit/hw; D=prime_bench_gen
G=/tmp/bot/t269/esplit/g; W=$G/work_$TAG; L=$G/$TAG.log; mkdir -p $G
export TC=$SHARED/research_tc/npnr_a18
source $TC/openxc7/export.sh >/dev/null 2>&1
export PYTHONPATH=$TC/openxc7-src/prjxray
export GLS_SDF=${GSDF:-$HW/xray.sdf} GLS_MODEL=fid PS_DESIGN=$D PS_HOST=ps7_bench.v PS_MON_GEN=${MONGEN:-/tmp/bot/repo/audit/t104/mon_both1.py}
{ echo "T269 esplit GLS $TAG $(date -u)"; env | grep -E '^(GLS_|PS_)' | sort
  md5sum $HW/$D.bit $HW/$D.sdf $GLS_SDF $HW/${D}_routed.json $VEC
  [ -n "${GLS_SDF_BAND_INST:-}" ] && echo "band-inst lines: $(grep -c . ${GLS_SDF_BAND_INST#@})"
  rm -rf $W
  timeout 3000 $R/cells/gls/ps/build_ps.sh $HW $W "" bit 2>&1 | tail -25 || { echo BUILD_FAIL; exit 1; }
  [ -f $W/run_baked.vvp ] || { echo BUILD_FAIL; exit 1; }
  cd $W
  echo "\$ vvp run_baked.vvp +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$VEC +TBATCH=${TBATCH:-1200000} +TEND=2000000000"
  /usr/bin/time -f "vvp wall %e s, maxrss %M kB" timeout ${SIMTO:-7000} vvp run_baked.vvp +FCLK_PS=12000 +MODE=1 +NRUNS=2 +VECFILE=$VEC \
     +TBATCH=${TBATCH:-1200000} +TEND=2000000000 2>&1
  rm -f run_baked.vvp gate.vvp
} > $L 2>&1
echo DONE >> $L
