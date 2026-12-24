#!/bin/bash
# wsp.sh CPU ROUTE VEC P: whole netlist and v2 split (and v1 split) at period P -> r/ROUTE/g$P/{w,v2,v1}/run.log; compare result lines
set -uo pipefail
CPU=$1; R=/tmp/bot/tmp/bc2/r/$2; V=$3; P=$4; T=/tmp/bot/tmp/bc2/tools/grun.sh
O=$R/g$P; mkdir -p $O/w; for f in netlist_baked.v names.map nets.map kwin_mon.v ps_vec.hex; do ln -sf $R/env/$f $O/w/$f; done
$T $CPU $O/w netlist_baked.v $V $P > $O/w.txt 2>&1
for a in v2 v1; do $T $CPU $R/sp$P/$a netlist_split.v $V $P > $O/$a.txt 2>&1; done
rl() { grep '^BENCHRES\|^KWIN\|^KWTAIL' "$1"; }
for a in v2 v1; do
  if cmp -s <(rl $O/w/run.log) <(rl $R/sp$P/$a/run.log); then x=IDENTICAL; else x=DIFFER; fi
  echo "$2 P=$P $a vs whole: $x (whole $(rl $O/w/run.log | md5sum | cut -c1-12) $(grep -c ^BENCHRES $O/w/run.log) BENCHRES; $a $(rl $R/sp$P/$a/run.log | md5sum | cut -c1-12))"
done
