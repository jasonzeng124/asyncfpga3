#!/bin/bash
# mkruns.sh ENV ROUTED_JSON RUNS -- auditor: make patched (p), NEG (n) splits and whole (w) dir from a bench_gate env
set -uo pipefail
E=$(readlink -f "$1"); J=$(readlink -f "$2"); O=$3; WT=/tmp/bot/t272/a1/rs; G=$WT/cells/gls
mkdir -p "$O"; O=$(readlink -f "$O")
for d in p n w; do mkdir -p "$O/$d"; for f in netlist_baked.v names.map nets.map kwin_mon.v ps_vec.hex; do ln -sf "$E/$f" "$O/$d/$f"; done; done
(cd "$O/p" && python3 "$G/ps/gsplit.py" . "$J" netlist_split.v kwin_mon.v > gsplit.log 2>&1) || echo "p gsplit failed"
(cd "$O/n" && GSPLIT_NEG=nohalf python3 "$G/ps/gsplit.py" . "$J" netlist_split.v kwin_mon.v > gsplit.log 2>&1) || echo "n gsplit failed"
md5sum "$O"/p/netlist_split.v "$O"/n/netlist_split.v "$E"/netlist_split.v "$E"/netlist_baked.v
grep -h '^half-period\|^interior timing' "$O"/p/netlist_split.v.split.txt "$O"/n/netlist_split.v.split.txt
