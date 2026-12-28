#!/bin/bash
# splits.sh CPU ENV JSON OUT PERIOD -- gsplit v1 (HEAD + benchclk.patch), v2 (this worktree) and v2's NEGs on one env
set -uo pipefail
CPU=$1; E=$(readlink -f "$2"); J=$(readlink -f "$3"); O=$4; P=$5; mkdir -p "$O"; O=$(readlink -f "$O")
V1=/tmp/bot/tmp/bc2/v1/ps/gsplit.py; V2=/tmp/bot/tmp/wt_bc2/cells/gls/ps/gsplit.py
for a in v1 v2 v2noedge v2nodrive; do
  mkdir -p "$O/$a"; for f in netlist_baked.v names.map nets.map kwin_mon.v ps_vec.hex; do ln -sf "$E/$f" "$O/$a/$f"; done
  case $a in v1) G=$V1; N=;; v2) G=$V2; N=;; v2noedge) G=$V2; N=noedge;; v2nodrive) G=$V2; N=nodrive;; esac
  (cd "$O/$a" && GSPLIT_PERIOD=$P GSPLIT_NEG=$N taskset -c $CPU python3 "$G" . "$J" netlist_split.v kwin_mon.v > gsplit.log 2>&1) || echo "$a gsplit FAILED: $(tail -1 $O/$a/gsplit.log)"
  echo "$a $(md5sum < $O/$a/netlist_split.v | cut -c1-12) $(grep -h '^interior timing\|^half-period\|^edge read\|^half drive\|^fixed point' $O/$a/netlist_split.v.split.txt | sed 's/ cells kept at gate level/ kept/; s/(PERIOD[^)]*)//' | cut -c1-150 | tr '\n' '|')"
done
