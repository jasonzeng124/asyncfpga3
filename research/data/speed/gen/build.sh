#!/usr/bin/env bash
# build.sh NETLIST_SPLIT.V OUTDIR [GCC_OPT]  -- once per route: generate net_gen.c + delays.bin, compile OUTDIR/gensim.
# Another draw of the same route: gen_sim.py delays ITS_NETLIST_SPLIT.V OUT.bin, then OUTDIR/gensim -d OUT.bin +plusargs
set -eu
S=$(cd "$(dirname "$0")" && pwd); N=$1; O=$2; OPT=${3:--O2}
mkdir -p "$O"
python3 -I "$S/gen_sim.py" code "$N" "$O"
cp "$S/rt.c" "$S/rt_ext.c" "$S/bench.c" "$S/bench_dyn.c" "$O/"
gcc $OPT -w -o "$O/gensim" "$O/rt.c" -lm
