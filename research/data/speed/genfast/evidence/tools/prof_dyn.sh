#!/bin/bash
# prof_dyn.sh R B OUT -- gls38.sh's steps on build dir B, each timed (wall user sys incl. children); then gensim build
set -uo pipefail
R=$1; B=$2; WORK=$3; mkdir -p $WORK
export TC=${TC:-$HOME/dev2/lib/fpgatoolchain}; PX=$TC/openxc7-src/prjxray; G=$R/cells/gls; GEN=$R/research/data/speed/gen
O=$B/route; D=dynsil_top; export PYTHONPATH=$PX; TIMEFORMAT='%R %U %S'
tm() { local it=$1 tf; shift; tf=$(mktemp); { time "$@" > "$WORK/$it.log" 2>&1 ; } 2> "$tf"; printf '%s\t%s\n' "$it" "$(tail -1 "$tf" | tr ' ' '\t')" >> "$WORK/prof.tsv"; rm -f "$tf"; }
: > $WORK/prof.tsv
tm sanitize python3 "$R/research/tools/dynsil/sanitize_names.py" "$O/${D}_routed.json" "$O/$D.sdf" "$WORK/san_routed.json" "$WORK/san.sdf"
tm xray_delay python3 "$G/fid/xray_delay.py" --routed "$WORK/san_routed.json" --sdf "$WORK/san.sdf" --out "$WORK/xray.sdf"
tm fasm2net python3 "$G/fid/fasm2net.py" --ps7 --bit "$O/$D.bit" --out "$WORK/fid" --names "$WORK/san_routed.json" --sdf "$WORK/xray.sdf"
tm fasm_equiv python3 "$G/fid/fasm_equiv.py" "$WORK/san_routed.json" "$WORK/fid/fasm_routed.json" "$WORK/fid/routes.tsv" "$WORK/fid/stubs.tsv" --out "$WORK/fid/equiv.txt" --max 4
cp "$WORK/fid/fasm_routed.json" "$WORK/routed.json"; cp "$WORK/fid/fasm.sdf" "$WORK/routed.sdf"
export GLS_WORK=$WORK GLS_MODEL=fid GLS_SDF_FIELD=band GLS_SDF_BAND=0.2305 GLS_SDF_BAND_CELL=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30
unset GLS_SDF_BAND_INST GLS_SCATTER GLS_SCATTER_REGION GLS_SCATTER_MODE GLS_SCATTER_SEED
cd $WORK
tm gen_py python3 "$G/gen.py"
tm memmap python3 "$R/research/tools/dyn38/memmap38.py" "$(cat "$B/memgeo")" dyn38_mem.v "$WORK/san_routed.json" names.map
tm annot_gate python3 "$R/research/data/speed/gen/annot_gate.py" "$WORK" netlist_baked.v
export GENSIM_HOST=dyn38 GENSIM_DYN_HOST=$B/host/dynsil_ps7.v GENSIM_DYN_MEM=$WORK/dyn38_mem.v
tm gen_sim python3 -I "$GEN/gen_sim.py" code "$WORK/netlist_baked.v" "$WORK/gen"
cp "$GEN"/rt.c "$GEN"/rt_ext.c "$GEN"/bench.c "$GEN"/bench_dyn.c "$WORK/gen/"
tm gcc_O1 gcc -O1 -w -o "$WORK/gen/gensim" "$WORK/gen/rt.c" -lm
cat $WORK/prof.tsv
