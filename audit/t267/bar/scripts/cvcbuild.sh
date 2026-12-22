#!/bin/bash
# cvcbuild.sh -- compile the fibcall s1 baked netlist + Dynamatic host with OSS CVC ($SHARED/research_tc/cvc_940440a4)
set -euo pipefail
S=$(cd "$(dirname "$0")" && pwd); B=/tmp/bot/t267/bar; W=${W:-$B/dyn/fibcall_s1}; CB=${CB:-$B/dyn/cvcbin}
CVCD=$SHARED/research_tc/cvc_940440a4
TMPDIR=$B/tmp sh "$CVCD/cvc_check.sh" "$CVCD" | tee "$B/dyn/cvc_check.txt" | grep -q "CVC_CHECK OK"
mkdir -p "$CB"; python3 -I "$S/cvcprep_dyn.py" "$B/t8/cells/gls" "$W/host/dynsil_ps7.v" "$CB" > "$CB/prep.log"
cp "$W/gls/netlist_baked.v" "$W/gls/dyn38_mem.v" "$CB/"
cd "$CB"
/usr/bin/time -f "%e wall %U user %S sys %M KB" -o compile.time "$CVCD/cvc64" +large +suppress_warns+531+ \
  +define+GLS_TRANSPORT_IC +define+GLS_FID +define+DYN38_TOP=tb_ps.dut +define+CVC_NO_DSP_SPECIFY +define+CVC_NO_SDF \
  +incdir+"$CB"+ -o cvcsim tb_ps.v netlist_baked.v prims.v dynsil_ps7.v dyn38_mem.v > compile.log 2>&1 || true
[ -x cvcsim ] && ! grep -q '\*\*.*ERROR' compile.log && echo "cvcsim built: $(cat compile.time)" || { echo "CVC COMPILE FAILED"; grep -i error compile.log | head; exit 1; }
