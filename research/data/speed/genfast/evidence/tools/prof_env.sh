#!/bin/bash
# prof_env.sh R HW D OUT : the env build as gs_task.sh's envb, each step timed (wall user sys incl. children)
set -uo pipefail
R=$1; H=$2; D=$3; W=$4
export TC=${TC:-/orcd/scratch/orcd/012/zjason/afpga/shared/research_tc/npnr_a18}; PX=$TC/openxc7-src/prjxray
G=$R/cells/gls; PS=$G/ps; GEN=$R/research/data/speed/gen
mkdir -p "$W"; TIMEFORMAT='%R %U %S'
tm() { local it=$1 tf; shift; tf=$(mktemp); { time "$@" > "$W/$it.log" 2>&1 ; } 2> "$tf"; printf '%s\t%s\n' "$it" "$(tail -1 "$tf" | tr ' ' '\t')" >> "$W/prof.tsv"; rm -f "$tf"; }
: > "$W/prof.tsv"
. "$PS/gls_cache.sh"
XS=$W/xray.sdf
tm xray_delay env PYTHONPATH=$PX python3 "$G/fid/xray_delay.py" --routed "$H/${D}_routed.json" --sdf "$H/$D.sdf" --out "$XS"
export GLS_SDF=$XS GLS_MODEL=fid PS_DESIGN=$D PS_HOST=ps7_bench.v PYTHONPATH=$PX
export GLS_SDF_FIELD=band GLS_SDF_BAND=0.2305 GLS_SDF_BAND_CELL=CARRY4=0.365,SELMUX2_1=0.32,SLICE_FFX=0.40,RAMB18E1_RAMB18E1=0.30
unset GLS_SDF_BAND_INST GLS_SCATTER GLS_SCATTER_REGION PS_RUNTS PS_MON_GEN PS_BUNDLE
E=$W/env; mkdir -p $E/fid
tm fasm2net python3 "$G/fid/fasm2net.py" --ps7 --bit "$H/$D.bit" --out "$E/fid" --names "$H/${D}_routed.json" --sdf "$XS"
tm fasm_equiv python3 "$G/fid/fasm_equiv.py" "$H/${D}_routed.json" "$E/fid/fasm_routed.json" "$E/fid/routes.tsv" "$E/fid/stubs.tsv" --out "$E/fid/equiv.txt" --max 4
cp "$E/fid/fasm_routed.json" "$E/routed.json"; cp "$E/fid/fasm.sdf" "$E/routed.sdf"
python3 "$PS/gen_vectors.py" "$E/ps_vec.hex" > /dev/null
( cd $E && export GLS_WORK=$E && tm gen_py python3 "$G/gen.py" )
( cd $E && tm gsplit python3 "$PS/gsplit.py" "$E" "$H/${D}_routed.json" netlist_split.v )
tm gen_sim python3 -I "$GEN/gen_sim.py" code "$E/netlist_split.v" "$W/gen"
cp "$GEN"/rt.c "$GEN"/rt_ext.c "$GEN"/bench.c "$GEN"/bench_dyn.c "$W/gen/"
tm gcc_O1 gcc -O1 -w -o "$W/gen/gensim" "$W/gen/rt.c" -lm
cat "$W/prof.tsv"
