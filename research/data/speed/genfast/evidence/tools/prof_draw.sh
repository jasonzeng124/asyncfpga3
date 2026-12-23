#!/bin/bash
# prof_draw.sh R HW D PROFDIR OUT K -- one suite DRAW (bench_gate.sh's draw:K column, GATE_RUNTS=1 as suite_one.sh) on a
# route whose fid/ (fasm2net + equiv, gls_cache's per-route part) is already in PROFDIR/env: each step timed
# (wall user sys, children included): band_inst_list.py, gen.py, gen_runt_mon.py, gsplit.py, gen_sim.py.
set -uo pipefail
R=$1; H=$2; D=$3; P=$4; W=$5; K=$6
export TC=${TC:-/orcd/scratch/orcd/012/zjason/afpga/shared/research_tc/npnr_a18}; PX=$TC/openxc7-src/prjxray
G=$R/cells/gls; PS=$G/ps; GEN=$R/research/data/speed/gen
rm -rf "$W"; mkdir -p "$W/env"; TIMEFORMAT='%R %U %S'
tm() { local it=$1 tf; shift; tf=$(mktemp); { time "$@" > "$W/$it.log" 2>&1 ; } 2> "$tf"; printf '%s\t%s\n' "$it" "$(tail -1 "$tf" | tr ' ' '\t')" >> "$W/prof.tsv"; rm -f "$tf"; }
: > "$W/prof.tsv"
J=$H/${D}_routed.json
read XC XR XK <<< "$(python3 -c "import random; r=random.Random(7919*$K+17); a=r.uniform(.20,.31); b=r.uniform(.20,.31); u=r.random(); lo,hi=0.20,1.0; print(*['%.4f'%v for v in (a, b, lo+u*(hi-lo))])")"
tm band_inst_list python3 "$R/research/tools/band_inst_list.py" "$J" '\.chain\.g\[\d+\]\.u$' $XC "$W/chains_$K.band"
export GLS_SDF=$P/xray.sdf GLS_MODEL=fid PS_DESIGN=$D PS_HOST=ps7_bench.v PYTHONPATH=$PX
export GLS_SDF_FIELD=band GLS_SDF_BAND=$XR GLS_SDF_BAND_CELL=CARRY4=$XK,SELMUX2_1=$XK,SLICE_FFX=$XK,RAMB18E1_RAMB18E1=$XK \
       GLS_SDF_BAND_INST=@$W/chains_$K.band GLS_SCATTER_REGION=0.02 GLS_SCATTER=0.126 GLS_SCATTER_MODE=wire GLS_SCATTER_SEED=$K
E=$W/env; cp -r "$P/env/fid" "$E/fid"; cp "$E/fid/fasm_routed.json" "$E/routed.json"; cp "$E/fid/fasm.sdf" "$E/routed.sdf"
cp "$P/env/ps_vec.hex" "$E/"
( cd $E && export GLS_WORK=$E && tm gen_py python3 "$G/gen.py" )
mkdir -p "$W/envp"; cp -r "$E/fid" "$E/routed.json" "$E/routed.sdf" "$E/ps_vec.hex" "$W/envp/"
( cd $W/envp && export GLS_WORK=$W/envp && python3 -m cProfile -o "$W/gen_py.prof" "$G/gen.py" > "$W/gen_py_prof.log" 2>&1 )
python3 -c "import pstats; pstats.Stats(\"$W/gen_py.prof\").sort_stats(\"tottime\").print_stats(25)" > "$W/gen_py_prof.txt" 2>&1; rm -rf "$W/envp"
( cd $E && tm gen_runt_mon python3 "$PS/gen_runt_mon.py" "$J" nets.map runt_mon.v )
( cd $E && tm gsplit python3 "$PS/gsplit.py" "$E" "$J" netlist_split.v runt_mon.v )
tm gen_sim python3 -I "$GEN/gen_sim.py" code "$E/netlist_split.v" "$W/gen"
md5sum "$E/netlist_split.v" "$W/gen/net_gen.c" "$W/gen/model_gen.c" 2>/dev/null | sed "s|$W/||" > "$W/md5.txt"
cat "$W/prof.tsv"
