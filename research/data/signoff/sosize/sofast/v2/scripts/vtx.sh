#!/usr/bin/env bash
# vtx.sh NAME HWDIR K OUT CORNER [XRAY] [TAG] -- one sign-off-vertex GLS: the route's prjxray SDF made single-corner by
# (corner_tri2.py = corner_tri.py with MIN > MAX arcs kept as written: FAST has a few)
# corner_tri.py (sosize v3's, verbatim: LO:LO:HI = the corner's MIN:MIN:MAX), bench_gate.sh COL=env with GLS_SDF_FIELD=band,
# every arc at band 1 (the corner's MAX) and the delay chains (band_inst_list.py '\.chain\.g\[\d+\]\.u$': IOPATHs of the
# chain cells and every INTERCONNECT into them) at band 0 (the corner's MIN) -- suite_one's v1 vertex (sosize v3's vtx(),
# which runs it at SLOW only); here at SLOW or FAST. With capmon.sh's monitor (stages + load capture latches), the kernel
# window, GATE_ANNOTATE=1. TAG ctl*: the control, every arc at band 1 (no chain list). Vectors / expected values from res/NAME (prep.sh). XRAY default res/NAME/xray.sdf.
set -uo pipefail
R=/tmp/bot/tmp/wt_sofast_h; T=/tmp/bot/tmp/sof/tools; n=$1 HW=$2 K=$3 C=$5; mkdir -p "$4"; O=$(cd "$4" && pwd)
SRC=/tmp/bot/tmp/sof/res/$n; XS=$(readlink -f "${6:-$SRC/xray.sdf}"); TAG=${7:-v1_$C}
[ -s $SRC/exp.txt ] || { echo "no $SRC/exp.txt"; exit 1; }
export TC=$SHARED/research_tc/npnr_a18 TMPDIR=/tmp/bot/tmp/sof_tmp COLUMNS=1000 PYTHONHASHSEED=1
cd "$R"; V=$(sed -n 's/^[^ ]* vec \([^ ]*\) .*/\1/p' $SRC/vec.txt)
d=$O/$TAG; rm -rf "$d"; mkdir -p "$d/run/env"
python3 $T/corner_tri2.py "$XS" "$d/run/env/xray.sdf" "$C" > "$d/corner_tri.log" 2>&1 || { echo "$n $TAG corner_tri FAILED: $(tail -1 $d/corner_tri.log)"; exit 1; }
python3 research/tools/band_inst_list.py "$HW/${K}_bench_gen_routed.json" '\.chain\.g\[\d+\]\.u$' 0 "$d/chains.band" > "$d/band_inst.log" 2>&1 || { echo "$n $TAG band_inst_list FAILED"; exit 1; }
echo "$n $TAG: xray $(md5sum < $XS | cut -c1-8) corner $C sdf $(md5sum < $d/run/env/xray.sdf | cut -c1-8) chains $(grep -c . $d/chains.band) $(cat $d/corner_tri.log)" > "$d/what.txt"
( [ -s $SRC/memexp.txt ] && export GATE_MEMEXP=$SRC/memexp.txt
  export GATE_ANNOTATE=1 GATE_STOP_FIRST=1 GATE_TBATCH=1200000 GLS_SDF_FIELD=band GLS_SDF_BAND=1
  case $TAG in ctl*) ;; *) export GLS_SDF_BAND_INST=@$d/chains.band;; esac
  /usr/bin/time -o "$d/time.txt" -f "%e s wall %U+%S cpu %M KB" \
    research/tools/regionmon/capmon.sh "$HW" "${K}_bench_gen" "$R/$V" "$SRC/exp.txt" env "$d/run" ) > "$d/out.txt" 2>&1
grep -h "GLS_SDF_BAND_INST\|GLS_SDF_FIELD\|delays:" $d/run/env/env.build.log $d/run/env/env/*.log 2>/dev/null | sort -u | head -4 >> $d/what.txt
echo "$n $TAG | $(tail -1 $d/run/gate_env.txt | cut -c1-300) | $(grep -o 'kwin_call_sum_ps=[^ ]*' $d/run/env/env/kwin.txt 2>/dev/null) | $(sed 's/^[a-z]* cap: //' $d/run/cap_env.txt 2>/dev/null)" | tee -a $O/vtx_lines.txt
