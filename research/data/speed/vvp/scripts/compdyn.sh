#!/bin/bash
# compdyn.sh MODELDIR BUILDDIR OUT.vvp [extra .v...] -- gls38.sh's run_baked.vvp compile line (models from MODELDIR)
set -euo pipefail
M=$(readlink -f "$1"); B=$(readlink -f "$2"); O=$3; shift 3
cd "$B/gls"
/usr/bin/time -v -o "$O.ctime" /tmp/bot/speed/vvp/scripts/compile_slot.sh \
  iverilog -gspecify -DGLS_TRANSPORT_IC -DGLS_FID -DDYN38_TOP=tb_ps.dut ${IVL_EXTRA:-} -I"$M" -I. -o "$O" "$M/tb_ps.v" netlist_baked.v "$M/prims.v" "$B/host/dynsil_ps7.v" dyn38_mem.v "$@" 2>&1 \
  | grep -v 'procedural continuous' || true
grep -E "User time|Maximum resident" "$O.ctime"
