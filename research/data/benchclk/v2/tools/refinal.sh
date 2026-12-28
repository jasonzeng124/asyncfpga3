#!/bin/bash
# refinal.sh CPU ROUTE P -- the FINAL v2 gsplit (this worktree) at 12000 and P on ROUTE's env: md5 must equal the v2 split
# wsp.sh simulated (r/ROUTE/sp*/v2/netlist_split.v)
set -uo pipefail
CPU=$1; R=/tmp/bot/tmp/bc2/r/$2; P=$3; J=$(readlink -f $R/hw)/$(basename $(ls $(readlink -f $R/hw)/*_bench_gen_routed.json))
for p in 12000 $P; do
  d=/tmp/bot/tmp/bc2/refinal/$2_$p; mkdir -p $d; for f in netlist_baked.v names.map nets.map kwin_mon.v ps_vec.hex; do ln -sf $R/env/$f $d/$f; done
  (cd $d && GSPLIT_PERIOD=$p taskset -c $CPU python3 /tmp/bot/tmp/wt_bc2/cells/gls/ps/gsplit.py . $J netlist_split.v kwin_mon.v > gsplit.log 2>&1) || echo "$2 $p gsplit FAILED"
  a=$(md5sum < $d/netlist_split.v | cut -c1-12); b=$(md5sum < $R/sp$p/v2/netlist_split.v | cut -c1-12)
  echo "$2 P=$p final $a simulated $b $([ $a = $b ] && echo SAME || echo DIFFERENT)"
done
