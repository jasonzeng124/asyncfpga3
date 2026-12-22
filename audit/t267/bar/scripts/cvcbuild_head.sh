#!/bin/bash
# cvcbuild_head.sh -- CVC as research's CVC helper prepared it: research/data/speed/cvc/scripts/cvc_prep.py (29c8542ff9)
# on HEAD's cells/gls + the fibcall s1 netlist_baked.v (8acc13adfc gen.py); Dynamatic host with static tasks.
# Also a vvp image from the SAME HEAD sources (vvphead/run_baked.vvp) as its reference.
set -euo pipefail
S=$(cd "$(dirname "$0")" && pwd); B=/tmp/bot/t267/bar; W=$B/dyn/fibcall_s1; H=$B/H; G=$H/cells/gls
CB=$B/dyn/cvchead; VB=$B/dyn/vvphead; CVCD=$SHARED/research_tc/cvc_940440a4
mkdir -p "$CB" "$VB"
python3 -I "$H/research/data/speed/cvc/scripts/cvc_prep.py" "$G" "$W/gls/netlist_baked.v" "$CB" > "$CB/prep.log"
sed 's/    task automatic /    task /' "$W/host/dynsil_ps7.v" > "$CB/dynsil_ps7.v"; cp "$W/gls/dyn38_mem.v" "$CB/"
( cd "$CB" && /usr/bin/time -f "%e wall %U user %S sys %M KB" -o compile.time "$CVCD/cvc64" +large +suppress_warns+531+ \
  +define+GLS_TRANSPORT_IC +define+GLS_FID +define+DYN38_TOP=tb_ps.dut +define+CVC_NO_DSP_SPECIFY +define+CVC_NO_SDF \
  +incdir+"$CB"+ -o cvcsim tb_ps.v netlist_baked.v prims.v dynsil_ps7.v dyn38_mem.v > compile.log 2>&1 ) || true
echo "cvc head: $(cat $CB/compile.time | tail -1) $(ls -la $CB/cvcsim 2>&1 | cut -c1-60)"
( cd "$W/gls" && /usr/bin/time -f "%e wall %U user %S sys %M KB" -o "$VB/compile.time" iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID \
  -DDYN38_TOP=tb_ps.dut -I"$G" -I. -o "$VB/run_baked.vvp" "$G/ps/tb_ps.v" netlist_baked.v "$G/prims.v" "$W/host/dynsil_ps7.v" dyn38_mem.v 2>&1 \
  | grep -v 'procedural continuous' | head -3 )
echo "vvp head: $(cat $VB/compile.time | tail -1)"
