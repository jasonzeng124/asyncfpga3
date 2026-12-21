#!/bin/bash
# comp.sh MODELDIR NETLIST OUT.vvp [extra .v files...] -- build_ps.sh's run_baked.vvp compile line, models from MODELDIR
# (prims.v, fid_core.vh, tb_ps.v, ps7_bench.v), under the machine-wide compile slot; CPU time to OUT.vvp.ctime
set -euo pipefail
M=$(readlink -f "$1"); N=$(readlink -f "$2"); O=$3; shift 3
/usr/bin/time -v -o "$O.ctime" /tmp/bot/speed/vvp/scripts/compile_slot.sh \
  iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -I"$M" -I. ${IVL_EXTRA:-} -o "$O" "$M/tb_ps.v" "$N" "$M/prims.v" "$M/ps7_bench.v" "$@" 2>&1 \
  | grep -v 'procedural continuous' || true
grep -E "User time|Maximum resident" "$O.ctime"
