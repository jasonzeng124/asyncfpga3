#!/bin/bash
# negchk.sh CPU ROUTE -- gsplit (this worktree) at 12000 under several GSPLIT_NEG values and hash seeds, plus the pre-halfread gsplit
set -uo pipefail
CPU=$1; R=/tmp/bot/tmp/bc2/r/$2; O=/tmp/bot/tmp/bc2/negchk/$2; J=$(readlink -f $R/hw)/twoloops_bench_gen_routed.json
V2=/tmp/bot/tmp/wt_bc2/cells/gls/ps/gsplit.py; PRE=/tmp/bot/tmp/bc2/pre/ps/gsplit.py
for a in "v2:$V2::1" "v2s2:$V2::2" "ne:$V2:noedge,nodrive:1" "nall:$V2:nohalf,noedge,nodrive:1" "pre:$PRE::1" "bad:$V2:noedgee:1"; do
  IFS=: read -r n g neg seed <<< "$a"; d=$O/$n; mkdir -p $d
  for f in netlist_baked.v names.map nets.map kwin_mon.v ps_vec.hex; do ln -sf $R/env/$f $d/$f; done
  (cd $d && PYTHONHASHSEED=$seed GSPLIT_PERIOD=12000 GSPLIT_NEG=$neg taskset -c $CPU python3 $g . $J netlist_split.v kwin_mon.v > gsplit.log 2>&1); rc=$?
  echo "$2 $n neg=$neg seed=$seed rc=$rc $( [ -s $d/netlist_split.v ] && md5sum < $d/netlist_split.v | cut -c1-12) $(tail -1 $d/gsplit.log | cut -c1-100)"
done
